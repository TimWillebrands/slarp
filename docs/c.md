# C and raw memory

Slarp has no runtime. Anything from the outside world comes in through C functions that
you `register`. Here the compiler has to take your word for it: a wrong type or a bad
pointer is your crash.

## Call a C function

```clojure
(register puts (Fn [(Ptr Byte)] Int32))
(register absolute (Fn [Int] Int) "labs")   ; other name in Slarp

(defn main []
  (do (puts "hello from C")
      (- (absolute -3) 3)))
```

```text
hello from C
```

| Slarp | C |
| --- | --- |
| `Int`, `Int64` | `long`, `int64_t` |
| `UInt64` | `size_t`, `uint64_t` |
| `Int32`, `UInt32` | `int`, `unsigned int` |
| `Int16`, `UInt16` | `int16_t`, `uint16_t` |
| `Int8`, `Byte` or `UInt8` | `int8_t`, `unsigned char` |
| `Float32`, `Float64` | `float`, `double` |
| `Bool` | `bool` |
| `(Ptr Byte)` | `char *`, `void *` |
| `(Ptr T)` | `T *` |
| `Unit` as result | `void` |

Integers narrower than 32 bits and `Bool` arrive as C expects them, also through a function
value. Structs and sums do not: C has its own rules for passing those by value, which Slarp
does not follow, so give C a `(Ptr T)` instead.

Pass an array as `(Array.unsafe-raw &xs)` and `(Array.length &xs)`. The pointer is valid
until `xs` is changed or freed. It does not end in a 0 byte, so it is not a C string.

