# Broken compilers

`./nob.slarp mutants` makes every change here to the compiler in `src/`, one at a time, and
requires the tests to notice. Each change takes away a rule of the type and ownership checker. If a
change survives, no test covers that rule.

The `-` lines have to be in the source exactly once, from the first character to the last. They
can start halfway a line. If the source changes under an entry, the entry is stale: update it.

A `diff` has to stay inside one function, because all broken compilers are one program: each function is in there once for
every change to it. A mutant that changes two functions has two `diff` blocks. The top of
[`mutants.slarp`](mutants.slarp) says how that works.

## Without inference

Inference finds most type errors too and reports what `gen` misses. Breaking a rule of `gen` only
shows without that. So the entries that say "Also without inference." get this change as well.

```diff
-              (when (not (or (has-hole) unsure)) (define f))
-              (report-deferred)
+              (when (not (or (has-hole) unsure)) (define f))
```

## borrow check: env

```diff
-(and (<= (Pointer.get env-lo i) e) (>= (Pointer.get env-hi i) e)))
-                (die-borrowed
+false)
+                (die-borrowed
```

## borrow check: moved locals

```diff
-(when (and (or (not (Pointer.get env-moved i)) (Pointer.get env-kept i))
+(when (and true
```

## borrow check: pending args

```diff
-(when (and (<= (Pointer.get val-lo v) e) (>= (Pointer.get val-hi v) e))
+(when false
```

## use after move

```diff
-(when (Pointer.get env-moved e)
+(when false
```

## scope escape

```diff
-(when (>= (Pointer.get val-hi v) depth)
+(when false
```

## scope escape off by one

```diff
-(when (>= (Pointer.get val-hi v) depth)
+(when (> (Pointer.get val-hi v) depth)
```

## loop moves

```diff
-(do (when (and (Pointer.get env-moved i) (not (Pointer.get snap (+ base i))))
+(do (when false
```

## branch swap

```diff
-(Pointer.set! env-moved i          saved)
```

## branch merge

```diff
-(when (Pointer.get snap (+ snap-top i)) (Pointer.set! env-moved i true))
+(when false (Pointer.set! env-moved i true))
```

## move: borrow check

```diff
-          (when (managed t) (check-unborrowed e n))
```

## move: zero slot

```diff
-(do (emit-store (emit-zero t) slot)
-                      (Pointer.set! env-moved e    true)
+(do (Pointer.set! env-moved e true)
```

## read ref keeps borrow

```diff
-                (widen-borrow v (Pointer.get env-lo e) (Pointer.get env-hi e))
```

## read ref keeps inner borrow

```diff
-                  (widen-inner v (Pointer.get env-in-lo e) (Pointer.get env-in-hi e)))
+                  ())
```

## ref: inner borrow

```diff
-              (widen-inner v (Pointer.get env-lo e) (Pointer.get env-hi e))
```

## ref: member keeps inner borrow

```diff
-          (widen-inner v (Pointer.get val-in-lo from) (Pointer.get val-in-hi from)))))
+          ())))
```

## copy borrows

```diff
-                (absorb-inner v r)
-                (is-code v (Pointer.get val-code r))
+                (is-code v (Pointer.get val-code r))
```

## copy does not borrow the original

```diff
-                (absorb-inner v r)
-                (is-code v (Pointer.get val-code r))
+                (absorb-value v r)
+                (is-code v (Pointer.get val-code r))
```

## ref: unmoved

```diff
-(do (check-unmoved e n)
-                (emit-ref
+(do (emit-ref
```

## set!: borrow check

```diff
-                    (when (or (managed (type-of v)) (or (overlaps (type-of v)) (borrows (type-of v))))
-                      (check-unborrowed e n))
```

## set!: borrower is borrowed

```diff
-(or (overlaps (type-of v)) (borrows (type-of v)))
+(overlaps (type-of v))
```

## set!: older only

```diff
-                    (check-older e v n)
-                    (widen-local e v)
+                    (widen-local e v)
```

## set!: borrows

```diff
-                    (widen-local e v)
```

## while: again

```diff
-(when (/= (borrow-sum) borrowed)
+(when false
```

## while: until nothing changes

```diff
-                (gen-while n a)
+                (gen-loop n a)
```

## while: lambdas once

```diff
-                (set! lambda-count lambdas)
```

## while: slots once

```diff
-(set! out-len      out-mark)
```

## set!: drop old

```diff
-                    (emit-drop (Pointer.get env-val e) (type-of v))
```

## set!: type

Also without inference.

```diff
-(do (expect v (Pointer.get env-type e) n (next name))
+(do
```

## set!: revives

```diff
-                    (Pointer.set! env-moved e false))
+)
```

## if: result borrows then

```diff
-(do (borrow-from v x) (borrow-from v y) (is-either v x y) v)
+(do (borrow-from v y) (is-either v x y) v)
```

## if: result borrows else

```diff
-(do (borrow-from v x) (borrow-from v y) (is-either v x y) v)
+(do (borrow-from v x) (is-either v x y) v)
```

## call: result borrows args

```diff
-(when (or (borrows ret) (and noting (leads-away ret)))
-      (do (set! coming-out (comes-out s ret (type-of x)))
+(when (and (not (borrows ret)) (and noting (leads-away ret)))
+      (do (set! coming-out (comes-out s ret (type-of x)))
```

## C call: small integers are extended

```diff
-        (when (or (= p t-bool) (and (numeric p) (< (Pointer.get num-bits p) 32)))
+        (when false
```

## C call: extended by their sign

```diff
-          (emit (if (signed-int p) " {signext}" " {zeroext}")))))
+          (emit " {signext}"))))
```

## register: result fits the arguments

```diff
-(when (and (is-ref p) (not (points-into ret (ty-arg p))))
+(when false
```

## register: any result that borrows

```diff
-      (when (borrows ret)
-        (while (< i (params-of ft))
+      (when (is-ref ret)
+        (while (< i (params-of ft))
```

## call: only what fits

```diff
-(if (and (and (is-ref (type-of x)) (not (points-into (type-of v) (ty-arg (type-of x))))) (not (has-pointer (type-of v))))
+(if false
```

## call: into parts

```diff
-(or (or (= into -1) (is-part (ty-arg t) into)) (find-borrow (ty-arg t) into))
+(or (or (= into -1) (= (ty-arg t) into)) (find-borrow (ty-arg t) into))
```

## call: what an arg points to

```diff
-      (absorb-inner v x)
-      (absorb-value v x)
+      ()
+      (absorb-value v x)
```

## absorb: args

```diff
-              (absorb-value v (Pointer.get arg-val arg-count))
+              ()
```

## push-back: pending array

```diff
-array (push-arg (gen a) a) t (type-of array)]
-      (do
-        (check-array n t a)
-        (let [x 
+array (gen a) t (type-of array)]
+      (do
+        (check-array n t a)
+        (let [x 
```

## aset: pending array

```diff
-array (push-arg (gen a) a) t (type-of array)]
-      (do
-        (check-array n t a)
-        (let [i 
+array (gen a) t (type-of array)]
+      (do
+        (check-array n t a)
+        (let [i 
```

## set-field: pending

```diff
-v    (push-arg (gen-as a t n) a)
+v (gen-as a t n)
```

## match: field borrows

```diff
-(absorb-value v r)
```

## nth: result borrows

```diff
-(do (set! arg-count base) (borrow-from v r) v)
+(do (set! arg-count base) v)
```

## nth: pending array

```diff
-r    (push-arg (gen-array-ref n a) a)
-          i
+r (gen-array-ref n a)
+          i
```

## field: result borrows

```diff
-(do (borrow-from v r) (reach-field v t f) v)
+(do (reach-field v t f) v)
```

## match-ref: binding borrows

```diff
-(do (borrow-from fp r) (bind-value (value name) fp)
+(do (bind-value (value name) fp)
```

## match: zero moved field

```diff
-(when (managed ft) (emit-store (emit-zero ft) fp))
```

## aset!: managed

```diff
-      (do
-        (check-in-place n t)
-        (let [i (gen-as (next a) t-int
+      (do
+        (let [i (gen-as (next a) t-int
```

## aset!: pending array

```diff
-r (push-arg (gen-array-ref n a) a) t (ty-arg (ty-arg (type-of r)))]
+r (gen-array-ref n a) t (ty-arg (ty-arg (type-of r)))]
```

## aset: drop old

```diff
-              (emit-drop p (ty-arg t)) (emit-store x p) (absorb
+              (emit-store x p) (absorb
```

## set-field!: managed

```diff
-        (check-in-place n (Pointer.get field-type f))
```

## set-field!: pending

```diff
-r    (push-arg (gen-as a (make-type ty-ref t) n) a)
+r (gen-as a (make-type ty-ref t) n)
```

## set-field: drop old

```diff
-              (emit-drop p ft) (emit-store x p) (absorb
+              (emit-store x p) (absorb
```

## Pointer.get managed

```diff
-      (do (check-raw n t)
-          (let [v (if volatile
+      (do (let [v (if volatile
```

## Pointer.set! managed

```diff
-      (do (check-raw n t)
-          (let [v (gen-as
+      (do (let [v (gen-as
```

## Array.append-raw managed

```diff
-        (check-raw n (ty-arg t))
-        (let [from
+        (let [from
```

## exhaustive

```diff
-              (when (not covered)
+              (when false
```

## call: arg types

Also without inference.

```diff
-(push-arg (gen-as arg (param-of t (- arg-count base)) n) arg)
-
+(push-arg (gen arg) arg)
+
```

## return type

Also without inference.

```diff
-(do (expect v ret f (next params))
+(do
```

## compare: same types

Also without inference.

```diff
-              (expect y t n (next a))
-              (let [base arg-count
+              (let [base arg-count
```

## discard: drop

```diff
-(do (drop-value v) (scope-end depth 0 n))
+(scope-end depth 0 n)
```

## no refs in raw memory

```diff
-(do (when (is-ref t) (die-in n "bad type"))
+(do
```

## no borrows in raw memory

```diff
-        (when (borrows t) (die-type-in n "holds a reference, cannot be used here: " t))
+        ()
```

## no ref to ref

Also without inference.

```diff
-    (do (when (is-ref t) (die-use n "cannot borrow a reference"))
+    (do
```

## struct managed

```diff
-(when (managed ft) (Pointer.set! type-managed t true))
+()
```

## params immutable

```diff
-                        (Pointer.set! env-mut (- env-count 1) false))
-                    (push-env (value p) v t false false))
-                  (set! p (next p))
-                  (set! v (+ v 1))))))
-        (watch-test f ret)
-        (let [v (gen (next params))]
-          (do (if (= ret t-unit)
-                (do (drop-value v)
-                    (scope-end 0 0
+                        ())
+                    (push-env (value p) v t false false))
+                  (set! p (next p))
+                  (set! v (+ v 1))))))
+        (watch-test f ret)
+        (let [v (gen (next params))]
+          (do (if (= ret t-unit)
+                (do (drop-value v)
+                    (scope-end 0 0
```

## sum: drop by tag

```diff
-                  (do (emit-if-variant tag t v)
+                  (do (emit-if (emit-const t-bool 1))
```

## struct: element size

```diff
-(Pointer.set! type-size t (round-up size (Pointer.get type-align t)))
+(Pointer.set! type-size t size)
```

## sum: set! while borrowed

```diff
-(or (overlaps (type-of v)) (borrows (type-of v)))
+(borrows (type-of v))
```

## sum: in place

```diff
-(when (overlaps t) (die-type-in n "cannot be replaced in place: " t))
+()
```

## sum: overlaps is inherited

```diff
-(or (= (ty-kind t) ty-sum) (overlaps ft))
+(= (ty-kind t) ty-sum)
```

## closure: captures stay

```diff
-          (when (managed t) (check-not-captured e n))
```

## closure: borrows captures

```diff
-(absorb-args v base)
-                (is-code v (+ (* 4 (Pointer.get lambda-name q)) is-lambda))
+(set! arg-count base)
+                (is-code v (+ (* 4 (Pointer.get lambda-name q)) is-lambda))
```

## closure: result borrows from where it does

```diff
-            (do (absorb-inner v r)
+            (do
```

## closure: keeps what it owns

```diff
-(when (>= (Pointer.get val-hi v) 0)
+(when false
```

## closure: type does not tell

```diff
-          (= (ty-kind t) ty-fn) true
-          (is-ref t)
+          (= (ty-kind t) ty-fn) false
+          (is-ref t)
```

## closure: pending callee

```diff
-r (push-arg (gen-callee n head) head)
+r (gen-callee n head)
```

## closure: result borrows

```diff
-(do (absorb-argument v (Pointer.get arg-val i)) (set! i (+ i 1)))
+(set! i (+ i 1))
```

## closure: drop captures

```diff
-(do (when (managed t) (emit-drop (emit-env-member p q (+ i 2)) t))
+(do
```

## closure: environment padding

```diff
-(set! at (+ (round-up at (align-of t)) (size-of t)))
+(set! at (+ at (size-of t)))
```

## closure: environment size

```diff
-(let [i (Pointer.get lambda-cap q) end (+ i (Pointer.get lambda-caps q)) at 16]
+(let [i (Pointer.get lambda-cap q) end (+ i (Pointer.get lambda-caps q)) at 0]
```

## main: type

```diff
-(set! at-form (Pointer.get fn-node i)) (check-main s)
+(set! at-form (Pointer.get fn-node i)) ()
```

## generic data: number of arguments

```diff
-    (and (= (chain-len (type-args n)) (params-of d))
+    (and true
```

## generic data: arguments are stored

```diff
-(or (= k ty-fn) (not (is-ref p)))
+true
```

## generic data: same name

```diff
-(or (not data) (= (tm-arg a) (tm-arg b)))
+true
```

## generic data: same arguments

```diff
-(do (set! ok (unify (tm-param a i) (tm-param b i))) (set! i (+ i 1)))
+(do (when (not data) (set! ok (unify (tm-param a i) (tm-param b i)))) (set! i (+ i 1)))
```

## generic data: unknown parameter

```diff
-(when (or (= x t-unit) (> sv-count (params-of t)))
+(when (= x t-unit)
```

## generic data: parameter names

```diff
-            (do (when (not (is-tyvar p)) (die (line-of f) "bad deftype"))
+            (do
```

## generic data: pattern of the type

```diff
-(if (= (member-type s) (def-of t))
+(if true
```

## data: defined earlier

```diff
-(when (not (Pointer.get type-defined d))
+(when false
```

## data: held through an argument

```diff
-            (Pointer.set! param-inline (+ (Pointer.get type-param t) (Pointer.get tm-b r)) true)
+            ()
```

## data: argument not held

```diff
-(do (when (Pointer.get param-inline (+ (Pointer.get type-param d) i))
+(do (when true
```

## data: endless instances

```diff
-          (when (>= same max-depth)
-            (die-sym inf-line
+          (when false
+            (die-sym inf-line
```

## numeric: digits

```diff
-(when (not (is-digit (peek))) (die line "bad number"))
+()
```

## numeric: suffix

```diff
-(when (= t first-vector) (die line "bad number"))
+(when (= t first-vector) (set! t t-int))
```

## numeric: fractional integer

```diff
-(when decimal (die line "bad number"))
+()
```

## numeric: unsigned sign

```diff
-(and neg (not (signed-int t)))
+false
```

## numeric: magnitude

```diff
-(if (/= (- end i) len)
+(if true
```

```diff
-(> (- end i) len)
+false
```

## numeric: reserved type

```diff
-(or (or (node-is n "Unit") (node-is n "Bool")) (/= (number-type n) 0))
+(or (or (node-is n "Unit") (node-is n "Bool")) false)
```

## numeric: arithmetic

Also without inference.

```diff
-                  (expect x t n a)
-                  (expect y (if
+                  (expect y (if
```

## numeric: same operands

Also without inference.

```diff
-              (expect y (if (and (is-vector t) (shift-op h)) t-int t) n (next a))

```

## numeric: integer mod

```diff
-(and (sym-is s "mod") (floating lane)) "mod
+false "mod
```

## numeric: cast source

Also without inference.

```diff
-(when (not (numeric (type-of x)))
+(when false
```

## numeric: cast target

Also without inference.

```diff
-(when (not (numeric to))
+(when false
```

## numeric: inference

```diff
-(when (and (known-term t) (not (numeric t)))
+(when false
```

## numeric: inferred operators

```diff
-(when (/= (str-len problem) 0) (ifail-use n
+(when false (ifail-use n
```

## bits: integers

```diff
-(and (bit-op s) (floating lane)) "bit
+false "bit
```

## numeric: operators

Also without inference.

```diff
-(when (/= (str-len problem) 0) (die-use n
+(when false (die-use n
```

## bits: integer bit-not

Also without inference.

```diff
-(when (floating (if (is-vector t) (lane-of t) t)) (die-use
+(when false (die-use
```

## bits: inferred integer bit-not

```diff
-(when (floating (if (is-vector t) (lane-of t) t)) (ifail-use
+(when false (ifail-use
```

## bits: bit-not takes a number

Also without inference.

```diff
-      (do (expect x t n a)
-          (when (floating (if (is-vector t) (lane-of t) t)) (die
+      (do (when (floating (if (is-vector t) (lane-of t) t)) (die
```

## bits: inferred bit-not takes a number

```diff
-      (do (expect-term x t n a)
-          (when (floating (if (is-vector t) (lane-of t) t)) (ifail
+      (do (when (floating (if (is-vector t) (lane-of t) t)) (ifail
```

## vectors: arg types

Also without inference.

```diff
-(do (push-arg (gen-as arg (param-of t (- arg-count base)) n) arg) (set!
+(do (push-arg (gen arg) arg) (set!
```

## vectors: how many arguments

Also without inference.

```diff
-(do (arity n (params-of t))
-          (check-lanes n m a true)
+(do (check-lanes n m a true)
```

## vectors: a lane is a literal

Also without inference.

```diff
-(check-lanes n m a true)
+()
```

## vectors: an inferred lane is a literal

```diff
-(check-lanes n (Pointer.get sym-owner s) a false)
+()
```

## vectors: no lane after the last one

```diff
-(< (value a) (lane-limit m i))
+(<= (value a) (lane-limit m i))
```

## vectors: no lane below zero

```diff
-(and (>= (value a) 0) (< (value a)
+(and true (< (value a)
```

## vectors: a shuffle has the lanes of two

```diff
-(and (= k 6) (> i 1)) (* 2 n)
+(and (= k 6) (> i 1)) n
```

## vectors: set-lane has a lane too

```diff
-(and (= i 1) (or (= k 4) (= k 5))) n
+(and (= i 1) (= k 4)) n
```

## vectors: a mask is no number

```diff
-(and (is-mask t) (not (and (bit-op s) (not (shift-op s))))) "a mask
+false "a mask
```

## vectors: a mask is not shifted

```diff
-(not (and (bit-op s) (not (shift-op s))))
+(not (bit-op s))
```

## vectors: no division of integers

```diff
-(and (is-vector t) (and (or (sym-is s "/") (sym-is s "mod")) (not (floating lane)))) "vec
+false "vec
```

## vectors: one count for a shift

Also without inference.

```diff
-(expect y (if (and (is-vector t) (shift-op h)) t-int t) n (next a))
+(expect y t n (next a))
```

