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
does not follow, so give C a `(Ptr T)` instead. One with a
[drop function](ownership.md#run-code-when-a-value-is-dropped) is refused: C would not drop it.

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