A C function can also take and return references. Slarp then assumes what it assumes of
every call: the result [borrows](ownership.md#borrow) from each argument that has
something of its type in it. C could return a pointer to any byte of an argument, and no
call would know. So a result that cannot be found in an argument by type is refused:

```clojure
(register byte-in (Fn [(Ref Int) Int Int] (Ref Byte)) "memchr")
```

```text
x.slarp:1: error: result of a C function cannot point into: (Ref Int)
```

Take or return a `(Ptr Byte)` instead. A raw pointer borrows nothing, so keeping the
memory alive is then up to you.

Only `main` and what you register is visible to the linker. You can call your own function
`write` or `malloc` without upsetting C.

## C int

Register a C `int` as `Int32`. Convert it with `cast` when you need an `Int`.

```clojure
(include "std.slarp")
(register absolute (Fn [Int32] Int32) "abs")

(defn main []
  (do (print-int (cast Int (absolute -42i32))) (println "") 0))
```

```text
42
```

For `argc` and older registrations that receive a C `int` as `Int`, use
`Int.from-c-int` to discard the undefined upper half and extend the sign.

## Command line arguments

Give `main` the parameters that C has. The first argument is at 1. What is at 0 depends on
how the program was started: for a script it is its path, or a name that `lli` gave it.

```clojure
(include "std.slarp")

(sig main (Fn [Int (Ptr (Ptr Byte))] Int))
(defn main [argc argv]
  (let [count (Int.from-c-int argc) i 1]
    (do (while (< i count)
          (do (println (Pointer.get argv i)) (set! i (+ i 1))))
        (print-int (- count 1)) (println " arguments")
        0)))
```

```text
0 arguments
```

## Raw memory

| Form | Does |
| --- | --- |
| `(Pointer.get p i)` | Reads element `i` |
| `(Pointer.set! p i value)` | Writes it |
| `(Pointer.add p i)` | Points `i` elements further |
| `(Pointer.address p)` | The address it holds, as an `Int` |
| `(Pointer.at T n)` | A `(Ptr T)` to address `n`, whatever is there |
| `(def buf (static Byte 64))` | 64 zeroed bytes that are always there |

Nothing is checked: not the bounds, not whether the memory is still there. Managed
values cannot go through a pointer, because it owns nothing. Neither can values that
[hold a reference](ownership.md#hold-a-reference), because nobody would know what they borrow.

Slarp itself has no null. C does: `getenv` returns it for a variable that is not set.
The [library](library.md#pointers) asks with `Pointer.null?`, makes one with `Pointer.null`
and compares two pointers with `Pointer.eq`. All three are `Pointer.address` and `Pointer.at`
underneath. Pointers do not compare with `=`: two texts that read the same are rarely at the same address.

With an address you can look at the same memory as another type, or at memory that nobody
gave you: the registers of a device, which have a fixed address.

```clojure
(include "std.slarp")
(register c-getenv (Fn [(Ptr Byte)] (Ptr Byte)) "getenv")

(def cells (static UInt16 2))

(defn main []
  (let [bytes (Pointer.at Byte (Pointer.address cells))]   ; the same memory, byte by byte
    (do (Pointer.set! cells 1 (cast UInt16 0x1234))
        (print-int (cast Int (Pointer.get bytes 2))) (print " ")  ; 0x34: the low byte is first
        (print-int (- (Pointer.address (Pointer.add cells 1)) (Pointer.address cells)))
        (println (if (Pointer.null? (c-getenv "NOT_SET_ANYWHERE")) " and no such variable" ""))
        0)))
```

```text
52 2 and no such variable
```

## Your own allocator

Arrays and closures get memory from two functions with these types. Define or register
them, or include `std.slarp`, which uses `malloc` and `free`. A program that needs neither
arrays nor capturing closures does not need them.

- `alloc`, a `(Fn [Int] (Ptr Byte))`. Aligned to 8 bytes. A null pointer means out of memory,
  which stops the program.
- `dealloc`, a `(Fn [(Ptr Byte)] Unit)`. Only gets what `alloc` gave, once.

This one hands out memory and never takes it back:

```clojure
(include "core.slarp")                     ; the library without malloc

(def heap (static Byte 65536))
(def used 0)

(defn alloc [size]
  (let [block (Pointer.add heap used)]
    (do (assert (<= (+ used size) 65528) "out of memory")
        (set! used (* 8 (/ (+ (+ used size) 7) 8)))
        block)))

(sig dealloc (Fn [(Ptr Byte)] Unit))
(defn dealloc [p] ())

(defn main []
  (do (Array.range 0 100)
      (print-int used) (println " bytes used")
      0))
```

```text
2016 bytes used
```

That is 4, 8, 16, 32, 64 and 128 elements of 8 bytes: an array doubles when it is full.

For a system without C, note that LLVM may turn a loop into a call to `memset` or `strlen`.
Provide those, or turn that off.

## Safe code

`(include-safe "plugin.slarp")` reads a file that you do not trust, together with everything that
file includes. Such code cannot use anything on this page. All it can do is compute, and call
what your code offers:

```clojure
(include "std.slarp")
(include-safe "examples/plugin.slarp")

(defmodule Till
  (sealed)
  (private Till)
  (deftype Till [prefix (Array Byte)])
  (defn open [name] (Till.init (String.from-cstr name)))
  (defn note [till text] (do (String.print (Till.prefix till)) (println text))))

(defn main []
  (let [till (Till.open "till: ")]
    (do (print-int (Plugin.price &till 1250)) (println "") 0)))
```

[`examples/plugin.slarp`](../examples/plugin.slarp) gets a `Till`, and can only write through it.
[`examples/plugins.slarp`](../examples/plugins.slarp) is the whole program. The file that includes
decides what is safe code, never the file itself:

```clojure
(include-safe "tests/safe/raw.slarp")
```

```text
tests/safe/raw.slarp:2: error: not allowed in safe code: Pointer.get
```

What is not in this table is allowed, and what is new in the language belongs in it.

| Not in safe code | Because |
| --- | --- |
| `Pointer.get`, `Pointer.set!` | They follow a pointer without looking at bounds or lifetime |
| `Pointer.at`, `Pointer.add` | They make a pointer to anywhere, and any function that takes a pointer, such as `print`, follows it |
| `Array.unsafe-raw` | That pointer stays when the array is gone |
| `(def x (static T n))` | Its value is a raw pointer to `n` elements, and nothing remembers `n` |
| `register`, and calling a C function | The compiler takes your word for the type, and C can do anything |
| Naming a `static` of trusted code | The same, from the other side |
| `alloc`, `dealloc`, `write-bytes`, `Pointer.null`, `cmd-get`, `cmd-more`, `pipe-fd` | Functions of the library that believe what they are told about memory |
| Defining `main`, `alloc` or `dealloc` | They are the program's. An allocator that hands out the same memory twice breaks all of it |
| `include` | It would be trusted. `include-safe` is fine |
| `set!` of a global of trusted code | It may be the length that a check of yours relies on. Reading it is fine |
| Defining what trusted code defines, or anything in a module of trusted code or of the language, such as `Array` | It would change what your code does, or see what is private there |

| In safe code | Because |
| --- | --- |
| `Pointer.address` | A number. Nothing in safe code makes a pointer of it again |
| `Array.nth`, `Array.aset`, `Array.aset!`, `Array.push-back`, `Array.length` | They check the index, and own what they hold |
| `/` and `mod` | In safe code they stop the program when they divide by 0, or the smallest number of a signed type by -1. LLVM would do anything at all there, such as skip a check that comes later |
| Other arithmetic, comparing, `cast`, the `bit-` operators | Numbers only. Every result is defined |
| `let`, `if`, `match`, `while`, `fn`, `set!` and the rest | [Ownership](ownership.md) is checked as everywhere |
| `the` | Says a type, and does not change one |
| `defn`, `def` of a number, `sig`, `deftype`, `defmodule`, `use`, `private`, `sealed` | In modules of its own. A type has no code that runs when it goes |
| `defmacro`, `defndynamic` | They run in the compiler, and only make code |

Macros do not get around this. Every name counts as written by who wrote it:

- A macro of trusted code works in safe code, and brings along what it needs, a `Pointer.get`
  too. It is up to that macro to check what it was given.
- What safe code writes stays safe code, also as an argument of such a macro, or as a piece of a name
  in `Symbol.concat`. What a `defndynamic` of trusted code returns to a macro of safe code is safe code as well.
- Trusted code cannot call a macro of safe code: that would write in trusted code. Nor can a trusted macro
  call one that it was given. Offer it a function.

Where the `include-safe` stands does not matter. All trusted code is read first, and a name in it means what
trusted code defined, if there is such a thing.

What stays up to you:

- Safe code can call every function you include. With `std.slarp` that is `read-file` and `write-file`, and with
  `process.slarp` it is `run`. The library has no switch for that yet: include `core.slarp` alone, with an
  [allocator](#your-own-allocator), when a plugin should not have those.
- A function of yours that takes a pointer and a length, or that divides by what it gets, has to check that itself.
  Or make it `private` in a module.
- [Sealed](modules.md#sealed) modules are what keeps a value from being forged. A type at the top level can be made by anyone.
- Safe code can run forever, use all memory and all of the stack, or call `panic`.
- It can read any file as Slarp, with `include-safe`, while it compiles.