## vectors: one count for an inferred shift

```diff
-(expect-term y (if (and (is-vector t) (shift-op s)) t-int t) n (next a))
+(expect-term y t n (next a))
```

## vectors: a cast keeps the number of lanes

```diff
-(and (= (lanes-of x) (lanes-of to)) (= (is-mask x) (is-mask to)))
+(= (is-mask x) (is-mask to))
```

## vectors: a cast of a mask

```diff
-(and (= (lanes-of x) (lanes-of to)) (= (is-mask x) (is-mask to)))
+(= (lanes-of x) (lanes-of to))
```

## vectors: cast

Also without inference.

```diff
-(cond (not (can-cast from to)) (do (error-begin
+(cond false (do (error-begin
```

## vectors: inferred cast

```diff
-(and (not (can-cast from to)) (ierr n))
+false
```

## vectors: a cast that is not known yet

```diff
-(when (and (and (known-term to) (known-term from)) (and (not (can-cast from to)) (ierr n)))
+(when (and (not (can-cast from to)) (ierr n))
```

## vectors: masks have no arithmetic

```diff
-            (= k \m) (is-mask v)
-            (is-mask v) false
+            (= k \m) (is-mask v)
```

## vectors: numbers have no any

```diff
-(= k \m) (is-mask v)
+(= k \m) true
```

## vectors: abs needs a sign

```diff
-(= k \s) (or (floating lane) (signed-int lane))
+(= k \s) true
```

## vectors: sqrt is for floats

```diff
-(= k \f) (floating lane)
+(= k \f) true
```

## vectors: low needs something wider

```diff
-(= k \w) (/= (wider-vector v) 0)
+(= k \w) true
```

## vectors: bytes are bytes

```diff
-(= k \b) (/= lane t-byte)
+(= k \b) true
```

## vectors: bounds

```diff
-  %bad = arith.cmpi uge, %i, %starts : i64
+  %bad = arith.cmpi ugt, %i, %starts : i64
```

## vectors: bounds of the last lane

```diff
-  %room = arith.subi %len, %more : i64
+  %room = arith.subi %len, %zero : i64
```

## vectors: bounds of a short array

```diff
-  %starts = arith.maxsi %room, %zero : i64
+  %starts = arith.addi %room, %zero : i64
```

## vectors: which lane is outside

```diff
-    %which = arith.select %inside, %last, %i : i64
+    %which = arith.select %inside, %i, %i : i64
```

## fix: splat what fits

```diff
-(and (is-vector want) (or (= got (lane-of want)) (and (numeric got) (and (= (kind a) k-int) (not (is-mask want))))))
+(is-vector want)
```

## fix: splat no mask of a number

```diff
-(cond (and (numeric from) (not (is-mask to)))
+(cond (numeric from)
```

## near: only of the vector that is there

```diff
-(or (= near-only 0) (= near-only t))
+true
```

## near: what is added to the module of a vector

```diff
-(when (and (= (Pointer.get sym-kind r) g-fn) (= (vector-in-name r) v)) (near-global r))
+()
```

## near: a vector of another size

```diff
-(when (< far best) (do (set! best far) (set! found t)))
+()
```

## near: the short name of a type

```diff
-(let [t (if (= c 0) 0 (type-called long (- src-len long)))] (do (text-drop long) t))
+(do (text-drop long) 0)
```

## pointer: address of a pointer

Also without inference.

```diff
-      (do (when (/= (ty-kind (type-of p)) ty-ptr)
-            (die-part n "expected a pointer, got " (type-of p) a ty-ptr))
-          (set! v (fresh t-int))
+      (do (set! v (fresh t-int))
```

## pointer: call what is at a pointer

Also without inference.

```diff
-          (when (/= (ty-kind (type-of p)) ty-ptr)
+          (when false
```

## pointer: inferred address of a pointer

```diff
-(do (pointed n a) t-int)
+(do (infer a) t-int)
```

## pointer: an address is an Int

Also without inference.

```diff
-(parse-pointee a)) i (gen-as (next a) t-int n)
+(parse-pointee a)) i (gen (next a))
```

## pointer: inferred address is an Int

```diff
-          (expect-term (infer (next a)) t-int n (next a))
-          (tm-make ty-ptr e))))
+          (tm-make ty-ptr e))))
```

## pointer: what is at an address

Also without inference.

```diff
-(make-type ty-ptr (parse-pointee a))
+(make-type ty-ptr (parse-type a))
```

## pointer: inferred what is at an address

```diff
-(when (or (= e t-unit) (= (tm-kind-of e) ty-ref)) (ifail n "bad type"))
+(when false (ifail n "bad type"))
```

## pointer: a type is not captured

```diff
-(or (node-is head "Pointer.at") (node-is head "Pointer.call")))
+(node-is head "Pointer.call"))
```

## pointer: the type of a call is not captured

```diff
-(or (node-is head "Pointer.at") (node-is head "Pointer.call")))
+(node-is head "Pointer.at"))
```

## show: does not use up what it shows

```diff
-(when (and (managed t) (not (node-is (value n) ".show")))
+(when false
```

## show: an error about its text is on its own line

```diff
-        (do (infer a) (set! inf-line (line-of n)) (tm-make ty-array t-byte))
+        (do (infer a) (tm-make ty-array t-byte))
```

## show: a function of the program comes first

```diff
-(and (sym-is s "show") (= (Pointer.get sym-kind s) g-none)) f-show
+(sym-is s "show") f-show
```

## show: so does one in a module

```diff
-(if (or (sym-is s "show") (sym-is s "str")) f-call (classify s))
+(classify s)
```

## show: so does a local

```diff
-(if (and (gives-way s) (>= (ienv-lookup s) 0)) f-call (form-of s))
+(form-of s)
```

## show: also when its code is made

```diff
-          (>= (lookup h) 0) (gen-call-value n (value n)) ; a local shadows a function
-          (= (form-of h) f-show) (do (arity n 1) (gen-show n a))
+          (= (form-of h) f-show) (do (arity n 1) (gen-show n a))
+          (>= (lookup h) 0) (gen-call-value n (value n)) ; a local shadows a function
```

## show: a closure captures that local

```diff
-(and (/= (form-of s) f-member) (not (gives-way s)))
+(/= (form-of s) f-member)
```

## inference: recursion

```diff
-(if together 0 mp-keep)
+mp-keep
```

## inference: kept error

```diff
-            (do (report-deferred) (die-use n "cannot infer type, use the")))
-          t)))
+            (die-in n "cannot infer type, use the"))
+          t)))
```

## inference: sig is general

```diff
-            (= (tm-kind-of a) tk-gen) false
+            (= (tm-kind-of a) tk-gen) true
```

## private

```diff
-                      (not (ns-inside c (Pointer.get sym-off t) (Pointer.get ns-private t)))))
+                      false))
```

## private: what a type provides

```diff
-(let [t (if (> (Pointer.get ns-private r) 0) r (ns-member-of r))]
+(let [t r]
```

## private: for the module that says so

```diff
-                      (not (ns-inside c (Pointer.get sym-off t) (Pointer.get ns-private t)))))
+                      (not (ns-inside c (Pointer.get sym-off t) (last-dot t)))))
```

## private: also in a do

```diff
-              (node-is head "do")
-              (let [child (next head)]
-                (while (/= child 0) (do (ns-survey child c) (set! child (next child)))))
```

## private: not asked of the head of a list

```diff
-        (if ns-quiet (set! ns-hushed true) (die-sym line "private" hidden)))))
+        (die-sym line "private" hidden))))
```

## private: only its own module

```diff
-                (or (= clen len) (= (Pointer.get src (+ coff len)) \.))))))
+                true))))
```

## private: has a definition

```diff
-          (ns-check-privates)
```

## use: one module has the name

```diff
-                                (do (when (and (>= found 0) (/= q found))
+                                (do (when false
```

## use: module exists

```diff
-          (ns-check-uses)
```

## use: for its own context

```diff
-            (let [at (Pointer.get ctx-uses level)]
+            (let [at (if (= use-count 0) 0 1)]
```

```diff
-                        (set! at (Pointer.get use-next (- at 1)))))
+                        (set! at (if (< at use-count) (+ at 1) 0))))
```

## use: top level first

```diff
-            (ns-fits s want mark) s
+            (and (/= mark 0) (ns-fits s want mark)) s
```

## names: local wins

```diff
-                  (if (>= local 0)
-                    (ns-use n local)
+                  (if false
+                    (ns-use n local)
```

## names: a local binds what was written with it

```diff
-                                (= (Pointer.get ns-bound-mark i) mark))))
+                                true)))
```

## names: a local of a macro has its own name

```diff
-            (if (/= mark 0)
-              (Pointer.set! node-val n (ns-new-name (value n) false))
+            (if false
+              (Pointer.set! node-val n (ns-new-name (value n) false))
```

## names: also one with a made name

```diff
-            (if (/= mark 0)
-              (Pointer.set! node-val n (ns-new-name (value n) false))
+            (if (and (/= mark 0) (= (Pointer.get sym-serial (value n)) 0))
+              (Pointer.set! node-val n (ns-new-name (value n) false))
```

## names: a made name makes way for a written one

```diff
-              (ns-keep-made (value n)))
+              ())
```

## names: a form is a form

```diff
-                (/= form f-call) (do (note-used head) (ns-walk-all a))
```

## names: true is true

```diff
-          (cond (and (= k k-sym) (ns-is-literal (value n))) ()
-                (= k k-sym)
+          (cond (= k k-sym)
```

## names: a built-in type is no macro

```diff
-                                   (= where in-type) (not (ns-is-type-word (value h)))
+                                   (= where in-type) true
```

## names: a local is nothing in a type

```diff
-                                   (= where in-type) (not (ns-is-type-word (value h)))
+                                   (= where in-type) (and (not (ns-is-type-word (value h))) (< (ns-bound-at h) 0))
```

## use: where a macro wrote it

```diff
-                              (if (= (Pointer.get node-ctx name) 0) c (Pointer.get node-ctx name)))
+                              c)
```

## names: not a name in scope

```diff
-                    (when (or (>= q before) (and (not unused) (not (ns-in-scope q))))
+                    (when (or (>= q before) (not unused))
```

## names: a new name for a local that makes way

```diff
-                    (when (or (>= q before) (and (not unused) (not (ns-in-scope q))))
+                    (when (or (>= q before) (not (ns-in-scope q)))
```

## names: a local makes way for what a macro means

```diff
-                      (do (ns-keep-free r)
+                      (do (when (/= (classify r) f-call) (ns-keep-free r))
```

## names: also for a form

```diff
-                      (do (ns-keep-free r)
+                      (do (when (= (classify r) f-call) (ns-keep-free r))
```

## names: so do its uses

```diff
-          (while (/= u 0)
-            (do (Pointer.set! node-val u fresh) (set! u (Pointer.get ns-use-next u)))))))
+          ())))
```

## names: a local hides a macro

```diff
-                                   (< (ns-bound-at h) 0)))
-                      (ns-head h (line-of n))
+                                   true))
+                      (ns-head h (line-of n))
```

## names: each expansion its own

```diff
-            (do (Pointer.set! node-mark c (+ mx-serial 1))
-                (Pointer.set! node-line c mx-line)))
+            (do (Pointer.set! node-mark c 2)
+                (Pointer.set! node-line c mx-line)))
```

## names: the caller's are the caller's

```diff
-                (when (= (Pointer.get node-ctx c) 0) (Pointer.set! node-ctx c cur-ctx))
-                (or (= k k-ref) (= k k-copy)) (Pointer.set! node-val c (mx-copy (value n) line))
+                ()
+                (or (= k k-ref) (= k k-copy)) (Pointer.set! node-val c (mx-copy (value n) line))
```

## names: a macro's can be where it ends up

```diff
-            (ns-resolve-in s cur-ctx want line 1)
-            r)))))
+            r
+            r)))))
```

## names: the caller's cannot

```diff
-                   (and (> mark 0) (not (ns-defined s want))))
+                   (and true (not (ns-defined s want))))
```

## names: nor what a macro's maker was given

```diff
-                   (and (> mark 0) (not (ns-defined s want))))
+                   (and (/= mark 0) (not (ns-defined s want))))
```

## names: what a macro defined is its own first

```diff
-      (if (>= own 0)
-        own
+      (if false
+        own
```

## names: what another defined is not

```diff
-          (= (Pointer.get ns-def-mark q) mark) true
+          true true
```

## names: nor what the program defined

```diff
-      (ns-defined-by q want mark)))
+      (ns-defined q want)))
```

## names: a type a macro defined provides its own

```diff
-          (let [t (ns-member-of q)] (and (>= t 0) (= (Pointer.get ns-def-mark t) mark)))))
+          false))
```

## names: built-in types

```diff
-          (= want as-type) (ns-is-type-word s)
-          false))
+          false))
```

## names: symbols without macros

```diff
-(do (name-source)
-        (read-top)
-        (read-safe-files)
+(do (name-source)
+        (Expand.Names.intern-keywords)
+        (read-top)
+        (read-safe-files)
```

## use: not asked of a type

```diff
-                                      (if ns-quiet
-                                        (set! ns-hushed true)
-                                        (die-sym line "ambiguous, in more than one used module" s)))
+                                      (die-sym line "ambiguous, in more than one used module" s))
```

## use: module from the inside out

```diff
-        (do (when (< found 0) (set! found (ns-in-modules u (Pointer.get use-from i) as-module 0)))
+        (do
```

```diff
-            (when (and (< found 0) (not (ns-module-exists u)))
-              (set! found (ns-in-modules u c as-module 0)))
+            ()
```

## use: an empty module

```diff
-                (ns-note-module (Pointer.get sym-off q) (Pointer.get sym-len q))
```

## names: local ends with its form

```diff
-                (ns-walk-all head))
-          (set! bound-count depth))))
+                (ns-walk-all head)))))
```

## names: a type where a type goes

```diff
-          (= want as-type) false
```

## names: what a type has

```diff
-        (if (ns-has-member (Pointer.get ns-typeform t) (+ off (+ dot 1))
-                           (- (Pointer.get sym-len q) (+ dot 1)))
-          t
-          -1)
+        t
```

## names: register keeps the C name

```diff
-          (when (and (node-is (value f) "register") (/= q (ns-word (value name)))) (ns-keep-link f name))
```

## macro: names of its module

```diff
-                      (mx-stamp (next params) c own other))))))))
+                      ())))))))
```

## macro: what its maker was given is not its own

```diff
-      (do (cond (= mark own)
-                (do (Pointer.set! node-mark n 1)
+      (do (cond true
+                (do (Pointer.set! node-mark n 1)
```

## macro: nor a local where it is called

```diff
-                (= mark 0) (Pointer.set! node-mark n other)
```

## macro: its parameters are its maker's or its caller's

```diff
-                      (mx-stamp params c own other)
```

## macro: a name in it is its writer's

```diff
-                      (not (and (= (Pointer.get dy-sym i) s) (= (Pointer.get dy-mark i) mark))))
+                      (/= (Pointer.get dy-sym i) s))
```

## macro: a function of the compiler keeps its name

```diff
-                (when (and (node-is (value f) "defndynamic") (/= (dy-classify word) d-call))
-                  (die-sym (line-of f) "already defined" q))
```

## macro: x# is new

```diff
-          (when (and (> len 1) (= (Pointer.get src (+ (Pointer.get sym-off s) (- len 1))) \#))
+          (when false
```

## macro: too many arguments

```diff
-          (when (< i argc) (die-macro-count line who argc)))))
+          ())))
```

## macro: name is free

```diff
-            (do (when (or (or (/= (ns-classify q) f-call) (ns-is-top word))
+            (do (when (or (or false false)
```

## macro: no top-level word in a module

```diff
-            (do (when (or (or (/= (ns-classify q) f-call) (ns-is-top word))
+            (do (when (or (or (/= (ns-classify q) f-call) (ns-is-top q))
```

## macro: not also a function

```diff
-      (do (when (/= (Pointer.get ns-macro q) 0) (die-sym (line-of f) "already defined" q))
+      (do
```

## macro: defndynamic sees its own

```diff
-(set! dy-base     saved-count)
```

## macro: division by zero

```diff
-          (= b 0) (do (dy-bad n) n)
```

## macro: template depth

```diff
-          (when (> dy-depth max-dy-depth) (die (line-of t) "nested too deeply"))
```

## macro: depth of what it builds

```diff
-        (when (> mx-depth max-nesting) (die (line-of n) "nested too deeply"))
+        ()
```

## macro: forms compared

```diff
-        (check-room dy-steps max-dy-steps)))
+        ()))
```

## macro: one list is equal to itself

```diff
-                      (= (value a) (value b)) true
```

## macro: and wants two Bools

```diff
-                (dy-bool (if (dy-truth n (dy-eval a)) (dy-truth n (dy-eval (next a))) false)))
+                (if (dy-truth n (dy-eval a)) (dy-eval (next a)) (dy-bool false)))
```

## macro: or wants two Bools

```diff
-                (dy-bool (if (dy-truth n (dy-eval a)) true (dy-truth n (dy-eval (next a))))))
+                (if (dy-truth n (dy-eval a)) (dy-bool true) (dy-eval (next a))))
```

## macro: cond has a default

```diff
-      (do (when (= (mod (chain-len a) 2) 0) (die-in n "cond needs a default"))
+      (do (when (= a 0) (die-in n "cond needs a default"))
```

## macro: numbers that can be written

```diff
-    (do (when (or (> v 999999999999999999) (< v -999999999999999999)) (dy-bad n))
+    (do
```

## macro: product that fits

```diff
-          (do (when (and (/= a 0) (/= (/ (* a b) a) b)) (dy-bad n))
-              (dy-result n (* a b)))
+          (dy-result n (* a b))
```

## macro: splice only in a list

```diff
-            (dy-tagged t s-splice) (do (dy-bad t) t)
```

## macro: note for any name

```diff
-    (when (>= mx-name 0)
+    (when (> mx-name 0)
```

## macro: error text as it reads

```diff
-        (emit-text (value x) (Pointer.get node-len x))
+        (emit-source (value x) (Pointer.get node-len x))
```

## macro: gensym is new

```diff
-                    (when (>= q before) (set! found q))))))
-          (Pointer.set! sym-serial found mx-serial)
+                    (set! found q)))))
+          (Pointer.set! sym-serial found mx-serial)
```

## macro: x# is not a name of the program

```diff
-                        (if (= (Pointer.get sym-serial q) mx-serial)
+                        (if true
```

## macro: its literals are on the line of the call

```diff
-                (Pointer.set! node-line c mx-line)))
-          (cond (= k k-sym)
+                ()))
+          (cond (= k k-sym)
```

## macro: in the value of a global

```diff
-                (do (mx-expand rest in-code)
-                    (when (and (= (kind rest) k-list)
+                (do
+                    (when (and (= (kind rest) k-list)
```

## macro: in the size of a static

```diff
-                            (when (/= (next t) 0) (mx-expand (next t) in-code))
```

## macro: in the alignment of a static

```diff
-                            (when (/= (next (next t)) 0) (mx-expand (next (next t)) in-code))))))
+                            ()))))
```

## macro: static keeps its name

```diff
-(or (or (sym-is s "static") (sym-is s "offer")) (or
+(or (sym-is s "offer") (or
```

## names: numeric types are built in

```diff
-(or (/= (type-called (Pointer.get sym-off s) (Pointer.get sym-len s)) 0)
+(or false
```

## names: cast takes a type

```diff
-                (or (or (= form f-the) (= form f-cast)) (or
+                (or (= form f-the) (or
```

## names: Pointer.at takes a type

```diff
-(or (= form f-pointer-at) (= form f-pointer-call)))
+(= form f-pointer-call))
```

## names: Pointer.call takes a type

```diff
-(or (= form f-pointer-at) (= form f-pointer-call)))
+(= form f-pointer-at))
```

## macro: a number keeps its type

```diff
-          (Pointer.set! node-type c (Pointer.get node-type n)) ; of a number
```

## macro: numbers of two types differ

```diff
-                                (or (= k k-str) (= (Pointer.get node-type a) (Pointer.get node-type b))))
+                                true)
```

## macro: equal numbers are equal

```diff
-                      (or (= k k-str) (= k k-number))
+                      (= k k-str)
```

## macro: a number is written with its type

```diff
-                  (text-cstr (Pointer.get num-suffix (Pointer.get node-type v)))))
+                  ()))
```

## names: a parameter of a type is no type

```diff
-(ns-walk-deftype (if (= (kind name) k-list) name rest))
+(ns-walk-deftype rest)
```

## private: a macro's own

```diff
-          (when (and (>= found 0) (/= want as-module)) (ns-check-hidden found at want line))
```

## use: a private name does not count

```diff
-                                (>= (ns-hidden q c want) 0) (when (< kept 0) (set! kept q))
```

## use: a private name is still what is meant

```diff
-          (if (< found 0) kept found))))
+          found)))
```

## names: a macro's own at the top level

```diff
-            (ns-fits s want mark) s
+            (and (= mark 0) (ns-fits s want mark)) s
```

## names: a macro's own through a use

```diff
-            (ns-in-uses s c want line mark))))
+            (/= mark 0) -1
+            (ns-in-uses s c want line mark))))
```

## names: a macro that a macro made is its own

```diff
-                (Pointer.set! node-ctx f c)
-                (ns-note-defined q c name)
+                (Pointer.set! node-ctx f c)
+                (ns-note-module (Pointer.get sym-off q) (ns-outer (Pointer.get sym-off q) (Pointer.get sym-len q)))
```

## names: a template goes with what its maker defined

```diff
-                  (set! form (Pointer.get mx-form by)))))
+                  (set! by 0))))
```

## names: so does the body of a macro

```diff
-          form (if (= mark 1) dy-form-now 0)]
+          form 0]
```

## names: where the maker defined it

```diff
-(set! at   (Pointer.get node-ctx form))
```

## names: a function that is called has its own maker

```diff
-              (set! dy-form-now form)
```

## names: and its caller has its own again

```diff
-                (do (set! dy-form-now saved-form)
+                (do
```

## names: built-in names are no macro's own

```diff
-      (do (when (and (>= mark 1) (ns-is-taken s want)) (do (set! by 0) (set! form 0)))
+      (do
```

## use: the module that the macro makes

```diff
-            found (ns-own u (Pointer.get use-mark i) as-module c (Pointer.get use-line i))]
+            found -1]
```

## use: not one that another made

```diff
-      (do (while (and (/= at 0) (/= (Pointer.get opened-mark (- at 1)) mark))
-            (set! at (Pointer.get opened-next (- at 1))))
-          (/= at 0))))
+      true))
```

## use: also when another opens it

```diff
-                      (Pointer.set! opened-next opened-count (Pointer.get ns-openers m))
```

## use: a module that only a name makes

```diff
-          (ns-note-opened q len c mark)
```

## use: a module of the caller is not the macro's

```diff
-        (while (> n (Pointer.get ctx-len c))
+        (while (> n 0)
```

## names: register in front of a dot

```diff
-(/= q (ns-word (value name)))) (ns-keep-link f name))
+(/= q (value name))) (ns-keep-link f name))
```

## names: register leaves the module out

```diff
-(name-node (ns-word (value name)) (line-of f))
+(name-node (value name) (line-of f))
```

## private: in a module

```diff
-          (when (= (Pointer.get ctx-len c) 0)
-            (if (node-is (value f) "opaque")
-              (die (line-of f) "opaque outside a module")
-              (die (line-of f) "private outside a module")))
```

## private: needs a name

```diff
-    (let [name (next (value f))]
-      (do (when (= name 0) (die (line-of f) "bad top-level form"))
-          (when (= (Pointer.get ctx-len c) 0)
+    (let [name (next (value f))]
+      (do
+          (when (= (Pointer.get ctx-len c) 0)
```

## private: only names

```diff
-              (do (expect-name name (line-of f))
-                  (when (> (Pointer.get ctx-len c)
+              (do
+                  (when (> (Pointer.get ctx-len c)
```

## use: needs a name

```diff
-      (do (when (= name 0) (die (line-of f) "bad top-level form"))
-          (while (/= name 0)
-            (do (expect-name name (line-of f))
-                (check-room use-count
+      (do
+          (while (/= name 0)
+            (do (expect-name name (line-of f))
+                (check-room use-count
```

## use: only names

```diff
-            (do (expect-name name (line-of f))
-                (check-room use-count max-uses)
+            (do
+                (check-room use-count max-uses)
```

## defmodule: has a name

```diff
-(do (when (/= (kind name) k-sym) (die (line-of f) "bad top-level form"))
-          (let [q     (ns-qualify c
+(do
+          (let [q (ns-qualify c
```

## macro: has a name

```diff
-          (expect-name name (line-of f))
-          (when (/= (kind params) k-arr)
+          (when (/= (kind params) k-arr)
```

## macro: parameters in square brackets

```diff
-          (when (/= (kind params) k-arr) (die (line-of f) "bad parameters"))
```

## macro: parameters are names

```diff
-                  (die (line-of f) "bad parameters"))
-                (set! p (next p))))
+                  ())
+                (set! p (next p))))
```

## macro: too few arguments

```diff
-              (do (when (>= i argc) (die-macro-count line who argc))
+              (do
```

## macro: wants a list

```diff
-    (do (when (and (/= (kind v) k-list) (/= (kind v) k-arr)) (dy-bad n)) v))
+    v)
```

## macro: wants a number

```diff
-    (do (when (/= (kind v) k-int) (dy-bad n)) (value v)))
+    (value v))
```

## macro: wants a Bool

```diff
-    (do (when (or (/= (kind v) k-sym) (and (/= (value v) s-true) (/= (value v) s-false)))
-          (dy-bad n))
-        (= (value v) s-true)))
+    (= (value v) s-true))
```

## macro: car of something

```diff
-    (cond (= code d-car) (do (when (= (value (dy-seq n x)) 0) (dy-bad n)) (value x))
+    (cond (= code d-car) (value (dy-seq n x))
```

## macro: cdr of something

```diff
-          (do (when (= (value (dy-seq n x)) 0) (dy-bad n))
-              (new-node (kind x)
+          (do (dy-seq n x)
+              (new-node (kind x)
```

## macro: nth that is there

```diff
-          (when (or (= x 0) (< i 0)) (dy-bad n))
+          (when (< i 0) (dy-bad n))
```

## macro: nth from the start

```diff
-          (when (or (= x 0) (< i 0)) (dy-bad n))
+          (when (= x 0) (dy-bad n))
```

## macro: a name out of names, numbers and strings

```diff
-                        (dy-bad n))
-                  (set! i (+ i 1)))))
+                        ())
+                  (set! i (+ i 1)))))
```

## macro: a name has a character

```diff
-          (when (= src-len off) (dy-bad n))
```

## macro: macro-error wants a string

```diff
-    (do (when (/= (kind x) k-str) (dy-bad n))
-        (error-begin mx-line)
+    (do (error-begin mx-line)
```

## macro: a hexadecimal number as it is written

```diff
-          (written (new-node k-int x line) start))))
+          (new-node k-int x line))))
```

## macro: the minus of a number as it is written

```diff
-(if neg (- start 1) start)
+start
```

## macro: a number that was calculated has no place in the source

```diff
-              (if (= start 0) (text-int (value v)) ; a macro calculated it
+              (if (= start -1) (text-int (value v)) ; a macro calculated it
```

## macro: a decimal is a number too

```diff
-(or (= (kind x) k-int) (= (kind x) k-number))
+(= (kind x) k-int)
```

## macro: no such name

```diff
-            (do (die-sym-in n "unbound symbol" s) n))))
+            n)))
```

## macro: no such function

```diff
-        (do (error-begin (line-of n))
-            (emit "unknown function: ") (emit-sym (value h))
-            (note-form n)
-            (when (Pointer.get ns-value q)
-              (do (fact "") (emit-sym q) (emit " is there when the program runs: a macro can call a defndynamic")))
-            (error-end)
-            n)
+        n
```

## macro: calls a name

```diff
-      (cond (= code 0) (do (die-in n "cannot call this") n)
+      (cond (= code 0) n
```

## macro: let takes pairs

```diff
-    (let [depth dy-count b (value bindings)]
-      (do (when (or (/= (kind bindings) k-arr) (/= (mod (chain-len b) 2) 0))
-            (die-in n "bad let bindings"))
+    (let [depth dy-count b (value bindings)]
+      (do
```

## macro: let binds names

```diff
-            (do (expect-name b (line-of n))
-                (dy-define b
+            (do
+                (dy-define b
```

## macro: rounds

```diff
-                    (when (> rounds max-rounds) (die (line-of n) "macro expands without end"))
```

## macro: depth of expansions

```diff
-        (when (> ns-depth max-nesting) (die (line-of n) "nested too deeply"))))
+        ()))
```

## macro: depth of evaluation

```diff
-        (when (> dy-depth max-dy-depth) (die (line-of n) "nested too deeply"))
```

## macro: forms evaluated

```diff
-        (when (> dy-evals max-dy-evals) (die (line-of n) "macro runs too long"))
```

## macro: all of what it makes can be a number

```diff
-                (Pointer.set! node-type n (Pointer.get node-type v)) ; of a number
```

## macro: a decimal without its suffix

```diff
-(when (not (and (= (Pointer.get node-type v) t-f64)
-                                    (dy-is-decimal (value v) (Pointer.get node-len v))))
+(when true
```

## names: a form keeps its name

```diff
-          (when (and (not (node-is (value f) "deftype")) (/= (ns-classify q) f-call))
+          (when (and (not (node-is (value f) "deftype")) false)
```

## volatile: gen passes it on, load

```diff
-(gen-pointer-get n a true)
+(gen-pointer-get n a false)
```

## volatile: gen passes it on, store

```diff
-(gen-pointer-set n a true)
+(gen-pointer-set n a false)
```

## volatile: a load that stays

```diff
-(emit "load volatile ")
+(emit "load ")
```

## volatile: a store that stays

```diff
-(emit "  store volatile ")
+(emit "  store ")
```

## volatile: one access

```diff
-(do (emit " {alignment = ") (emit-int (align-of t)) (emit " : i64} : "))
+(emit " : ")
```

## volatile: load is inferred

```diff
-(or (= f f-pointer-get) (= f f-get-volatile))
+(= f f-pointer-get)
```

## volatile: store is inferred

```diff
-(or (= f f-pointer-set) (= f f-set-volatile))
+(= f f-pointer-set)
```

## Pointer.of: only what is exported

```diff
-(and (/= (Pointer.get sym-fn s) 0) (/= (Pointer.get sym-link s) 0))
+(/= (Pointer.get sym-fn s) 0)
```

## Pointer.of: only what this program defines

```diff
-(and (/= (Pointer.get sym-fn s) 0) (/= (Pointer.get sym-link s) 0))
+(/= (Pointer.get sym-link s) 0)
```

## Pointer.of: a local is not a function

Also without inference.

```diff
-(or (not (names-export a)) (>= (lookup (value a)) 0))
+(not (names-export a))
```

## Pointer.of: a local is not a function, says inference

```diff
-(and (names-export a) (< (ienv-lookup (value a)) 0))
+(names-export a)
```

## Pointer.call: number of arguments

```diff
-          (arity n (+ (params-of t) 2))
```

## Pointer.call: a type and a pointer

```diff
-      (when (= a 0) (die-count n 2))
```

## Pointer.call: the type of a function

```diff
-(when (/= (ty-kind t) ty-fn) (die-in n "expected (Fn [args] ret)"))
+()
```

## Pointer.call: what C can take

```diff
-(do (check-c-type n (param-of t i)) (set! i (+ i 1)))
+(set! i (+ i 1))
```

## Pointer.call: what C can give back

```diff
-(when (/= ret t-unit) (check-c-type n ret))
+(when false (check-c-type n ret))
```

## Pointer.call: a reference is not for C

```diff
-(when (not (is-plain t)) (die-type-in n "cannot be passed to or from C: " t))
+(when (not (or (is-ref t) (is-plain t))) (die-type-in n "cannot be passed to or from C: " t))
```

## Pointer.call: arguments are inferred

```diff
-(do (expect-term (infer arg) (tm-param t i) n arg)
+(do (infer arg)
```

## Pointer.call: a pointer, says inference

```diff
-(do (ifail-part n "expected a pointer, got " p (next a) ty-ptr) (new-var))
+(tm-arg t)
```

## asm: it has effects

```diff
-(emit "inline_asm has_side_effects \"")
+(emit "inline_asm \"")
```

## asm: memory is not what it was

```diff
-          (when (/= (next a) 0) (do (emit-text (next a)) (put \,)))
-          (emit "~{memory},~{cc}\"")
+          (when (/= (next a) 0) (do (emit-text (next a)) (put \,)))
+          (emit "~{cc}\"")
```

## asm: nor are the flags

```diff
-          (when (/= (next a) 0) (do (emit-text (next a)) (put \,)))
-          (emit "~{memory},~{cc}\"")
+          (when (/= (next a) 0) (do (emit-text (next a)) (put \,)))
+          (emit "~{memory}\"")
```

## asm: text

Also without inference.

```diff
-      (do (when (/= (kind a) k-str) (die-in n "asm needs its text in quotes"))
+      (do
```

## asm: text, inference

```diff
-      (do (when (/= (kind a) k-str) (ifail n "asm needs its text in quotes"))
+      (do
```

## asm: constraints

Also without inference.

```diff
-          (when (< need 0) (die-in n "bad asm constraints"))
```

## asm: constraints, inference

```diff
-          (when (< need 0) (ifail n "bad asm constraints"))
```

## asm: constraints are text

Also without inference.

```diff
-clobbers false ok (= (kind c) k-str)]
+clobbers false ok true]
```

## asm: no operands in memory

```diff
-(when (or (= b \*) (= b \!)) (set! ok false))
+(when (= b \!) (set! ok false))
```

## asm: no jumps

```diff
-(when (or (= b \*) (= b \!)) (set! ok false))
+(when (= b \*) (set! ok false))
```

## asm: a constraint between the commas

```diff
-                      (cond (= b \,) (set! ok false)
-                            (= b \=)
+                      (cond (= b \=)
```

## asm: one output, and first

```diff
-(when (> i 0) (set! ok false))
+()
```

## asm: clobbers last

```diff
-                            clobbers (set! ok false)
```

## asm: no constraint is missing

```diff
-            (if (and ok (not starts)) inputs -1)))))
+            (if ok inputs -1)))))
```

## asm: as many inputs as constraints

Also without inference.

```diff
-          (when (/= (chain-len arg) need)
-            (die-count n
+          (when false
+            (die-count n
```

## asm: as many inputs as constraints, inference

```diff
-          (when (/= (chain-len arg) need)
-            (iarity n
+          (when false
+            (iarity n
```

## asm: inputs are Int

Also without inference.

```diff
-(push-arg (gen-as arg t-int n) arg)
+(push-arg (gen arg) arg)
```

## asm: inputs are Int, inference

```diff
-(expect-term (infer arg) t-int n arg)
+(infer arg)
```

## asm: result

```diff
-(= (Pointer.get src (value (next a))) \=)) t-int t-unit))
+false) t-int t-unit))
```

## export: form

```diff
-          (when (or (/= (kind (next name)) k-str) (= (Pointer.get node-len (next name)) 0))
+          (when false
```

## export: number of arguments

```diff
-          (node-is head "export")
-          (arity f 1)
+          (node-is head "export")
+          ()
```

## export: the name is looked up

```diff
-                  (Pointer.set! node-val name (ns-resolve name as-value (line-of f))))
+                  ())
```

## export: the word is taken

```diff
-(or (sym-is s "export") (sym-is s "defn"))
+(sym-is s "defn")
```

## export: the module is left out

```diff
-(name-node (ns-word s) (line-of f)) (next name))]
+(name-node s (line-of f)) (next name))]
```

## export: reserved names

```diff
-      (do (check-link f link)
-          (when (sym-is s "main")
+      (do
+          (when (sym-is s "main")
```

## export: main

```diff
-          (when (sym-is s "main") (die-sym (line-of f) "linker name is reserved" s))
```

## export: once

```diff
-          (when (>= (find-export link) 0)
+          (when false
```

## export: only a function

```diff
-          (do (when (/= (Pointer.get sym-kind s) g-fn) (die-sym line "unknown function" s))
+          (do
```

## export: one name for a function

```diff
-              (when (/= (Pointer.get sym-link s) 0) (die-sym line "already has a linker name" s))
```

## export: not generic

```diff
-          (when (Pointer.get fn-generic (Pointer.get sym-fn s))
+          (when false
```

## export: parameters

```diff
-            (do (when (not (passes-c (param-of t p)))
+            (do (when false
```

## export: result

```diff
-          (when (not (or (= ret t-unit) (passes-c ret)))
+          (when false
```

## export: a type that was registered

```diff
-          (when (and (>= other 0) (/= (Pointer.get sym-type other) t))
+          (when false
```

## export: takes the place of a declaration

```diff
-          (and (< other 0) (< (find-export link) 0)))))
+          (< other 0))))
```

## export: the linker sees it

```diff
-visible (or exported (is-main s))]
+visible (is-main s)]
```

## export: a small result is extended

```diff
-(if exported (emit-c-result ret) (emit-type ret))
+(emit-type ret)
```

## drop function: only drop

```diff
-      (do (when (not (node-is what "drop")) (die-sym (line-of f) "cannot implement" (value what)))
+      (do
```

## drop function: of a deftype

```diff
-          (when (= d 0) (die-sym (line-of f) "only a deftype can have a drop function" s))
```

## drop function: in the module of its type

```diff
-        (ns-inside c (Pointer.get ctx-off home) (Pointer.get ctx-len home))
+        true
```

## drop function: in the file of its type

```diff
-            (= c home)))))
+            true))))
```

## drop function: a module in the file of its type

```diff
-        (do (while (and (/= c 0) (/= c home)) (set! c (Pointer.get ctx-parent c)))
+        (do
```

## drop function: one for a type

```diff
-          (when (/= (Pointer.get type-drop d) 0)
+          (when false
```

## drop function: exists

```diff
-      (do (when (/= (Pointer.get sym-kind s) g-fn) (die-sym (line-of f) "unknown function" s))
+      (do
```

## drop function: its type

```diff
-          (when (not (unify got want))
+          (when (not (do (unify got want) true))
```

## drop function: name is taken

```diff
-(or (sym-is s "implement") (sym-is s "on-gpu"))))))))
+(sym-is s "on-gpu")))))))
```

## drop function: makes a type managed

```diff
-            (when (has-drop t) (Pointer.set! type-managed t true))
```

## drop function: not for what was moved out

```diff
-      (do (emit-if (emit-binary t-bool "arith.cmpi " "ne," mark (emit-const (type-of mark) 0)))
+      (do (emit-if (emit-const t-bool 1))
```

## drop function: before the fields

```diff
-      (do (emit-if (emit-binary t-bool "arith.cmpi " "ne," mark (emit-const (type-of mark) 0)))
-          (emit "  func.call ")
+      (do (emit-if (emit-binary t-bool "arith.cmpi " "ne," mark (emit-const (type-of mark) 0)))
+          (emit-drop-data p t)
+          (emit "  func.call ")
```

```diff
-          (emit "(") (emit-val p) (emit ") : (ptr) -> ()\n")
-          (emit-drop-data p t)
+          (emit "(") (emit-val p) (emit ") : (ptr) -> ()\n")
```

## drop function: the fields as well

```diff
-          (emit "(") (emit-val p) (emit ") : (ptr) -> ()\n")
-          (emit-drop-data p t)
+          (emit "(") (emit-val p) (emit ") : (ptr) -> ()\n")
```

## drop function: mark of a struct

```diff
-              (when (has-drop t) (set! v (emit-insert v (emit-const t-byte 1) len)))
```

## drop function: room for the mark of a struct

```diff
-          (when (and (= start 0) (has-drop t)) (set! size (+ size 1))) ; its mark
```

## drop function: tags from 1

```diff
-    (+ (- variant (Pointer.get type-variant t)) (if (has-drop t) 1 0)))
+    (- variant (Pointer.get type-variant t)))
```

## drop function: room for the tag

```diff
-    (if (> (+ (Pointer.get type-variants t) (if (has-drop t) 1 0)) 256) t-int t-byte))
+    (if (> (Pointer.get type-variants t) 256) t-int t-byte))
```

## drop function: instances

```diff
-                  (when (Pointer.get fn-generic i) (do (instance i (drop-type t) (line-of f)) ()))
+                  ()
```

## drop function: instances that instances need

```diff
-    (do (while (do (when (= cur-inst (- inst-count 1)) (ask-drops))
+    (do (while (do (when (= inst-count 1) (ask-drops))
```

## drop function: no copy

```diff
-      (do (when (/= d 0)
-            (do (error-begin line)
+      (do (when false
+            (do (error-begin line)
```

## drop function: in the elements

```diff
-          (do (Pointer.set! owned-seen t owned-walk) (walk-owned (ty-arg t) what))
+          0
```

## drop function: in the fields

```diff
-                  (do (set! found (walk-owned (Pointer.get field-type f) what)) (set! f (+ f 1))))
+                  (set! f (+ f 1)))
```

## drop function: no copy of a closure

```diff
-                    (when (/= f 0)
-                      (do (set! cur-inst
+                    (when false
+                      (do (set! cur-inst
```

## drop function: no copy of a closure in something

```diff
-          (when (and (= (Pointer.get copy-line t) 0) (/= (find-owned t a-function) 0))
+          (when (and (= (Pointer.get copy-line t) 0) (= (ty-kind t) ty-fn))
```

## drop function: a closure that captured a closure

```diff
-          (and (= what held) (/= (Pointer.get fn-holds t) 0)))
+          false)
```

## drop function: match does not take apart

```diff
-(when (and (managed ft) (has-drop t))
+(when false
```

## drop function: match may copy what is plain

```diff
-(when (and (managed ft) (has-drop t))
+(when (has-drop t)
```

## drop function: not to C

```diff
-        (check-c-drops f ft)
```

## drop function: not from C

```diff
-    (let [i -1]
-      (while (< i (params-of ft))
+    (let [i 0]
+      (while (< i (params-of ft))
```

## kept: moved in one branch

```diff
-(when (and (or (not (Pointer.get env-moved i)) (Pointer.get env-kept i))
+(when (and (not (Pointer.get env-moved i))
```

## kept: only what can look

```diff
-                               (/= (find-owned (Pointer.get env-type i) a-look) 0)))
+                               true))
```

## kept: closures can look

```diff
-      (or (or (= what a-function) (= what a-look))
+      (or (= what a-function)
```

## kept: before the branches

```diff
-            (do (when (or (Pointer.get snap-kept (+ snap-top i))
+            (do (when (or false
```

## kept: the first branch

```diff
-              (Pointer.set! snap-kept (+ base i) (Pointer.get env-kept i))
```

## kept: the second branch starts again

```diff
-(Pointer.set! env-kept i           kept)
```

## kept: not after set!

```diff
-(Pointer.set! env-kept e  false)
```

## kept: the next round of a loop

```diff
-            (do (when (Pointer.get env-kept i) (set! sum (+ sum 1)))
+            (do
```

## sealed: another defmodule

```diff
-              (do (keep-sealed (Pointer.get ctx-off c) (Pointer.get ctx-len c) true c (Pointer.get ctx-line c))
+              (do
```

## sealed: a definition with its name in front

```diff
-                (do (when (/= name 0)
-                      (do (keep-sealed
+                (do (when false
+                      (do (keep-sealed
```

## sealed: a macro with its name in front

```diff
-                (do (when (/= m 0)
-                      (keep-sealed (Pointer.get sym-off s)
+                (do (when false
+                      (keep-sealed (Pointer.get sym-off s)
```

## sealed: a type with its name

```diff
-                                       (node-is (value f) "deftype") (Pointer.get node-ctx f) (line-of f))
+                                       false (Pointer.get node-ctx f) (line-of f))
```

## sealed: a function with its name

```diff
-                (if (= len mlen) own (= (Pointer.get src (+ off mlen)) \.))))))
+                (if (= len mlen) true (= (Pointer.get src (+ off mlen)) \.))))))
```

## sealed: up to a dot

```diff
-                (if (= len mlen) own (= (Pointer.get src (+ off mlen)) \.))))))
+                (if (= len mlen) own true)))))
```

## sealed: what is inside is part of it

```diff
-              (do (when (and (in-module off len own m) (not (ctx-within c m))) (set! found m))
+              (do (when (and (in-module off len own m) (/= c m)) (set! found m))
```

## sealed: in a module

```diff
-        (when (= (Pointer.get ctx-len c) 0) (die (line-of f) "sealed outside a module"))
```

## sealed: on its own

```diff
-    (do (when (/= (next (value f)) 0) (die (line-of f) "bad top-level form"))
-        (when (= (Pointer.get ctx-len c) 0) (die (line-of f) "sealed
+    (do (when (= (Pointer.get ctx-len c) 0) (die (line-of f) "sealed
```

## sealed: no macro takes the word

```diff
-            (or (or (or (sym-is s "private") (sym-is s "sealed")) (or
+            (or (or (sym-is s "private") (or
```

## sealed: its names to a macro

```diff
-                    (check-given h (next h) m (line-of n))
```

## sealed: its names to a function of the compiler

```diff
-          (do (check-given-values h base q (line-of n))
+          (do
```

## sealed: its names to set!

```diff
-      (do (check-named h a (line-of a))
+      (do
```

## sealed: its names to export

```diff
-                  (do (check-named head name (line-of f))
+                  (do
```

## sealed: a form it wrote itself takes its names

```diff
-(set! found (and (ctx-within c m) (not (ctx-within from m))))
+(set! found (ctx-within c m))
```

## sealed: its names from a function of the compiler

```diff
-                    (check-returned v h q)
```

## sealed: a name that left the module is private

```diff
-          (do (when (and (> (Pointer.get node-lent n) 0) (/= want as-module))
+          (do (when false
```

## sealed: a copy of a lent name

```diff
-          (Pointer.set! node-lent c (Pointer.get node-lent n))
```

## sealed: a lent name that is all a macro makes

```diff
-                (Pointer.set! node-lent n (Pointer.get node-lent v))
```

## sealed: a piece of a lent name

```diff
-                (Pointer.set! node-lent s lent) ; a piece of a lent name does not make a name that is not
```

## sealed: the name after set! that a macro makes

```diff
-    (when (and (/= a 0) (do (mx-expand a in-code) (= (kind a) k-sym))) ; a macro can make the name
+    (when (and (/= a 0) (= (kind a) k-sym))
```

## names: a form in the place of a function

```diff
-      (do (when (= (kind head) k-list) (check-made head))
+      (do
```

## names: no dot in front, where it is used

```diff
-    (do (when (and (ns-is-own (value n)) (or (= own-ctx 0) (/= (Pointer.get node-ctx n) own-ctx)))
+    (do (when false
```

## names: no dot in front, where it is defined

```diff
-          (when (ns-is-own (value name)) (die-sym (line-of f) "a name cannot start with a dot" (value name)))
```

## safe: alloc that nobody defined

```diff
-              (and (not (Pointer.get ns-of-trusted r)) (or (sym-is r "alloc") (sym-is r "dealloc"))))
+              false)
```

## outside: a setter makes one too

```diff
-             (and (> (Pointer.get sym-len (ns-word r)) 4)
-                  (source-is (Pointer.get sym-off (ns-word r)) 4 "set-")))))
+             false)))
```

## sealed: a macro it calls itself

```diff
-      (not (or (= hm 1) (and (> hm 1) (and (> xm 1) (> hm xm)))))))
+      true))
```

## sealed: a macro in a macro that was given one

```diff
-      (not (or (= hm 1) (and (> hm 1) (and (> xm 1) (> hm xm)))))))
+      (<= hm 1)))
```

## sealed: its own code can give its names

```diff
-                (set! found (and (/= (Pointer.get node-mark n) 0)
+                (set! found (and true
```

## sealed: what a macro named in it

```diff
-                          (when (in-sealed (Pointer.get node-ctx f)) (keep-made q (Pointer.get node-ctx f)))))
+                          ()))
```

## sealed: only there

```diff
-                          (when (in-sealed (Pointer.get node-ctx f)) (keep-made
+                          (when true (keep-made
```

## safe: Pointer.at

```diff
-(or (sym-is s "Pointer.at") (sym-is s "Pointer.add"))
+(sym-is s "Pointer.add")
```

## safe: Pointer.add

```diff
-(or (sym-is s "Pointer.at") (sym-is s "Pointer.add"))
+(sym-is s "Pointer.at")
```

## safe: Pointer.get

```diff
-(or (or (sym-is s "Pointer.get") (sym-is s "Pointer.set!"))
-                    (or (sym-is
+(or (sym-is s "Pointer.set!")
+                (or (sym-is
```

## safe: Pointer.set!

```diff
-(or (or (sym-is s "Pointer.get") (sym-is s "Pointer.set!"))
-                    (or (sym-is
+(or (sym-is s "Pointer.get")
+                (or (sym-is
```

## safe: Array.unsafe-raw

```diff
-(or (sym-is s "Array.unsafe-raw") (sym-is s "Array.append-raw"))
+(sym-is s "Array.append-raw")
```

## safe: Array.append-raw

```diff
-(or (sym-is s "Array.unsafe-raw") (sym-is s "Array.append-raw"))
+(sym-is s "Array.unsafe-raw")
```

## safe: Pointer.to

```diff
-(or (sym-is s "Pointer.of") (sym-is s "Pointer.to"))
+(sym-is s "Pointer.of")
```

## safe: register

```diff
-(or (sym-is s "register") (sym-is s "static"))
+(sym-is s "static")
```

## safe: static

```diff
-(or (sym-is s "register") (sym-is s "static"))
+(sym-is s "register")
```

## safe: call alloc

```diff
-    (or (or (sym-is s "alloc") (sym-is s "dealloc"))
-        (or (or (sym-is s "write-bytes")
+    (or (sym-is s "dealloc")
+        (or (or (sym-is s "write-bytes")
```

## safe: call dealloc

```diff
-    (or (or (sym-is s "alloc") (sym-is s "dealloc"))
-        (or (or (sym-is s "write-bytes")
+    (or (sym-is s "alloc")
+        (or (or (sym-is s "write-bytes")
```

## safe: call write-bytes

```diff
-(or (sym-is s "write-bytes") (sym-is s "Pointer.null"))
+(sym-is s "Pointer.null")
```

## safe: call Pointer.null

```diff
-(or (sym-is s "write-bytes") (sym-is s "Pointer.null"))
+(sym-is s "write-bytes")
```

## safe: call cmd-get

```diff
-(or (sym-is s "cmd-get") (sym-is s "cmd-more"))
+(sym-is s "cmd-more")
```

## safe: call cmd-more

```diff
-(or (sym-is s "cmd-get") (sym-is s "cmd-more"))
+(sym-is s "cmd-get")
```

## safe: call pipe-fd

```diff
-(or (sym-is s "pipe-fd") (sym-is s "cmd-reset"))
+(sym-is s "cmd-reset")
```

## safe: call Raw.new

```diff
-(or (sym-is s "Raw.new") (sym-is s "Raw.free"))
+(sym-is s "Raw.free")
```

## safe: call Raw.free

```diff
-(or (sym-is s "Raw.new") (sym-is s "Raw.free"))
+(sym-is s "Raw.new")
```

## safe: C functions and raw memory

```diff
-(or (Pointer.get ns-raw r) (and (Pointer.get ns-of-trusted r) (unsafe-function r)))
+(and (Pointer.get ns-of-trusted r) (unsafe-function r))
```

## safe: its own function by such a name

```diff
-(and (Pointer.get ns-of-trusted r) (unsafe-function r))
+(unsafe-function r)
```

## safe: a C function

```diff
-(or (node-is (value f) "register")
-                    (and
+(or false
+                    (and
```

## safe: raw memory

```diff
-(and (node-is (value f) "def") (and (= (kind v) k-list) (node-is (value v) "static")))
+false
```

## safe: raw memory from a macro

```diff
-(when (and (node-is (value f) "def") (/= v 0)) (mx-expand v in-code))
+()
```

## safe: main

```diff
-(when (or (sym-is q "main") (or (sym-is q "alloc") (sym-is q "dealloc")))
+(when (or (sym-is q "alloc") (sym-is q "dealloc"))
```

## safe: define alloc

```diff
-(when (or (sym-is q "main") (or (sym-is q "alloc") (sym-is q "dealloc")))
+(when (or (sym-is q "main") (sym-is q "dealloc"))
```

## safe: define dealloc

```diff
-(when (or (sym-is q "main") (or (sym-is q "alloc") (sym-is q "dealloc")))
+(when (or (sym-is q "main") (sym-is q "alloc"))
```

## safe: define it again

```diff
-(when (Pointer.get ns-of-trusted q) (die-sym (line-of f) "already defined" q))
+()
```

## safe: set!

```diff
-(when (= form f-set) (check-set head a))
+()
```

## safe: set! its own

```diff
-              (when (Pointer.get ns-of-trusted r)
-                (die-sym (line-of a)
+              (when true
+                (die-sym (line-of a)
```

## safe: set! given to a macro of trusted code

```diff
-(when (and (or (Pointer.get node-safe a) (Pointer.get node-safe h)) (< (ns-bound-at a) 0))
+(when (and (Pointer.get node-safe a) (< (ns-bound-at a) 0))
```

## safe: set! a local

```diff
-(when (and (or (Pointer.get node-safe a) (Pointer.get node-safe h)) (< (ns-bound-at a) 0))
+(when (or (Pointer.get node-safe a) (Pointer.get node-safe h))
```

## safe: set! by a macro of trusted code

```diff
-(when (and (or (Pointer.get node-safe a) (Pointer.get node-safe h)) (< (ns-bound-at a) 0))
+(when (< (ns-bound-at a) 0)
```

## safe: open a module

```diff
-(when (Pointer.get ctx-safe c)
-                    (check-owner
+(when false
+                    (check-owner
```

## safe: a type by the name of a module

```diff
-(if (node-is (value f) "deftype")
-                                               (Pointer.get sym-len q)
+(if false
+                                               (Pointer.get sym-len q)
```

## safe: a dotted macro

```diff
-(when (and (/= m 0) (Pointer.get ns-of-safe s))
+(when false
```

## safe: a module in one of trusted code

```diff
-(set! n (ns-outer off n)))))))
+(set! n 0))))))
```

## safe: a module around one of trusted code

```diff
-(do (Pointer.set! ns-trusted-module (intern off n) true)
-            (set! n (ns-outer off n)))
+(do (Pointer.set! ns-trusted-module (intern off n) true)
+            (set! n 0))
```

## safe: a module with nothing in it

```diff
-(when (not (Pointer.get ctx-safe m))
-
+(when false
+
```

## safe: the module of a type

```diff
-(and (Pointer.get ns-of-trusted m) (/= (Pointer.get ns-typeform m) 0))
+false
```

## safe: the module Array

```diff
-(or (or (sym-is m "Array") (sym-is m "Pointer")) (or (sym-is m "Int") (sym-is m "Byte")))
+(or (or false (sym-is m "Pointer")) (or (sym-is m "Int") (sym-is m "Byte")))
```

## safe: the module Pointer

```diff
-(or (or (sym-is m "Array") (sym-is m "Pointer")) (or (sym-is m "Int") (sym-is m "Byte")))
+(or (or (sym-is m "Array") false) (or (sym-is m "Int") (sym-is m "Byte")))
```

## safe: the module Int

```diff
-(or (or (sym-is m "Array") (sym-is m "Pointer")) (or (sym-is m "Int") (sym-is m "Byte")))
+(or (or (sym-is m "Array") (sym-is m "Pointer")) (or false (sym-is m "Byte")))
```

## safe: the module Byte

```diff
-(or (or (sym-is m "Array") (sym-is m "Pointer")) (or (sym-is m "Int") (sym-is m "Byte")))
+(or (or (sym-is m "Array") (sym-is m "Pointer")) (or (sym-is m "Int") false))
```

## safe: trusted code finds its own first

```diff
-(when (and safe-code (not (Pointer.get ctx-safe c)))
+(when false
```

## safe: trusted code can use safe code

```diff
-                (when (< found 0) (set! found (ns-seek s c want line 0)))
+                ()
```

## safe: safe code finds its own

```diff
-(when (and safe-code (not (Pointer.get ctx-safe c)))
+(when safe-code
```

## safe: no look from inside trusted code

```diff
-c   (if (and (Pointer.get node-safe n) (not (Pointer.get ctx-safe (ctx-at n)))) 0 (ctx-at n))
+c (ctx-at n)
```

## safe: names that trusted code wrote

```diff
-(and (Pointer.get node-safe n) (and (= want as-value) (not ns-quiet)))
+(and (= want as-value) (not ns-quiet))
```

## safe: forms that trusted code wrote

```diff
-(when (and (Pointer.get node-safe n) (unsafe-form (value n)))
+(when (unsafe-form (value n))
```

## safe: top-level forms that trusted code wrote

```diff
-(and (Pointer.get node-safe word) (unsafe-top (value word)))
+(unsafe-top (value word))
```

## safe: what it evaluates

```diff
-(when (Pointer.get node-safe n) (set! now-safe true)) outer
+outer
```

## safe: what it evaluates is over

```diff
-(do (set! now-safe outer) (set! dy-depth (- dy-depth 1)) v)
+(do (set! dy-depth (- dy-depth 1)) v)
```

## safe: a module in its file

```diff
-(Pointer.set! ctx-safe m (Pointer.get ctx-safe c))
+()
```

## safe: a macro with a part of it

```diff
-(Pointer.set! node-safe f  (any-safe f))
+()
```

## safe: a dotted definition

```diff
-(ns-outer (Pointer.get sym-off q) (Pointer.get sym-len q)))
-                                             (line-of f))
+0)
+                                             (line-of f))
```

## safe: the module of a dotted definition

```diff
-(ns-outer (Pointer.get sym-off q) (Pointer.get sym-len q))))))
+0))))
```

## safe: its values

```diff
-(let [k (kind n) outer (written-as n)
-
+(let [k (kind n) outer now-safe
+
```

## safe: a copy

```diff
-(when (Pointer.get node-safe n) (Pointer.set! node-safe c true))
+()
```

## safe: the result of a macro

```diff
-(Pointer.set! node-safe n (Pointer.get node-safe v))
+()
```

## safe: its say in a text

```diff
-(when (any-safe x) (Pointer.set! node-safe s true))
+()
```

## safe: its say in a name

```diff
-(when safe (Pointer.set! node-safe s true))
+()
```

## safe: its macros in trusted code

```diff
-(when (and (Pointer.get node-safe (Pointer.get ns-macro q)) (has-trusted n))
+(when false
```

## safe: its macros in safe code

```diff
-(when (and (Pointer.get node-safe (Pointer.get ns-macro q)) (has-trusted n))
+(when (Pointer.get node-safe (Pointer.get ns-macro q))
```

## safe: a macro with true

```diff
-(set! found (not (or (Pointer.get node-safe n) (is-literal n))))
+(set! found (not (Pointer.get node-safe n)))
```

## safe: a name of trusted code after @

```diff
-(or (= k k-ref) (= k k-copy)) (set! found (has-trusted (value n)))
+(or (= k k-ref) (= k k-copy)) ()
```

## safe: a name of trusted code in a list

```diff
-(do (set! found (has-trusted child)) (set! child (next child)))
+(set! child (next child))
```

## safe: include in it

```diff
-(when now-safe (not-safe (line-of form) (value (value form))))
+()
```

## safe: what it includes

```diff
-                (set! now-safe (minds-safety))
-
+                (set! now-safe (not (Pointer.get node-safe f)))
+
```

## safe: both ways

```diff
-(when (and (and now-safe
+(when (and (and false
```

## safe: both ways, by safe code

```diff
-(and now-safe (not (Pointer.get node-safe form)))
+now-safe
```

## safe: both ways, safe twice

```diff
-(not (Pointer.get file-safe (find-file off len))))
+true)
```

## safe: no macro takes include-safe

```diff
-(or (sym-is s "do") (sym-is s "include-safe"))
+(sym-is s "do")
```

## safe: division

```diff
-(emit-divisible n t x y)
+()
```

## safe: division by zero

```diff
-(let [bad (emit-binary t-bool "arith.cmpi " "eq," y (emit-const t 0))]
+(let [bad (emit-binary t-bool "arith.cmpi " "eq," y (emit-const t 1))]
```

## safe: division of the least by -1

```diff
-(when (and (Pointer.get node-safe (value n)) (signed-int t))
+(when false
```

## safe: division without a sign

```diff
-(when (and (Pointer.get node-safe (value n)) (signed-int t))
+(when (Pointer.get node-safe (value n))
```

## safe: mod

```diff
-(and (not (floating t)) (or (sym-is h "/") (sym-is h "mod")))
+(and (not (floating t)) (sym-is h "/"))
```

## division: trusted code does not look for -1

```diff
-(when (and (Pointer.get node-safe (value n)) (signed-int t))
+(when (signed-int t)
```

## division: trusted code looks for 0

```diff
-(or (/= (kind (next a)) k-int) (= (value (next a)) 0))
+false
```

## division: also for a literal 0

```diff
-(or (/= (kind (next a)) k-int) (= (value (next a)) 0))
+(/= (kind (next a)) k-int)
```

## division: safe code looks at a literal too

```diff
-(or (Pointer.get node-safe (value n))
-                       (or (/= (kind (next a)) k-int) (= (value (next a)) 0)))
+(or (/= (kind (next a)) k-int) (= (value (next a)) 0))
```

## safe: trusted code goes first

```diff
-(node-is (value form) "include"))
+(or (node-is (value form) "include") (node-is (value form) "include-safe")))
```

```diff
-(do (when now-safe (not-safe (line-of form) (value (value form)))) (include form))
+(let [outer now-safe]
+  (do (when (node-is (value form) "include-safe") (set! now-safe true)) (include form) (set! now-safe outer)))
```

## safe: Pointer.get-volatile

```diff
-(or (sym-is s "Pointer.get-volatile") (sym-is s "Pointer.set-volatile!"))
+(sym-is s "Pointer.set-volatile!")
```

## safe: Pointer.set-volatile!

```diff
-(or (sym-is s "Pointer.get-volatile") (sym-is s "Pointer.set-volatile!"))
+(sym-is s "Pointer.get-volatile")
```

## safe: asm

```diff
-(or (sym-is s "asm") (sym-is s "Pointer.call"))
+(sym-is s "Pointer.call")
```

## safe: Pointer.call

```diff
-(or (sym-is s "asm") (sym-is s "Pointer.call"))
+(sym-is s "asm")
```

## safe: atomics

```diff
-(or (/= (atomic-of s) 0) (/= (stage-of s) 0))))
+(/= (stage-of s) 0)))
```

## An atomic of any number, also what is not written in one piece

```diff
-(and (numeric t) (and (not (floating t)) (>= (Pointer.get num-bits t) 32)))
+(numeric t)
```

## safe: Pointer.of

```diff
-(or (sym-is s "Pointer.of") (sym-is s "Pointer.to"))
+(sym-is s "Pointer.to")
```

## safe: export

```diff
-(or (or (sym-is s "export") (sym-is s "on-gpu")) (or
+(or (sym-is s "on-gpu") (or
```

## safe: define show

```diff
-                                (when (or (sym-is q "show") (sym-is q "str")) (not-safe (line-of f) q))
```

## show: what is private in a sealed module stays in

```diff
-              (and (is-data t) (is-closed t))
+              false
```

## str: a variable has to be lent

```diff
-          (do (when (= (kind a) k-sym) (die-part n "str needs a reference, got " t a ty-ref))
+          (do
```

## str: a program can have its own

```diff
-(and (sym-is s "str") (= (Pointer.get sym-kind s) g-none))
+(sym-is s "str")
```

## str: but not String.of

```diff
-(and (= (form-of s) f-text) (sym-is s "str"))
+(= (form-of s) f-text)
```

## sh: a word that is a variable

```diff
-(and (= (kind name) k-sym) (>= (ns-bound-at name) 0))
+false
```

## show: only if the module is sealed

```diff
-(let [s (ty-arg t) i 0 found false]
-      (do (when (> (Pointer.get ns-private s) 0)
+(let [s (ty-arg t) i 0 found (> (Pointer.get ns-private s) 0)]
+      (do (when (> (Pointer.get ns-private s) 0)
```

## show: only what is private there

```diff
-      (do (when (> (Pointer.get ns-private s) 0)
-            (while (and (not found)
+      (do (when true
+            (while (and (not found)
```

## outside: may print

```diff
-(or (sym-is s "print") (sym-is s "eprint"))
+(sym-is s "eprint")
```

## outside: may eprint

```diff
-(or (sym-is s "print") (sym-is s "eprint"))
+(sym-is s "print")
```

## outside: may print-int

```diff
-(or (sym-is s "print-int") (sym-is s "print-uint"))
+(sym-is s "print-uint")
```

## outside: may print-uint

```diff
-(or (sym-is s "print-int") (sym-is s "print-uint"))
+(sym-is s "print-int")
```

## outside: may print-float

```diff
-(or (sym-is s "print-float") (sym-is s "panic"))
+(sym-is s "panic")
```

## outside: may String.print

```diff
-(or (sym-is s "String.print") (sym-is s "String.eprint"))
+(sym-is s "String.eprint")
```

## outside: may String.eprint

```diff
-(or (sym-is s "String.print") (sym-is s "String.eprint"))
+(sym-is s "String.print")
```

## outside: may panic

```diff
-(or (sym-is s "print-float") (sym-is s "panic"))
+(sym-is s "print-float")
```

## outside: call cmd-reset

```diff
-(or (sym-is s "pipe-fd") (sym-is s "cmd-reset"))
+(sym-is s "pipe-fd")
```

## outside: C functions

```diff
-(when (and (node-is (value f) "register") (not (or (sym-is q "alloc") (sym-is q "dealloc"))))
+(when false
```

## outside: memory is in the program

```diff
-(and (node-is (value f) "register") (not (or (sym-is q "alloc") (sym-is q "dealloc"))))
+(node-is (value f) "register")
```

## outside: instructions and devices

```diff
-(or (Pointer.get ns-outside r) (unsafe-machine r)) true
+(Pointer.get ns-outside r) true
```

## outside: instructions and devices, seen

```diff
-(do (note-used head) (ns-walk-all a))
+(ns-walk-all a)
```

## outside: Pointer.call, seen

```diff
-(= form f-pointer-call) (note-used head)
+(= form f-pointer-call) ()
```

## outside: names

```diff
-                          (Pointer.set! node-val n r)
-                          (note-used n)))))
+                          (Pointer.set! node-val n r)))))
```

## outside: what is offered

```diff
-(or (Pointer.get ns-offered r) (speaks r)) false
+(speaks r) false
```

## outside: a drop function

```diff
-(or (Pointer.get ns-outside t) (is-maker r t))
+(is-maker r t)
```

## outside: the type of a drop function

```diff
-(if (node-is (next (value f)) "drop") (value (next (next (value f)))) -1)
+-1
```

## outside: what only a sealed module can make

```diff
-(or (Pointer.get ns-outside t) (is-maker r t))
+(Pointer.get ns-outside t)
```

## outside: what anybody can make

```diff
-(and (> (Pointer.get ns-private t) 0)
-              (/= (sealed-from
+(and true
+              (/= (sealed-from
```

## outside: what is only private

```diff
-(/= (sealed-from (Pointer.get sym-off t) (Pointer.get sym-len t) false 0) 0))
-         (or
+true)
+         (or
```

## outside: to look is not to make

```diff
-(or (/= (kind (next (next (value (Pointer.get ns-typeform t))))) k-arr)
-                 (sym-is (ns-word r) "init"))
+true
```

## outside: the variants of a sum

```diff
-(or (/= (kind (next (next (value (Pointer.get ns-typeform t))))) k-arr)
-                 (sym-is (ns-word r) "init"))
+(sym-is (ns-word r) "init")
```

## outside: however far down

```diff
-(do (Pointer.set! ns-outside q true) (set! more true))
+(Pointer.set! ns-outside q true)
```

## outside: safe code answers for itself

```diff
-(cond (Pointer.get ctx-safe (Pointer.get node-ctx f)) -1
-          (node-is
+(cond (node-is
```

## outside: trusted code is free

```diff
-(when (and (Pointer.get ctx-safe (Pointer.get node-ctx (Pointer.get used-in i)))
-                             (reaches-outside (value n)))
+(when (reaches-outside (value n))
```

## outside: safe code offers nothing

```diff
-    (let [name (next (value f))]
-      (do (when (= name 0) (die (line-of f) "bad top-level form"))
-          (when (Pointer.get ctx-safe c) (not-safe (line-of f) (value (value f))))
-          (while (/= name 0)
-            (do (expect-name name (line-of f))
-                (let [q
+    (let [name (next (value f))]
+      (do (when (= name 0) (die (line-of f) "bad top-level form"))
+          (while (/= name 0)
+            (do (expect-name name (line-of f))
+                (let [q
```

## outside: an offer of nothing

```diff
-(do (Pointer.set! ns-offered q true) (ns-name-exists f q c))
+(Pointer.set! ns-offered q true)
```

## outside: offer is a word of the top level

```diff
-(or (sym-is s "static") (sym-is s "offer"))
+(sym-is s "static")
```

## replace!: only a part

```diff
-(or (< e 0) (= (kind a) k-ref))
+(< e 0)
```

## replace!: only through getters

```diff
-(and (< (lookup (value (value n))) 0) (is-getter (value (value n))))
+(< (lookup (value (value n))) 0)
```

## replace!: a local with the name of a getter

```diff
-(and (< (lookup (value (value n))) 0) (is-getter (value (value n))))
+(is-getter (value (value n)))
```

## replace!: a getter of a type

```diff
-(and (and (/= t 0) (= (Pointer.get sym-kind s) g-none))
-               (>= (find-field t (+ (Pointer.get sym-off s) skip) (- (Pointer.get sym-len s) skip)) 0))
+(/= t 0)
```

## replace!: a local that can change

```diff
-        (when (not (Pointer.get env-mut e)) (die-fixed n (Pointer.get env-sym e) e))
```

## replace!: the place is in use

```diff
-(push-arg (gen a) a) t (ty-arg
+(gen a) t (ty-arg
```

## replace!: borrow check

```diff
-            (when (or (managed t) (or (overlaps t) (borrows t))) (check-unborrowed e n))
```

## replace!: borrower is borrowed

```diff
-(when (or (managed t) (or (overlaps t) (borrows t))) (check-unborrowed
+(when (managed t) (check-unborrowed
```

## replace!: older only

```diff
-            (check-older e v n)
-            (widen-local e v)
-            (source-at e (next a)
+            (widen-local e v)
+            (source-at e (next a)
```

## replace!: borrows

```diff
-            (check-older e v n)
-            (widen-local e v)
+            (check-older e v n)
```

## replace!: what was there borrows

```diff
-(do (absorb-inner old r)
-                  (emit-store v r)
+(do (emit-store v r)
```

## opaque: only the name

```diff
-(and (= want as-type) (Pointer.get ns-opaque r))
+(Pointer.get ns-opaque r)
```

## opaque: only what says so

```diff
-(and (= want as-type) (Pointer.get ns-opaque r))
+(= want as-type)
```

## opaque: not from outside a sealed module

```diff
-(if (node-is (value f) "opaque") c 0)
+0
```

## opaque: private from outside takes nothing

```diff
-(if (node-is (value f) "opaque") c 0)
+c
```

## opaque: only a type

```diff
-(when (and (Pointer.get ns-opaque q) (= (Pointer.get ns-typeform q) 0))
+(when false
```

## static: alignment

```diff
-(or (<= len 0) (not (is-alignment align)))
+(<= len 0)
```

## static: an alignment of 0

```diff
-(when (and (/= (next n) 0) (<= (value (next n)) 0)) (die
+(when false (die
```

## asm: one text at the top level

```diff
-(do (arity f 1)
-              (when (/= (kind name) k-str)
+(do (when (/= (kind name) k-str)
```

## hole: a name with a ? in front is one

```diff
-(defn is-hole [s] (= (Pointer.get src (Pointer.get sym-off s)) \?))
+(defn is-hole [s] false)
```

## hole: only a name with a ? in front

```diff
-(defn is-hole [s] (= (Pointer.get src (Pointer.get sym-off s)) \?))
+(defn is-hole [s] true)
```

## hole: a program with one is rejected

```diff
-    (check-holes)
```

## hole: what fits has the right type

```diff
-(or (> n max-fill) (not (could-fit (tm-arg t) want)))
+(> n max-fill)
```

## near: no private names

```diff
-(< (ns-hidden r c as-value) 0)
+true
```

## near: nothing that safe code cannot use

```diff
-(or (not safe) (is-for-safe r))
+true
```

## fix: a & or @ only if the rest fits

```diff
-(when (could-fit (tm-arg got) want) (fix-own a want))
+(fix-own a want)
```

## moved at: the branch that moved it

```diff
-                  (Pointer.set! env-moved-at i (Pointer.get snap-at (+ snap-top i))))
+                  ())
```

## borrowed by: the value that did it

```diff
-(do (while (and (/= at 0) (and (/= (Pointer.get source-lo (- at 1)) e) (/= (Pointer.get source-hi (- at 1)) e)))
+(do (while false
```

## borrowed by: a set! counts

```diff
-                    (source-at e (next name) (Pointer.get val-lo v) (Pointer.get val-hi v))
```

## borrowed by: a replace! counts

```diff
-            (source-at e (next a) (Pointer.get val-lo v) (Pointer.get val-hi v))
```

## borrowed by: the argument that borrows

```diff
-(while (and (< i 0) (and (>= j 0)
+(while (and false (and (>= j 0)
```

## fix: a let ends only after its last use

```diff
-              (while (and (/= step 0) (not (uses-bound step step form (name-of at)))) (set! step (next step)))
-              (= step 0)
+              true
```

## outlives: a capture is no parameter

```diff
-(cond (< e capture-count) ", which the fn captured" param
+(cond param
```

## fix: bind further out, only within the function

```diff
-(and (not (leaves-function n)) (not (uses-bound at at n 0)))
+(not (uses-bound at at n 0))
```

## fix: bind further out, only what can

```diff
-(and (not (leaves-function n)) (not (uses-bound at at n 0)))
+(not (leaves-function n))
```

## fix: bind before, not itself

```diff
-(if (= from e)
+(if false
```

## fix: bind before, only what can

```diff
-(or (between at form) (uses-bound at at form (name-of old))) false
+(between at form) false
```

## fix: a function cannot be copied for sure

```diff
-(and (= (find-owned t a-drop) 0) (= (find-owned t a-function) 0))
+(= (find-owned t a-drop) 0)
```

## fix: lend only what stays

```diff
-    (when (and (/= a 0) (may-lend a a))
+    (when (/= a 0)
```

## fix: give away only what is not used

```diff
-(and (= taken 0) (and (= looked 0) (= bound 1)))
+true
```

## fix: a literal has to fit

```diff
-    (when (literal-fits (value a) t)
+    (when true
```

## fix: nest only what can be nested

```diff
-(cond (and (or (or (sym-is s "+") (sym-is s "*")) (or (sym-is s "and") (sym-is s "or"))) (and (> got 2) (< got 9)))
+(cond (and (/= (str-len (builtin-type s)) 0) (and (> got 2) (< got 9)))
```

## fix: compare twice only without effects

```diff
-(and (= got 3) (or (or (= k k-sym) (= k k-int)) (or (= k k-number) (= k k-byte))))
+(= got 3)
```

## members: only what may be named

```diff
-(do (when (may-name (member-sym d s) near-from near-safe)
+(do (when true
```

## near: a template has no locals of the caller

```diff
-(= (Pointer.get node-mark at) 0)
+true
```

## near: set! only offers what it can change

```diff
-          (cond (= place to-set)
-                (let [r 0
+          (cond false
+                (let [r 0
```

## near: set! offers no parameter

```diff
-(or (not set) (may-change n r t))
+true
```

## near: safe code cannot change what is trusted

```diff
-(not (and near-safe (Pointer.get ns-of-trusted r)))
+true
```

## hole: a template has no locals of the caller

```diff
-(and (= (Pointer.get node-mark n) 0) (and (>= i ienv-base) (< hole-count max-hole-locals)))
+(and (>= i ienv-base) (< hole-count max-hole-locals))
```

## hole: a copy only of what can be copied

```diff
-(if (and (can-copy (tm-arg t)) (or (not (may-borrow (tm-arg t))) (may-hold s false))) 3 0)
+3
```

## hole: a value goes once

```diff
-(or (may-give hole-node s t) (and (is-operand) (= t (tm-find hole-type)))) 1
+true 1
```

## hole: a reference has to stay

```diff
-(if (and (may-look hole-node s t) (may-hold s true)) 2 0)
+2
```

## hole: no type that cannot be made

```diff
-            (if (can-exist t) left -1)
+            left
```

## fix: no copy inside a set! of the same local

```diff
-(and (can-copy (Pointer.get env-type e)) (not (in-change-of n s)))
+(can-copy (Pointer.get env-type e))
```

## fix: a let only ends if nothing else borrows

```diff
-ends (and (= (loans e) 1) (may-end (Pointer.get env-bound-at i) (if (= taker 0) n taker)))
+ends (may-end (Pointer.get env-bound-at i) (if (= taker 0) n taker))
```

## fix: the let of a macro cannot end

```diff
-(if (or (or (= body 0) (not (by-hand form))) (or (/= (next body) 0)
+(if (or (= body 0) (or (/= (next body) 0)
```

## more errors: a broken function has no type

```diff
-(when (is-broken f) (lose-type f))
+()
```

## more errors: a sig is still good

```diff
-(when (not (and (Pointer.get fn-sigged i) (= (chain-len (value params)) (tm-params (Pointer.get fn-scheme i)))))
+(when true
```

## more errors: only a sig that fits

```diff
-(when (not (and (Pointer.get fn-sigged i) (= (chain-len (value params)) (tm-params (Pointer.get fn-scheme i)))))
+(when (not (Pointer.get fn-sigged i))
```

## more errors: what uses it is unsure

```diff
-(Pointer.get fn-lost i) (do (set! unsure true) (new-var))
+(Pointer.get fn-lost i) (new-var)
```

## more errors: so is what uses that

```diff
-(do (when (Pointer.get fn-unsure i) (set! unsure true))
-        (if (Pointer.get fn-generic i)
+(do ()
+        (if (Pointer.get fn-generic i)
```

## more errors: and what calls each other

```diff
-(do (when (> broken-count 0) (set! unsure true))
+(do ()
```

## more errors: unsure is not generated

```diff
-(when (not (or (has-hole) unsure)) (define f))
+(when (not (has-hole)) (define f))
```

## more errors: unsure is not exported

```diff
-(if (Pointer.get fn-unsure f) (skip (Pointer.get fn-node f)) (check-export i))
+(check-export i)
```

## more errors: main can be unsure

```diff
-(is-main s) (not (or (has-hole) (Pointer.get fn-unsure i)))
+(is-main s) (not (has-hole))
```

## more errors: no helpers after an error

```diff
-(emit-strings) (sys-exit (if
+(emit-strings) (when false (if
```

## more errors: two of one name end it

```diff
-(set! at-form 0) ; two of one name: which of them the callers mean is not known, so that ends it
+()
```

## blame: one error for each function

```diff
-(and (< i e) (and (not (Pointer.get hidden i)) (share-blame e i)))
+false
```

## blame: a function with an error itself

```diff
-(and (/= i e) (and (follows e i)
+(and false (and (follows e i)
```

## blame: something is left

```diff
-(or (< i e) (not (follows i e)))
+true
```

## blame: not what has a sig

```diff
-(or (= i 0) (Pointer.get fn-sigged i)) ()
+(= i 0) ()
```

## blame: what a parameter is given to

```diff
-(while (/= p 0) (do (when (= (kind p) k-sym) (blame-uses (value p) f)) (set! p (next p))))
+()
```

## blame: what gives the result

```diff
-(when (/= last params) (blame last))
+()
```

## blame: a local has the type of its value

```diff
-(cond (= (Pointer.get sym-kind s) g-none) (blame-local s)
+(cond (= (Pointer.get sym-kind s) g-none) ()
```

## blame: a macro

```diff
-(do (when (>= mx-name 0) (add (Pointer.get ns-macro mx-name)))
-          (when (> mark 1) (add (Pointer.get mx-form mark))))
+()
```

## blame: a wrong number of arguments

```diff
-(= at-part only-head) (blame-count head)
+(= at-part only-head) ()
```

## blame: a wrong number is no type

```diff
-(= at-part only-head) (blame-count head)
+(= at-part only-head) (blame head)
```

## blame: what a value was moved to

```diff
-(do (blame-name at-name) (when (/= at-form 0) (blame-uses at-name at-form)))
+(blame-name at-name)
```

## blame: what is exported

```diff
-(do (set! at-name s)
-          (when (Pointer.get fn-generic
+(do (when (Pointer.get fn-generic
```

## blame: the first error is always said

```diff
-    (let [e 1]
-      (while (< e found-count)
+    (let [e 0]
+      (while (< e found-count)
```

## blame: the first can follow from a later one

```diff
-(and (= i 0) (follows 0 e))
+false
```

## blame: parameters are of the function itself

```diff
-(do (set! at-form f) ; from here on an error is that of f, and not of the function that asks for its type
-          (check-params f i params)
+(do (check-params f i params)
+          (set! at-form f)
```

## blame: the form of inference

```diff
-(= what m-form) (do (note-form n) (set! at-part only-form))
+(= what m-form) (note-form n)
```

## blame: the form of a call

```diff
-(emit msg) (note-form n) (set! at-part only-form) (error-end)
+(emit msg) (note-form n) (error-end)
```

## blame: the form of a match

```diff
-(note-missing-case n t i)
-                    (set! at-part only-form)
+(note-missing-case n t i)
```

## blame: what cannot be set

```diff
-(do (set! at-name -1) (set! at-part only-form))
+()
```

## blame: Unit of a let

```diff
-(ifail-use n "cannot bind Unit")
+(ifail n "cannot bind Unit")
```

## blame: Unit that is borrowed

```diff
-(ifail-use n "cannot borrow Unit")
+(ifail n "cannot borrow Unit")
```

## blame: a reference that is borrowed

```diff
-(when (= (tm-kind-of t) ty-ref) (ifail-use n
+(when (= (tm-kind-of t) ty-ref) (ifail n
```

## blame: an operator that is not for these

```diff
-(ifail-use n problem)
+(ifail n problem)
```

## blame: bit-not of a float

```diff
-(when (floating (if (is-vector t) (lane-of t) t)) (ifail-use
+(when (floating (if (is-vector t) (lane-of t) t)) (ifail
```

## blame: a type too large

```diff
-(do (set! at-line inf-line) (die inf-line "type too large"))
+(die inf-line "type too large")
```

## blame: a copy

```diff
-(set! at-line line)
-
+()
+
```

## blame: the form of a copied closure

```diff
-(set! at-form  (Pointer.get copy-form t))
+()
```

## blame: the line of a copied closure

```diff
-(set! at-line  (Pointer.get copy-line t))
+()
```

## blame: the type of a drop function

```diff
-(set! at-name s)
-                (error-end)
+(error-end)
```

## blame: the type of main

```diff
-(do (set! at-name s)
-            (die-type
+(do (die-type
```

## blame: main is generic

```diff
-(do (set! at-name s) (die (line-of f) "cannot infer type, use the"))
+(die (line-of f) "cannot infer type, use the")
```

## blame: a function of the library is not at fault

```diff
-(and (/= k 0) (not (in-program form)))
+false
```

## blame: up to the first function of the program

```diff
-(and (/= k 0) (not (in-program form)))
+(/= k 0)
```

## blame: the line that asked for the library

```diff
-(set! asked-line (Pointer.get inst-line k))
+()
```

## more errors: one is said once

```diff
-(let [i 0 hide-it (is-said e)]
+(let [i 0 hide-it false]
```

## blame: whose type cannot be

```diff
-(do (set! at-form (Pointer.get fn-node m)) (set! inf-line line) (term-type t))
+(do (set! inf-line line) (term-type t))
```

## more errors: that is hidden is told

```diff
-(when hide-it (set! more true))
+()
```

## more errors: one that ends it

```diff
-(when (= how Broken.ends) (set! more true))
+()
```

## more errors: one that ends it before the functions

```diff
-looking ends
-                        ends-apart
+ends
```

## more errors: while functions are looked at

```diff
-          (check-native)
-          (set! looking true)
+          (check-native)
```

## more errors: one that was left out is told

```diff
-(if (or skipped (or (missed-instances) (lacks-alloc)))
+(if (or (missed-instances) (lacks-alloc))
```

## more errors: not one that has an error

```diff
-(when (not (is-broken f)) (set! skipped true))
+(set! skipped true)
```

## more errors: a function that waits

```diff
-(when unsure (skip f))
+()
```

## more errors: an instance that waits

```diff
-(if unsure (skip f) (define f))
+(when (not unsure) (define f))
```

## more errors: main waits

```diff
-                    (skip (Pointer.get fn-node i))
-
+                    ()
+
```

## more errors: an export waits

```diff
-(skip (Pointer.get fn-node f)) (check-export i)
+() (check-export i)
```

## more errors: a drop function waits

```diff
-(skip (Pointer.get fn-node f)) (check-drop
+() (check-drop
```

## more errors: an instance that nobody asked for

```diff
-(or skipped (or (missed-instances) (lacks-alloc)))
+(or skipped (lacks-alloc))
```

## more errors: only what the function names

```diff
-(when (is-mentioned s) (set! named true))
+(set! named true)
```

## more errors: or a macro

```diff
-(or named (and generic macro))
+named
```

## more errors: a macro that has no generic function

```diff
-(or named (and generic macro))
+(or named macro)
```

## more errors: a macro that the function names

```diff
-(and (in-program (Pointer.get ns-macro s)) (is-mentioned s))
+(in-program (Pointer.get ns-macro s))
```

## more errors: a name without its module

```diff
-(same-end s (Pointer.get mentions m))
+(= s (Pointer.get mentions m))
```

## more errors: only a whole name

```diff
-(set! same (= (if more-a 1 0) (if more-b 1 0)))
+()
```

## more errors: no allocator

```diff
-(or (missed-instances) (lacks-alloc))
+(missed-instances)
```

## more errors: an allocator that is there

```diff
-(or (/= first-array-line 0) (/= first-capture-line 0))
-         (or (< (find-hook "alloc" t-int bytes) 0) (< (find-hook "dealloc" bytes t-unit) 0))
+(or (/= first-array-line 0) (/= first-capture-line 0))
+         true
```

## more errors: a closure without an allocator

```diff
-(or (/= first-array-line 0) (/= first-capture-line 0))
-         (or (< (find-hook "alloc" t-int bytes) 0) (< (find-hook "dealloc" bytes t-unit) 0))
+(/= first-array-line 0)
+         (or (< (find-hook "alloc" t-int bytes) 0) (< (find-hook "dealloc" bytes t-unit) 0))
```

## more errors: an array without an allocator

```diff
-(or (/= first-array-line 0) (/= first-capture-line 0))
-         (or (< (find-hook "alloc" t-int bytes) 0) (< (find-hook "dealloc" bytes t-unit) 0))
+(/= first-capture-line 0)
+         (or (< (find-hook "alloc" t-int bytes) 0) (< (find-hook "dealloc" bytes t-unit) 0))
```

## brackets: a text of more than one line

```diff
-(when (pass at) ())
+()
```

## brackets: a character

```diff
-(= c \\)
-                        (let [alpha
+false
+                        (let [alpha
```

## brackets: the first line

```diff
-(skip-first)
-          (set! at
+(set! at
```

## brackets: a reference is one part

```diff
-(when (not (is-prefix c))
+(when true
```

## brackets: what a built-in form takes

```diff
-(when (/= (lacks depth) 0) (set! cost (+ cost 1)))
+()
```

## brackets: the pairs of a cond

```diff
-(and (is-choice s) (= (mod got 2) 0)) -1
+false -1
```

## brackets: a form without parts

```diff
-(= got 0) 1
+false 1
```

## brackets: a result further to the right

```diff
-(is-result left want)
+false
```

## brackets: a match-ref

```diff
-(defn is-choice [s] (or (sym-is s "cond") (or (sym-is s "match") (sym-is s "match-ref"))))
+(defn is-choice [s] (or (sym-is s "cond") (sym-is s "match")))
```

## brackets: the default of a cond is no test

```diff
-(if (sym-is s "cond") 1 0)
+(mod got 2)
```

## brackets: a result can be the line that is wrong

```diff
-(when (not must) (set! seen (+ seen 1)))
+(when (not (or must result)) (set! seen (+ seen 1)))
```

## brackets: all lines but a result

```diff
-(and (= which every) (not result))
+(= which every)
```

## brackets: one line instead of all

```diff
-(set! i (+ i 1))))
-                (read-unit best)
+(set! i odd)))
+                (read-unit best)
```

## brackets: all lines that disagree

```diff
-(when (<= (price) least) (do (set! least (price)) (set! best every)))
+()
```

## brackets: only the end

```diff
-least (price) best none
+least none best none
```

## brackets: the same bracket again

```diff
-(do (close-to left) (loosen want col))
+(close-to left)
```

## brackets: no indentation at all

```diff
-(or (> (lacks i) 0) (= (Pointer.get open-col i) -1))
+(= (Pointer.get open-col i) -1)
```

## brackets: more lines than the indentation can explain

```diff
-(or (> odd most-odd) (> fix-count most-fixes))
+(> odd most-odd)
```

## brackets: a module at the left margin

```diff
-(Pointer.set! open-col module -1)
+()
```

## brackets: the end of a module at the left margin

```diff
-(or (> (lacks i) 0) (= (Pointer.get open-col i) -1))
+(> (lacks i) 0)
```

## brackets: where a module at the left margin ends

```diff
-(= (Pointer.get open-col left) -1)
+false
```

## brackets: a bracket that closes a module

```diff
-(set! one-line     (or module (closes (Pointer.get src at))))
+(set! one-line module)
```

## brackets: one behind a form that is closed

```diff
-(or (not shuts) (= (after-run) unit-depth))
+(not shuts)
```

## brackets: one at the start of a line

```diff
-(if (and shuts (< i depth)) (+ i 1) i)
+i
```

## brackets: in the middle of a line

```diff
-(if (< left unit-depth) (set! failed true) (close-to left))
+(close-to left)
```

## brackets: the other kind

```diff
-(= (Pointer.get src i) (closer-of (- left 1)))
+true
```

## brackets: what is behind them

```diff
-(emit-source to (- end to))
+()
```

## a failed test: another name is no equality

```diff
-(or (node-is head "=") (node-is head "String.="))
+(or (node-is head "not=") (or (node-is head "=") (node-is head "String.=")))
```

## a failed test: nor is the = of a module

```diff
-(or (node-is head "=") (node-is head "String.="))
+(or (node-is head "Mine.=") (or (node-is head "=") (node-is head "String.=")))
```

## a failed test: a test and not its line

```diff
-(let [test (emit-const t-int (value (next (value tester)))) yes
+(let [test (emit-const t-int (line-of tester)) yes
```

## a failed test: only the test that runs

```diff
-(if (and .child (= test .running)) (do (set! .used 0) true) false)
+(if .child (do (set! .used 0) true) false)
```

## a failed test: nothing is made for another

```diff
-(emit ") : (i64) -> i1\n") (emit-if yes)
+(emit ") : (i64) -> i1\n") (do yes (emit-if (emit-const t-bool 1)))
```

## a failed test: only if it failed

```diff
-(when (and .child (and (not ok) (> .used 0)))
+(when (and .child (> .used 0))
```

## a failed test: a value has an end

```diff
-(when (> (- .used .start) 300)
+(when false
```

## a failed test: and no sooner

```diff
-(when (> (- .used .start) 300)
+(when (>= (- .used .start) 300)
```

## a failed test: each value has its own

```diff
-(set! .digits false) (set! .full false))
+(set! .digits false))
```

## a failed test: nothing more is shown after that

```diff
-(not (and .full (.is-here to)))
+true
```

## a failed test: what is left out is left out

```diff
-(when (not .full)
+(when true
```

## a failed test: a show of the program has no end

```diff
-(not (and .full (.is-here to)))
+(not .full)
```

## a failed test: not in the middle of a character

```diff
-(and (and (>= c 128) (< c 192)) (< size 4))
+false
```

## a failed test: a character has an end

```diff
-(and (and (>= c 128) (< c 192)) (< size 4))
+(and (>= c 128) (< size 300))
```

## a failed test: not in the middle of an escape

```diff
-(when (not (or .escape (or (and (and
+(when (not (or false (or (and (and
```

## a failed test: two backslashes are one escape

```diff
-(set! .escape (and (= c 92) (not .escape)))
+(set! .escape (= c 92))
```

## a failed test: not in the middle of a number

```diff
-(and (and digit .digits) (< size 30))
+false
```

## a failed test: escape

```diff
-(cond (= c 27) (do (.put 92) (.put 101))
+(cond (= c 270) (do (.put 92) (.put 101))
```

## a failed test: other bytes that a terminal obeys

```diff
-(or (or (< c 32) (= c 127)) (and (>= c 128) (= .needs 0))) (.coded c)
+(or (< c 32) (and (>= c 128) (= .needs 0))) (.coded c)
```

## a failed test: a byte that is no character

```diff
-(or (or (< c 32) (= c 127)) (and (>= c 128) (= .needs 0))) (.coded c)
+(or (< c 32) (= c 127)) (.coded c)
```

## a failed test: a character without its last bytes

```diff
-(when (> .needs 0)
+(when false
```

## a failed test: a program without arrays

```diff
-(when (or (/= asked for-tests) (/= first-array-line 0))
+(when true
```

## place: a reference to what is captured

```diff
-(= how as-reference) (when (may-lend x x)
+false (when (may-lend x x)
```

## place: only one that stays, for a fn

```diff
-(= how as-reference) (when (may-lend x x)
+(= how as-reference) (when true
```

## place: no copy where it is not known

```diff
-(or (= how unknown) (not (or copy (/= callee 0)))) ()
+(not (or copy (/= callee 0))) ()
```

## place: a reference to what is borrowed

```diff
-(= how as-reference) (when (and (may-lend n n) (not (in-change-of n s)))
+false (when (and (may-lend n n) (not (in-change-of n s)))
```

## place: only one that stays

```diff
-(when (and (may-lend n n) (not (in-change-of n s)))
+(when (not (in-change-of n s))
```

## place: no reference in a set! of the same local

```diff
-(when (and (may-lend n n) (not (in-change-of n s)))
+(when (may-lend n n)
```

## place: no copy of what is borrowed either

```diff
-(or (not copy) (= how unknown)) ()
+(not copy) ()
```

## place: the end of a let does not help the types

```diff
-(when (and (is-written by) (= how as-given))
+(when (is-written by)
```

## place: show has no type

```diff
-(and (= deferred-len 0) (/= how as-reference)) as-given
+(= deferred-len 0) as-given
```

## place: an error in the types can be the same one

```diff
-(and (= deferred-len 0) (/= how as-reference)) as-given
+(/= how as-reference) as-given
```

## place: every copy of the argument

```diff
-            (agrees x t how) how
-
+            true how
+
```

## place: a @ is there already

```diff
-as-copy
-            (or (< s 0) (= i 0)) unknown
+as-given
+            (or (< s 0) (= i 0)) unknown
```

## place: a local is no global

```diff
-            (/= (binder-of p s) 0) unknown
-
+
```

## place: the last part of a do

```diff
-(if (and last (> i 1)) (fits-at p t) unknown)
+unknown
```

## place: match takes a value

```diff
-(and (node-is head "match") (= i 1)) as-given
+false as-given
```

## place: match-ref takes a reference

```diff
-(and (node-is head "match-ref") (= i 1)) as-reference
+false as-reference
```

## place: any type says nothing

```diff
-(or (= want 0) (is-var want)) unknown
+(= want 0) unknown
```

## place: the test of an if

```diff
-(is-test head i) (if (could-fit t t-bool) as-given unknown)
+(is-test head i) unknown
```

## place: built-in functions

```diff
-        (builtin-term r)
-
+        0
+
```

## place: a local has no type of a function

```diff
-(and (or (> (last-dot s) 0) (= (Pointer.get sym-kind s) g-fn)) (= (binder-of n s) 0))
+(or (> (last-dot s) 0) (= (Pointer.get sym-kind s) g-fn))
```

## author: a form that a macro made

```diff
-(and (= (Pointer.get node-mark n) 0) (not (Pointer.get node-made n)))
+(= (Pointer.get node-mark n) 0)
```

## author: a name in a template

```diff
-(and (= (Pointer.get node-mark n) 0) (not (Pointer.get node-made n)))
+(not (Pointer.get node-made n))
```

## author: a list that a function of the compiler made

```diff
-          (Pointer.set! node-made c (Pointer.get node-made n))
-
+
```

## author: what the call became

```diff
-                (Pointer.set! node-made n (Pointer.get node-made v))
-
+
```

## author: all that is in it

```diff
-(do (while (and good (/= c 0)) (do (set! good (authored c)) (set! c (next c)))) good)
+true
```

## author: what a macro named

```diff
-(let [v (value-of a)] (if (= v 0) 0 (origin-of v)))
+0
```

## author: what can change is what was given

```diff
-(if (and (/= v 0) (wants-all (let-of v) a (value a) t)) (place-of v t) 0)
+0
```

## author: every use of the name

```diff
-(if (and (/= v 0) (wants-all (let-of v) a (value a) t)) (place-of v t) 0)
+(if (/= v 0) (place-of v t) 0)
```

## author: the use at hand is known

```diff
-      (cond (= n but) true
-
+      (cond false true
+
```

## author: every place of the argument

```diff
-(if (agrees a t as-given) a 0)
+a
```

## author: a twin comes from the same place

```diff
-(and made (and (not inside) (same-form n a)))
+(and made (same-form n a))
```

## author: something is said of twins

```diff
-(and made (and (not inside) (same-form n a))) (and (/= how unknown) (= (fits-at n t) how))
+(and made (and (not inside) (same-form n a))) false
```

## author: a test in two places

```diff
-(and (authored a) (agrees a 0 unknown))
+(authored a)
```

## author: the number of arguments

```diff
-(when (and (by-hand n) (and (>= s 0) (= t 0)))
+(when (and (>= s 0) (= t 0))
```

## author: println

```diff
-(and (by-hand n) (and (or (= got text) (= got (make-type ty-ref text))) (may-call n "String.print")))
+(and (or (= got text) (= got (make-type ty-ref text))) (may-call n "String.print"))
```

## author: a @

```diff
-(cond (not (and (by-hand n) (is-single a))) ()
+(cond (not (is-single a)) ()
```

## author: String.=

```diff
-(and (and (by-hand n) (is-text got inner)) (may-call n "String.="))
+(and (is-text got inner) (may-call n "String.="))
```

## author: a call

```diff
-(and (by-hand n) (and (is-single (value n)) (= (next (value n)) 0)))
+(and (is-single (value n)) (= (next (value n)) 0))
```

## author: a match

```diff
-(cond (not (by-hand n)) ()
-            (and (< (Pointer.get variant-fields i) 27)
+(cond false ()
+        (and (< (Pointer.get variant-fields i) 27)
```

## author: a pattern

```diff
-(and (and (= (kind p) k-sym) (authored p)) (> near-count 0))
+(and (= (kind p) k-sym) (> near-count 0))
```

## author: a hole

```diff
-(and (not (is-var (tm-find hole-type))) (is-single hole-node))
+(not (is-var (tm-find hole-type)))
```

## author: a fn

```diff
-(and (is-written s) (by-hand taker))
+(is-written s)
```

## author: the parameters of a function

```diff
-(and (and (is-written s) (by-hand n)) (and (node-is (value n) "defn")
+(and (is-written s) (and (node-is (value n) "defn")
```

## author: what a function gives

```diff
-(and (by-hand n) (leaves-function n))
+(leaves-function n)
```

## author: a value without a name

```diff
-(if (< s 0) (by-hand at) (and (is-written s) (by-hand (let-of at))))
+(if (< s 0) true (and (is-written s) (by-hand (let-of at))))
```

## author: a let further out

```diff
-(if (< s 0) (by-hand at) (and (is-written s) (by-hand (let-of at))))
+(if (< s 0) (by-hand at) (is-written s))
```

## author: the let to go before

```diff
-(or (= at 0) (not (by-hand form))) false
+(or (= at 0) (= form 0)) false
```

## author: the value to go before

```diff
-            (< s 0) (by-hand at)
+            (< s 0) true
```

## author: the let that goes before

```diff
-(and (by-hand (let-of at))
+(and (/= (let-of at) 0)
```

## place: the branch that is wrong

```diff
-(if (is-other-branch n i got) 0 (place-of last want))
+(place-of last want)
```

## place: the branch that is right

```diff
-(and branch (= (fits-at n got) as-given))
+branch
```

## place: the branches of a match

```diff
-(or (node-is head "match") (node-is head "match-ref")) (> i 2)
-                       false)]
+false)]
```

## tries: with numbers

```diff
-          (begin i as-number)
-          (define-tried)
+          ()
```

## tries: with closures

```diff
-          (set! trying as-closure)
-          (define-tried)
+          ()
```

## tries: not a function that asks more of a type

```diff
-          (begin i as-closure-loosely)
-          (define-tried)
+          (begin i as-closure-loosely)
```

## tries: that is no news

```diff
-(or (= trying as-closure-loosely) (not (is-own f)))
+(not (is-own f))
```

## tries: whoever owns what, the first time

```diff
-(and (= trying as-closure-loosely) at-lifetime)
+false
```

## tries: only with a sig

```diff
-(and (= (Pointer.get fn-node i) f) (Pointer.get fn-sigged i))
+(= (Pointer.get fn-node i) f)
```

## tries: nothing about what is in an included file

```diff
-(or (= trying as-closure-loosely) (not (is-own f)))
+(= trying as-closure-loosely)
```

## tries: each function once

```diff
-(if (Pointer.get is-said about)
+(if false
```

## tries: one with a sig by itself

```diff
-(and (/= f tried-form) (is-sigged f)) (note partly 0)
+false (note partly 0)
```

## tries: say what was not tried to the end

```diff
-(note partly 0)
+()
```

## tries: say that also if it was said before

```diff
-                    (set! is-partly true)
-                    (do (Pointer.set! is-said about true)
+                    ()
+                    (do (Pointer.set! is-said about true)
```

## tries: another type for each variable

```diff
-(set! t (number-after t))
+()
```

## tries: whole numbers

```diff
-(if (floating after) (number-after after) after)
+after
```

## tries: go on behind it

```diff
-(set! next-try (+ i 1))
+(set! next-try (+ i 2))
```

## tries: not more than ten

```diff
-(or (= from Tries.next-try) (= Tries.warning-count max-shown))
+(= from Tries.next-try)
```

## tries: a full table

```diff
-(and (/= code 0) (/= code Tries.stopped))
+false
```

## outlives: only an array of functions holds functions

```diff
-(and (= (ty-kind t) ty-array) (= (ty-kind (ty-arg t)) ty-fn))
+(= (ty-kind t) ty-array)
```

## outlives: only a call counts as borrowing

```diff
-(when (and called (and (= (ty-kind t) ty-array)
+(when (and true (and (= (ty-kind t) ty-array)
```

## fix: copy the elements of the same type

```diff
-(and (= t (Pointer.get env-type e)) (and
+(and true (and
```

## fix: copy the elements that can be copied

```diff
-(and (is-written (Pointer.get env-sym e)) (can-copy t))
+(is-written (Pointer.get env-sym e))
```

## fix: copy the elements of what has a name

```diff
-(and (is-written (Pointer.get env-sym e)) (can-copy t))
+(can-copy t)
```

## operators: only for a deftype

```diff
-(when (= d 0) (die-sym (line-of f) "only a deftype can have an operator" s))
+()
```

## operators: not for a type with parameters

```diff
-(when (> (params-of d) 0) (die-sym (line-of f) "a type with parameters cannot have an operator" s))
+()
```

## operators: at home

```diff
-(when (not (is-at-home f (Pointer.get ns-typeform s)))
-            (die-sym (line-of f) "operator outside
+(when false
+            (die-sym (line-of f) "operator outside
```

## operators: a sig without type variables

```diff
-(die-sym (line-of f) "an operator needs a function with a sig and no type variables" s)
+()
```

## operators: two values, one of the type

```diff
-(and (/= (param-of t 0) d) (/= (param-of t 1) d)))
+false)
```

## operators: one function for the same types

```diff
-(when (and (= (operator-of i) (operator-of j)) (same-params i j))
+(when false
```

## swizzle: fields of one type, that make the type

```diff
-(when (or (or (< (params-of t) 2) (/= k (params-of t))) (/= (ty-arg t) d))
+(when false
```

## operators: the types choose the function

```diff
-(when (and (= (operator-of i) s) (and (= (param i 0) a) (= (param i 1) b))) (set! found i))
+(when (= (operator-of i) s) (set! found i))
```

## operators: the only one that fits an operand that is not known

```diff
-(if (and (< found 0) (= fits 1)) one found)
+found
```

## operators: and only if there is one

```diff
-(if (and (< found 0) (= fits 1)) one found)
+(if (< found 0) one found)
```

## operators: a number beside it has none

```diff
-(and (< i operator-count) (is-data-kind (tm-kind-of t)))
+(< i operator-count)
```

## operators: one that reaches outside needs an offer

```diff
-(when (and Source.safe-code (reaches-outside s))
-                (die-sym (line-of f) "safe code can use this operator, so its function needs an offer" s))
+()
```

## operators: what comes out can borrow from what went in

```diff
-(absorb-result r s ret (Pointer.get arg-val i))
-                (set! i (+ i 1))))
-          (emit
+(set! i (+ i 1))))
+          (emit
```

## operators: lanes see the call

```diff
-(put \newline)
-          (note-call n s t base)
+(put \newline)
```

## shaders: no atomics of the processor

```diff
-(= what some-atomic) (do (forbid at "a shader has atomics of its own, such as Gpu.atomic-add!") (blame at))
+(= what some-atomic) ()
```

## fields: a copy through a reference borrows what the field does

```diff
-(let [v (emit-load (emit-member x t i (make-type ty-ref ft)) ft)] (do (absorb-inner v x) v))
+(emit-load (emit-member x t i (make-type ty-ref ft)) ft)
```

## fields: a copy of a value borrows what the value does

```diff
-(let [v (emit-extract x i ft)] (do (absorb-value v x) v))
+(emit-extract x i ft)
```

## fields: also what a reference in it points to

```diff
-(let [v (emit-extract x i ft)] (do (absorb-value v x) v))
+(let [v (emit-extract x i ft)] (do (borrow-from v x) v))
```

## fields: the type has to be known

```diff
-(do (when (not unsure) (ifail-use n "the type of this is not known here, add a sig")) (new-var))
+(new-var)
```

## fields: not of what is private

```diff
-(when (>= hidden 0) (die-sym (line-of n) "private" hidden))
+()
```

## fields: no copy of what owns memory

```diff
-(when (managed ft) (die-type-in n "a field that owns memory cannot be copied like this: " ft))
+()
```

## fields: not out of a value that owns memory

```diff
-(when (and (managed t) (not (is-behind (type-of x)))) (die-type-in n "this would use it up, lend it with &: " t))
+()
```

## swizzle: letters of one type

```diff
-(when (and (>= e 0) (/= e q)) (set! fine false))
+()
```

```diff
-(or (< p 0) (and (>= e 0) (/= e (Pointer.get field-type p))))
+(< p 0)
```

## shaders: values without an owner

```diff
-(do (forbid at "a shader has no values of type ") (emit-term of) (blame at))
+()
```

## shaders: no recursion

```diff
-(do (forbid line "a shader cannot call a function that calls itself: ") (emit-sym s) (blame line))
+()
```

## shaders: no C

```diff
-(do (forbid line "a shader cannot call C: ") (emit-sym s) (blame line))
+()
```

## shaders: what C can call is not C

```diff
-(= (Pointer.get sym-fn s) 0) (do (forbid line
+(/= (Pointer.get sym-link s) 0) (do (forbid line
```

## shaders: globals stay as they are

```diff
-(do (forbid at "a shader cannot change a global: ") (emit-sym of) (blame at))
+()
```

## shaders: nor do they read one that changes

```diff
-(and (= what a-read) (Pointer.get changed of))
+(and (= what a-read) false)
```

## shaders: they read one that does not

```diff
-(and (= what a-read) (Pointer.get changed of))
+(= what a-read)
```

## shaders: no text

```diff
-(do (forbid at "a shader has no text") (blame at))
+()
```

## shaders: no asm

```diff
-(do (forbid at "a shader cannot use asm") (blame at))
+()
```

## shaders: no pointers to code

```diff
-(do (forbid at "a shader has no pointers to code") (blame at))
+()
```

## shaders: a group is for a compute shader

```diff
-(when (not compute-shader)
-                                      (do (forbid at
+(when false (do (forbid at
```

## shaders: one kind is no other kind

```diff
-(and (= known 3) compute-shader)
+(= known 3)
```

## shaders: what it calls has memory of a group

```diff
-(when (= (Pointer.get state (function-at of)) 3u8) (set! own-room true))
+()
```

## shaders: stop at an instruction of its own

```diff
-(and (>= f 0) (is-native f)) ()
+false ()
```

## shaders: a group of three numbers

```diff
-(do (ifail n "a group of a compute shader needs three numbers, that are written out") (set! i 0) (set! size 0))
+()
```

## shaders: a group has members

```diff
-(or (< (value i) 1) (> (value i) 1024))
+false
```

## shaders: a group is not too large

```diff
-(when (> size 1024) (ifail n "a group of a compute shader has at most 1024 members"))
+()
```

## shaders: the name of a function

```diff
-(when (or (/= (kind a) k-sym) (/= (Pointer.get sym-kind (value a)) g-fn)) (die-in n "a shader needs the name of a function"))
+()
```

## shaders: a function with one type

```diff
-(when (or (not (Pointer.get fn-sigged (Pointer.get sym-fn (value a)))) (Pointer.get fn-generic (Pointer.get sym-fn (value a))))
-          (die-sym-in n "a shader needs a function with a sig and no type variables" (value a)))
+()
```

## shaders: pointers go in

```diff
-(do (set! fine (is-pointer-to t i)) (set! i (+ i 1)))
+(set! i (+ i 1))
```

## shaders: nothing comes out

```diff
-(= (ty-arg t) t-unit))]
-      (do (while (and fine (< i count))
+true)]
+      (do (while (and fine (< i count))
```

## shaders: arguments that fit

```diff
-(cond (= stage as-compute) 128 (= stage as-vertex) 80 48)
+100000
```

## shaders: arguments of a vertex shader that fit

```diff
-(cond (= stage as-compute) 128 (= stage as-vertex) 80 48)
+(if (= stage as-fragment) 48 128)
```

## shaders: numbers of 32 bits between stages

```diff
-(= (Pointer.get num-bits t) 32)) 1
+true) 1
```

## shaders: not too many of those

```diff
-(or (< m 0) (> m most))
+(< m 0)
```

## shaders: the place has four numbers

```diff
-(when (< m 4) (set! fine false))
+()
```

## shaders: the place comes first

```diff
-(set! fine (is-float-at t i))
+(set! i i)
```

## shaders: a picture gets four numbers

```diff
-(when (/= (mod m 4) 0) (set! fine false))
+()
```

## shaders: of one type

```diff
-(set! fine (= (is-float-at t i) (is-float-at t (- i (mod i 4)))))
+(set! i i)
```

## on-gpu: a function that is there

```diff
-(when (and (/= (Pointer.get sym-kind s) g-fn) (not (is-own f))) (die-sym (line-of f) "unknown function" s))
+()
```

## on-gpu: what is its own is a static

```diff
-(when (and (is-own f) (/= (Pointer.get sym-kind s) g-static))
-                (die-sym (line-of f) "each call of a shader can only have its own static" s))
+()
```

## on-gpu: memory of its own is not of the group

```diff
-(and (= what a-room) (is-native of)) ()
+false ()
```

## on-gpu: a function with one type

```diff
-(die-sym (line-of f) "on-gpu needs a function with a sig and no type variables" s)
+()
```

## on-gpu: the name of an instruction

```diff
-(when (/= (kind (next name)) k-str) (die (line-of f) "on-gpu needs the name of an instruction in quotes"))
+()
```

## on-gpu: nothing else has that name

```diff
-(or (sym-is s "implement") (sym-is s "on-gpu"))))))))
+(sym-is s "implement")))))))
```

## on-gpu: not in safe code

```diff
-(or (or (sym-is s "export") (sym-is s "on-gpu")) (or
+(or (sym-is s "export") (or
```

## shaders: not in safe code

```diff
-(or (/= (atomic-of s) 0) (/= (stage-of s) 0))))
+(/= (atomic-of s) 0)))
```

## operators: a field behind a raw pointer, in safe code

```diff
-(when (and (= (ty-kind (type-of x)) ty-ptr) (Pointer.get node-safe (value n))) (not-safe (line-of n) s))
+()
```

## race: writing what others can be in

```diff
-(= k ev-write) (when (/= (bit-and a now-shared) 0)
+(= k ev-write) (when false
```

## race: setting a global

```diff
-(= k ev-set) (when lane
+(= k ev-set) (when false
```

## race: a thread reads a global

```diff
-(= k ev-read) (when (and apart (/= (Pointer.get global-set a) 0))
+(= k ev-read) (when false
```

## race: a thread can read what nobody sets

```diff
-(= k ev-read) (when (and apart (/= (Pointer.get global-set a) 0))
+(= k ev-read) (when apart
```

## race: lanes can read a global that is set before or after

```diff
-(= k ev-read) (when (and apart (/= (Pointer.get global-set a) 0))
+(= k ev-read) (when (/= (Pointer.get global-set a) 0)
```

## race: a thread uses a static

```diff
-(= k ev-static) (when (and apart (= (Pointer.get ns-concurrent a) 0))
+(= k ev-static) (when false
```

## race: a static can be concurrent

```diff
-(= k ev-static) (when (and apart (= (Pointer.get ns-concurrent a) 0))
+(= k ev-static) (when apart
```

## race: asm and Pointer.call

```diff
-(= k ev-raw) (when (if (= a 1) apart lane)
+(= k ev-raw) (when (if (= a 1) apart false)
```

## race: a thread makes a pointer of a number

```diff
-(= k ev-raw) (when (if (= a 1) apart lane)
+(= k ev-raw) (when (if (= a 1) false lane)
```

## race: lanes can make a pointer of a number

```diff
-(= k ev-raw) (when (if (= a 1) apart lane)
+(= k ev-raw) (when lane
```

## race: a null pointer is no number

```diff
-(do (when (not (and (= (kind (next a)) k-int) (= (value (next a)) 0))) (note-raw n 1))
+(do (note-raw n 1)
```

## race: a pointer to memory of the program is given

```diff
-(= k ev-gives) (when lane
+(= k ev-gives) (when false
```

## race: an interrupt allocates

```diff
-(= k ev-alloc) (when (/= (bit-and now-flags in-interrupt) 0)
+(= k ev-alloc) (when false
```

## race: an interrupt frees memory

```diff
-(when (and (/= (bit-and now-flags in-interrupt) 0) (frees a)) (die-waits e -1))
+()
```

## race: an interrupt gives memory away

```diff
-(when (and (/= (bit-and flags in-interrupt) 0) (frees t)) (die-waits e -1))
+()
```

## race: nobody knows what a drop function that is believed does

```diff
-yes (and (has-drop t) (/= (Pointer.get ns-concurrent (ty-arg t)) 0))]
-        (do (while (and (not yes) (< i end)) (do (set! yes (frees
+yes false]
+        (do (while (and (not yes) (< i end)) (do (set! yes (frees
```

## race: a drop function runs in a lane

```diff
-(when (or lane held) (do (set! drop-walk
+(when held (do (set! drop-walk
```

## race: a drop function runs where others look

```diff
-(when (or lane held) (do (set! drop-walk
+(when lane (do (set! drop-walk
```

## race: what a drop function refers to is shared

```diff
-(drop-in a e (if held not-inside its-own))
+(drop-in a e its-own)
```

## race: what a drop function refers to can be its own

```diff
-(drop-in a e (if held not-inside its-own))
+(drop-in a e not-inside)
```

## race: a local that is dropped

```diff
-(set! drop-reach (bit-or (Pointer.get env-reach env-count) (Pointer.get env-inside env-count)))
+(set! drop-reach 0)
```

## race: a local that gets another value

```diff
-(set! drop-reach (bit-or (Pointer.get env-reach e) (Pointer.get env-inside e)))
+()
```

## race: each drop of one type counts

```diff
-(if (< e 0) (note ev-drop 0 t drop-reach) (Pointer.set! event-b e (bit-or (Pointer.get event-b e) drop-reach)))
+(when (< e 0) (note ev-drop 0 t drop-reach))
```

## race: a drop function of what is in an array

```diff
-(= (ty-kind t) ty-array) (do (Pointer.set! drop-seen t drop-walk) (drop-in (ty-arg t) e lent))
+(= (ty-kind t) ty-array) ()
```

## race: a C function

```diff
-(when (and (/= (Pointer.get sym-link s) 0) (and (= (Pointer.get sym-fn s) 0) (/= (bit-and flags in-lane) 0)))
+(when false
```

## race: an interrupt waits

```diff
-(when (and (/= (bit-and flags in-interrupt) 0) (= (bit-and how as-anywhere) 0))
+(when false
```

## race: anywhere is also in an interrupt

```diff
-(when (and (/= (bit-and flags in-interrupt) 0) (= (bit-and how as-anywhere) 0))
+(when (/= (bit-and flags in-interrupt) 0)
```

## race: the allocator

```diff
-(when (or on-lanes starts) (check-alloc e))
+()
```

## race: splitting what others can be in

```diff
-(when (and (/= (bit-and how as-lanes) 0) (and (is-ref t) (not (is-given t))))
+(when false
```

## race: what crosses to lanes

```diff
-(when (or on-lanes (and (/= (bit-and how as-keeps) 0) (not (is-ref t))))
-                          (check-crossing
+(when (and (/= (bit-and how as-keeps) 0) (not (is-ref t))) (check-crossing
```

## race: what crosses to a thread

```diff
-(when (or on-lanes (and (/= (bit-and how as-keeps) 0) (not (is-ref t))))
-                          (check-crossing
+(when on-lanes (check-crossing
```

## race: a function that writes for its caller

```diff
-(when (and (/= (bit-and how as-writes) 0) (/= written -1))
+(when false
```

## race: what is split is used in another way too

```diff
-(when (/= (bit-and how as-lanes) 0) (check-parts e first n))
+()
```

## race: the fn is not walked

```diff
-(do (when (is-given (Pointer.get goes-type (+ first i))) (run-given
+(do (when false (run-given
```

## race: what a lock lends stays there

```diff
-(do (when (borrows (ty-arg t)) (die-result
+(do (when false (die-result
```

## race: what a thread gives back

```diff
-(when (or starts on-lanes) (check-given-back
+(when on-lanes (check-given-back
```

## race: what lanes give back

```diff
-(when (or starts on-lanes) (check-given-back
+(when starts (check-given-back
```

## race: lanes share what the fn captured

```diff
-on-lanes (all-shared l) l) t e later
+l) t e later
```

## race: lanes share what any fn captured

```diff
-(if (or on-lanes (is-held g)) others nobody)
+(if (is-held g) others nobody)
```

## race: any fn out of shared memory

```diff
-(if (or on-lanes (is-held g)) others nobody)
+(if on-lanes others nobody)
```

## race: the fn is lent what it can reach already

```diff
-(set! lent-tangle (tangle-lent e g))
+()
```

## race: the fn is lent what it captured itself

```diff
-(when (or (meets a (+ c i)) (meets (+ c i) a)) (set! set
+(when false (set! set
```

## race: a fn from elsewhere is lent what it can reach

```diff
-(when (or (meets a g) (meets g a)) (set! set -1))
+()
```

## race: only what leads there is lent

```diff
-(when (or (meets a (+ c i)) (meets (+ c i) a)) (set! set
+(when true (set! set
```

## race: a thread is apart from who started it

```diff
-(cond starts (+ in-lane is-apart) on-lanes
+(cond starts in-lane on-lanes
```

## race: lanes are a thread too

```diff
-on-lanes (bit-or flags in-lane) flags)
+on-lanes flags flags)
```

## race: what is shown is only read

```diff
-(/= (bit-and how (+ as-looks as-shows)) 0) to-read
+(/= (bit-and how as-looks) 0) to-read
```

## race: a part has only its own elements

```diff
-to-read on-lanes not-inside its-own)
+to-read on-lanes its-own its-own)
```

## race: a capture that is split

```diff
-(when (meets a c) (die-parts e a c true))
+()
```

## race: an argument that is split

```diff
-(meets a b) (die-parts e a b false)
+(meets a b) ()
```

## race: two fields are two places

```diff
-(not (apart-by-field a b))
+true
```

## race: not of a struct in itself

```diff
-(not (or (is-within t (Pointer.get field-type (- (mod x part-of) 1)))
+(not (or false
```

## race: not of a struct in itself, the other way around

```diff
-(is-within t (Pointer.get field-type (- (mod y part-of) 1)))
+false
```

## race: two parameters can be the same

```diff
-(/= (bit-and (inputs-of to) now-tangled) 0)
+false
```

## race: the function and what goes in

```diff
-(do (when (or (meets (+ first i) (- first 1)) (meets (- first 1) (+ first i)))
+(do (when false
```

## race: a pointer has no owner

```diff
-(= (ty-kind t) ty-ptr) (if (= away to-stay) -1 t)
+(= (ty-kind t) ty-ptr) -1
```

## race: a pointer can stay on its thread

```diff
-(= (ty-kind t) ty-ptr) (if (= away to-stay) -1 t)
+(= (ty-kind t) ty-ptr) t
```

## race: a reference does not outlive its value

```diff
-(is-ref t) (if (/= away for-lanes) t
+(is-ref t) (if false t
```

## race: a drop function cannot cross

```diff
-(if (and (and (not shared) (has-drop t)) (/= away to-stay))
+(if false
```

## race: what crosses is looked at in arrays

```diff
-(= (ty-kind t) ty-array) (do (Pointer.set! cross-seen t cross-walk) (find-uncrossed (ty-arg t) away))
+(= (ty-kind t) ty-array) -1
```

## race: a fn that is known has what it captured itself

```diff
-(list-uncrossed l away)))))
+(find-uncrossed t away)))))
```

## race: a fn that a fn captured is known too

```diff
-(list-uncrossed c away)))
+(find-uncrossed t away)))
```

## race: what a fn that is known captured is looked at

```diff
-(cond (or (not (is-given t)) (and (is-ref t) (/= away for-lanes))) (find-uncrossed t away)
+(cond (or (not (is-given t)) (and (is-ref t) (/= away for-lanes))) -1
```

## race: an address that is an argument is a number

```diff
-(when (and noting (and (not coming-out) (leads-away (type-of x))))
-      (widen-reach
+(when (and noting (not coming-out))
+      (widen-reach
```

## race: what is at an address that is an argument is not in it

```diff
-(when (and noting (and (not coming-out) (leads-away (type-of x))))
-      (let [t
+(when (and noting (not coming-out))
+      (let [t
```

## race: a function that gives an address hides nothing

```diff
-(when (and (leads-away t) (not (has-pointer t)))
-            (while (< i
+(when (not (has-pointer t))
+            (while (< i
```

## race: an entry is a thread

```diff
-(walk-root b (+ (+ in-lane is-apart)
+(walk-root b (+ (+ 0 0)
```

## race: a function that nobody calls

```diff
-(not (or (Pointer.get body-walked b) (is-believed b)))
+false
```

## race: trusted functions are believed

```diff
-(not (or (Pointer.get body-walked b) (is-believed b)))
+(not (Pointer.get body-walked b))
```

## race: a function that comes out of an array

```diff
-(= l nobody) (enter-any t e first n lent flags false)
+(= l nobody) ()
```

## race: one that came from elsewhere shares what it has

```diff
-(call-list (if (and (= l nobody) (is-held first)) others l)
+(call-list l
```

## race: where a reference points

```diff
-(do (add-reach v (if (< e capture-count) (input-bit e at-place) 0) (Pointer.get env-reach e))
+(do (add-reach v 0 (Pointer.get env-reach e))
```

## race: where a parameter points

```diff
-(widen-reach v (input-bit i at-target) (inside-of i (type-of v)))
+(widen-reach v 0 (inside-of i (type-of v)))
```

## race: what a function gives is of what goes in

```diff
-(do (reach-value v x)
+(do ()
```

## race: a pointer out of memory can be any

```diff
-(if raw of-program 0)
+0
```

## race: not out of memory without pointers

```diff
-(and (has-pointer (type-of v)) (can-have-pointer (if (is-pointing t) (ty-arg t) t)))
+(has-pointer (type-of v))
```

## race: the address of a pointer is the same memory

```diff
-(reach-as v i)
-            (do (when
+(do (reach-anything v))
+            (do (when
```

## race: an address can be any memory

```diff
-(note-raw n 1)) (reach-anything v))
+(note-raw n 1)))
```

## race: which function an if gives

```diff
-(if (= (Pointer.get val-code x) (Pointer.get val-code y)) (Pointer.get val-code x) 0)
+(Pointer.get val-code y)
```

## race: a declaration needs a name that exists

```diff
-(do (Pointer.set! ns-concurrent q (bit-or (Pointer.get ns-concurrent q) how)) (ns-name-exists f q c))
+(Pointer.set! ns-concurrent q (bit-or (Pointer.get ns-concurrent q) how))
```

## race: safe code declares nothing

```diff
-(when (Pointer.get ctx-safe c) (not-safe (line-of f) (value (value f))))
-          (while (/= x 0)
+(while (/= x 0)
```

## race: a loop can change where a pointer points

```diff
-(let [i 0 sum (reach-sum)]
+(let [i 0 sum 0]
```

## race: Pointer.ref in safe code

```diff
-(or (sym-is s "Pointer.ref") (or (sym-is s "Pointer.take") (sym-is s "Pointer.put!")))
+(or (sym-is s "Pointer.take") (sym-is s "Pointer.put!"))
```

## race: Pointer.take in safe code

```diff
-(or (sym-is s "Pointer.take") (sym-is s "Pointer.put!"))
+(sym-is s "Pointer.put!")
```

## race: Pointer.put! in safe code

```diff
-(or (sym-is s "Pointer.take") (sym-is s "Pointer.put!"))
+(sym-is s "Pointer.take")
```

## race: what holds a reference has no place in raw memory

```diff
-(when (holds-reference t) (die-type-in n
+(when false (die-type-in n
```

## race: a part ends with the function that made it

```diff
-(widen-borrow v (- env-count 1) (- env-count 1))
-                      (set! arg-count base)
+(set! arg-count base)
```

## race: a part borrows the array

```diff
-(do (borrow-from v r)
-                      (widen-borrow v
+(do ()
+                      (widen-borrow v
```

## race: what is lent stays there, also without threads

```diff
-(+ (+ as-lends as-holds) (+ as-entry as-interrupt))
+(+ as-holds (+ as-entry as-interrupt))
```

## race: who lends can write

```diff
-(+ as-lends as-writes)
+as-lends
```

## race: nothing is inside what leads nowhere

```diff
-(if (and (is-ref t) (not (leads-away (ty-arg t)))) 0 (input-bit i at-inside))
+(input-bit i at-inside)
```

## race: what holds a reference has something inside

```diff
-(if (and (is-ref t) (not (leads-away (ty-arg t)))) 0 (input-bit i at-inside))
+(if (is-ref t) 0 (input-bit i at-inside))
```

## race: the first pointer is what it writes to

```diff
-(when (and (= written -1) (and (is-pointing t) (not (is-given t))))
+(when (and true (and (is-pointing t) (not (is-given t))))
```

## race: trusted code can give any fn

```diff
-(if (= lent not-given) later nobody)
+later
```

## race: a fn is looked at where it is made, too

```diff
-(enter-lambda (resolve (+ (* 4 a) is-lambda)) e later 0 not-given now-flags)
+(enter-lambda (resolve (+ (* 4 a) is-lambda)) e later 0 its-own now-flags)
```

## race: a pointer to a def can set it

```diff
-(do (note-out n r) (reach-as v r)
+(do (reach-as v r)
```

## race: C can set a def

```diff
-(while (< k arg-count) (do (note-out n (Pointer.get arg-val k)) (set! k (+ k 1))))
+()
```

## race: a pointer to a local sets no def

```diff
-(when (and noting (and (is-ref (type-of r)) (/= (Pointer.get val-reach r) 0)))
+(when (and noting (is-ref (type-of r)))
```

## race: a def that nobody points to is not set

```diff
-(when (and (Pointer.get type-out (Pointer.get sym-type a)) (= (Pointer.get global-set a) 0))
+(when (= (Pointer.get global-set a) 0)
```

## race: an atomic writes too

```diff
-(when (writes (operation m)) (note-atomic n p))
+()
```

## race: an atomic load writes nothing

```diff
-(when (writes (operation m)) (note-atomic n p))
+(note-atomic n p)
```

## race: a fn in an array captured the same memory twice

```diff
-(push code) (push 0) (push (Pointer.get maker-tangled k))
+(push code) (push 0) (push 0)
```

## race: a fn that is made after it is used

```diff
-(while (and grew (= broken-count 0)) (do (begin-again) (walk-all)))
+()
```

## race: what stays holds no reference

```diff
-(when (and (/= (bit-and how as-holds) 0) (not (is-ref t))) (check-held e g s))
+()
```

## race: what borrows nothing can stay

```diff
-t    (if free -1 (uncrossed g to-stay))]
+t (uncrossed g to-stay)]
```

## race: a function hides where its result points

```diff
-(= k ev-hides) (die-hides e a)
+(= k ev-hides) ()
```

## race: a closure hides that its result is its own

```diff
-(cond (< i (Pointer.get body-caps b)) (input-bit i at-place)
+(cond (< i (Pointer.get body-caps b)) 0
```

## race: a type that fits hides nothing

```diff
-(and (is-ref x) (not (points-into t (ty-arg x)))) (input-bit i at-target)
+(is-ref x) (input-bit i at-target)
```

## race: a function can give a channel

```diff
-(is-naked (type-of v)))
-              (note ev-gives
+true)
+              (note ev-gives
```

## race: what comes out of a channel is not the channel

```diff
-(set! coming-out (comes-out s ret (type-of x)))
+()
```

## race: an atomic can write to a static for threads

```diff
-(if (= (Pointer.get ns-concurrent s) 0) (reach-anything v) (widen-reach v (for-atomics) of-program))
+(reach-anything v)
```

## race: an atomic cannot write to another static

```diff
-(if (= (Pointer.get ns-concurrent s) 0) (reach-anything v) (widen-reach v (for-atomics) of-program))
+(widen-reach v (for-atomics) of-program)
```

## race: only an atomic writes to a static for threads

```diff
-(note ev-write n (settled (Pointer.get val-reach p)) 0)
+(note ev-write n (Pointer.get val-reach p) 0)
```

## race: a static for threads that goes to a function

```diff
-(Pointer.set! goes-reach g  (settled (Pointer.get val-reach v)))
+(Pointer.set! goes-reach g (Pointer.get val-reach v))
```

## race: an atomic that can also be somewhere else

```diff
-(/= (Pointer.get val-reach p) (for-atomics))
+(= (bit-and (Pointer.get val-reach p) (for-atomics)) 0)
```

## race: an entry gets a reference that others can have

```diff
-(push (if (= flags 0) 0 (from-outside b)))
+(push (if (= flags 0) 0 of-program))
```

## race: an entry gets a raw pointer for itself

```diff
-(when (borrows (Pointer.get input-type (+ (Pointer.get body-input b) i)))
+(when true
```

## race: what is not an entry gets its own

```diff
-(push (if (= flags 0) 0 (from-outside b)))
+(push (from-outside b))
```

## an input of a type that its module keeps to itself

```diff
-ok (may-name r c (is-safe-at f c))]
+ok true]
```

## an input of a type with a drop function

```diff
-(has-drop d) (do (set! stuck t) false)
+false (do (set! stuck t) false)
```

## the first side of an `or` in a test

```diff
-(node-is head "or") (watch (next a))
+(node-is head "or") (do (watch a) (watch (next a)))
```

## a copy for a reference that goes further than its `let`

```diff
-(do (set! lent (+ lent 1)) (stays n s true))
+(do (set! lent (+ lent 1)) true)
```

## a copy of what holds a reference

```diff
-(and (and (= bound 1) (can-copy t)) (and (not (may-borrow t)) (fits-copy form s)))
+(and (and (= bound 1) (can-copy t)) (fits-copy form s))
```

## a copy for a name that is for two things

```diff
-(and (and (= bound 1) (can-copy t)) (and (not (may-borrow t)) (fits-copy form s)))
+(and (can-copy t) (and (not (may-borrow t)) (fits-copy form s)))
```

## copies only where all that borrows can have one

```diff
-(set! good (and good (and (> count 0) (= count (loans e)))))
+(set! good (> count 0))
```

## a copy of what owns something is lent

```diff
-(and (= lent 0) (and (= cur-inst 0) (owns-nothing (ty-arg (Pointer.get env-type i)))))
+(= lent 0)
```
