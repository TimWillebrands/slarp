# Broken compilers

`./nob.slarp mutants` makes every change here to `src/slarpc.slarp`, one at a time, and
requires the tests to notice. Each takes away a rule of the type and ownership checker, so one that
survives is a rule that no test covers.

The `-` lines have to be in the source exactly once, from the first character to the last. They
can start halfway a line. If the source changes under an entry, the entry is stale: update it.

## Without inference

Inference finds most type errors too and reports what `gen` misses. Breaking a rule of `gen` only
shows without that. So the entries that say "Also without inference." get this change as well.

```diff
-            (define f)
-            (report-deferred)
+            (define f)
```

## borrow check: env

```diff
-(and (<= (Pointer.get env-lo i) e) (>= (Pointer.get env-hi i) e))
+false
```

## borrow check: moved locals

```diff
-(when (and (not (Pointer.get env-moved i))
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
-            (Pointer.set! env-moved i saved)
```

## branch merge

```diff
-(do (when (Pointer.get snap (+ snap-top i)) (Pointer.set! env-moved i true))
+(do (when false (Pointer.set! env-moved i true))
```

## move: borrow check

```diff
-        (when (managed t) (check-unborrowed e (line-of n)))
```

## move: zero slot

```diff
-(do (emit-store (emit-zero t) slot)
-                    (Pointer.set! env-moved e true))
+(Pointer.set! env-moved e true)
```

## read ref keeps borrow

```diff
-              (widen-borrow v (Pointer.get env-lo e) (Pointer.get env-hi e))
```

## read ref keeps inner borrow

```diff
-                (widen-inner v (Pointer.get env-in-lo e) (Pointer.get env-in-hi e)))
+                ())
```

## ref: inner borrow

```diff
-            (widen-inner v (Pointer.get env-lo e) (Pointer.get env-hi e))
```

## ref: member keeps inner borrow

```diff
-        (widen-inner v (Pointer.get val-in-lo from) (Pointer.get val-in-hi from)))))
+        ())))
```

## copy borrows

```diff
-(do (absorb-inner v r) v)
+v
```

## copy does not borrow the original

```diff
-(do (absorb-inner v r) v)
+(do (absorb-value v r) v)
```

## ref: unmoved

```diff
-(do (check-unmoved e (line-of n))
-              (emit-ref
+(do (emit-ref
```

## set!: borrow check

```diff
-                  (when (or (managed (type-of v)) (or (overlaps (type-of v)) (borrows (type-of v))))
-                    (check-unborrowed e (line-of n)))
```

## set!: borrower is borrowed

```diff
-(or (overlaps (type-of v)) (borrows (type-of v)))
+(overlaps (type-of v))
```

## set!: older only

```diff
-(when (>= (Pointer.get val-hi v) e)
+(when false
```

## set!: borrows

```diff
-                  (widen-local e v)
```

## while: again

```diff
-(when (/= (borrow-sum) borrowed)
+(when false
```

## while: until nothing changes

```diff
-              (gen-while n a)
+              (gen-loop n a)
```

## while: lambdas once

```diff
-              (set! lambda-count lambdas)
```

## while: slots once

```diff
-              (set! out-len out-mark)
```

## set!: drop old

```diff
-                  (emit-drop (Pointer.get env-val e) (type-of v))
```

## set!: type

Also without inference.

```diff
-(do (expect v (Pointer.get env-type e) (line-of n))
+(do
```

## set!: revives

```diff
-                  (Pointer.set! env-moved e false))
+)
```

## if: result borrows then

```diff
-(do (borrow-from v x) (borrow-from v y) v)
+(do (borrow-from v y) v)
```

## if: result borrows else

```diff
-(do (borrow-from v x) (borrow-from v y) v)
+(do (borrow-from v x) v)
```

## call: result borrows args

```diff
-                    (absorb-argument r (Pointer.get arg-val i))))
+                    ()))
```

## call: C may return anything

```diff
-(if (= (Pointer.get sym-fn s) 0)
-                    (absorb
+(if false
+                    (absorb
```

## call: only what fits

```diff
-(if (and (is-ref (type-of x)) (not (points-into (type-of v) (ty-arg (type-of x)))))
+(if false
```

## call: into parts

```diff
-(or (or (= into -1) (is-part (ty-arg t) into)) (find-borrow (ty-arg t) into))
+(or (or (= into -1) (= (ty-arg t) into)) (find-borrow (ty-arg t) into))
```

## call: what an arg points to

```diff
-    (absorb-inner v x)
-    (absorb-value v x)
+    ()
+    (absorb-value v x)
```

## absorb: args

```diff
-            (absorb-value v (Pointer.get arg-val arg-count))
+            ()
```

## push-back: pending array

```diff
-array (push-arg (gen a)) t (type-of array)]
-    (do
-      (check-array n t)
-      (let [x 
+array (gen a) t (type-of array)]
+    (do
+      (check-array n t)
+      (let [x 
```

## aset: pending array

```diff
-array (push-arg (gen a)) t (type-of array)]
-    (do
-      (check-array n t)
-      (let [i 
+array (gen a) t (type-of array)]
+    (do
+      (check-array n t)
+      (let [i 
```

## set-field: pending

```diff
-v (push-arg (gen-as a t (line-of n)))
+v (gen-as a t (line-of n))
```

## match: field borrows

```diff
-                      (absorb-value v r)
```

## nth: result borrows

```diff
-(do (set! arg-count base) (borrow-from v r) v)
+(do (set! arg-count base) v)
```

## nth: pending array

```diff
-r (push-arg (gen-array-ref n a))
-        i
+r (gen-array-ref n a)
+        i
```

## field: result borrows

```diff
-(do (borrow-from v r) v))))
+v)))
```

## match-ref: binding borrows

```diff
-(do (borrow-from fp r) (bind-value (value name) fp))
+(bind-value (value name) fp)
```

## match: zero moved field

```diff
-(do (when (managed ft) (emit-store (emit-zero ft) fp))
+(do
```

## aset!: managed

```diff
-    (do
-      (check-in-place n t)
-      (let [i (gen-as (next a) t-int
+    (do
+      (let [i (gen-as (next a) t-int
```

## aset!: pending array

```diff
-r (push-arg (gen-array-ref n a)) t (ty-arg
+r (gen-array-ref n a) t (ty-arg
```

## aset: drop old

```diff
-(do (emit-drop p (ty-arg t)) (emit-store x p) (absorb
+(do (emit-store x p) (absorb
```

## set-field!: managed

```diff
-      (check-in-place n (Pointer.get field-type f))
```

## set-field!: pending

```diff
-r (push-arg (gen-as a (make-type ty-ref t) (line-of n)))
+r (gen-as a (make-type ty-ref t) (line-of n))
```

## set-field: drop old

```diff
-(do (emit-drop p ft) (emit-store x p) (absorb
+(do (emit-store x p) (absorb
```

## Pointer.get managed

```diff
-    (do (check-raw n t) (emit-load p t))
+    (emit-load p t)
```

## Pointer.set! managed

```diff
-    (do (check-raw n t)
-        (emit-store (gen-as
+    (do (emit-store (gen-as
```

## exhaustive

```diff
-            (when (not covered)
+            (when false
```

## call: arg types

Also without inference.

```diff
-(push-arg (gen-as arg (param-of t (- arg-count base)) (line-of n)))
+(push-arg (gen arg))
```

## return type

Also without inference.

```diff
-(do (expect v ret (line-of f))
+(do
```

## compare: same types

Also without inference.

```diff
-            (expect y t (line-of n))
-            (emit-binary t-bool
+            (emit-binary t-bool
```

## discard: drop

```diff
-(do (drop-value v) (scope-end depth 0 (line-of n)))
+(scope-end depth 0 (line-of n))
```

## no refs in raw memory

```diff
-(do (when (is-ref t) (die (line-of n) "bad type"))
+(do
```

## no borrows in raw memory

```diff
-      (when (borrows t) (die-type (line-of n) "holds a reference, cannot be used here: " t))
+      ()
```

## no ref to ref

Also without inference.

```diff
-  (do (when (is-ref t) (die (line-of n) "cannot borrow a reference"))
+  (do
```

## struct managed

```diff
-(when (managed ft) (Pointer.set! type-managed t true))
+()
```

## params immutable

```diff
-                      (Pointer.set! env-mut (- env-count 1) false))
-                  (push-env (value p) v t false false))
-                (set! p (next p))
-                (set! v (+ v 1))))))
-      (let [v (gen (next params))]
-        (if (= ret t-unit)
-          (do (drop-value v)
-              (scope-end 0 0
+                      ())
+                  (push-env (value p) v t false false))
+                (set! p (next p))
+                (set! v (+ v 1))))))
+      (let [v (gen (next params))]
+        (if (= ret t-unit)
+          (do (drop-value v)
+              (scope-end 0 0
```

## sum: drop by tag

```diff
-                (do (emit-if-variant tag t v)
+                (do (emit-if (emit-const t-bool 1))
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
-(when (overlaps t) (die-type (line-of n) "cannot be replaced in place: " t))
+()
```

## sum: overlaps is inherited

```diff
-(or (= (ty-kind t) ty-sum) (overlaps ft))
+(= (ty-kind t) ty-sum)
```

## closure: captures stay

```diff
-        (when (managed t) (check-not-captured e (line-of n)))
```

## closure: borrows captures

```diff
-(absorb-args (emit-insert f (gen-captures n q) 1) base)
+(do (set! f (emit-insert f (gen-captures n q) 1)) (set! arg-count base) f)
```

## closure: result borrows from where it does

```diff
-          (do (absorb-inner v r)
+          (do
```

## closure: keeps what it owns

```diff
-(when (>= (Pointer.get val-hi v) 0)
+(when false
```

## closure: type does not tell

```diff
-        (= (ty-kind t) ty-fn) true
-        (is-ref t)
+        (= (ty-kind t) ty-fn) false
+        (is-ref t)
```

## closure: pending callee

```diff
-r (push-arg (gen-callee n head))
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
-(when (and (= (Pointer.get sym-kind s) g-fn) (sym-is s "main")) (check-main s))
+()
```

## generic data: number of arguments

```diff
-  (and (= (chain-len (type-args n)) (params-of d))
+  (and true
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
-          (do (when (not (is-tyvar p)) (die (line-of f) "bad deftype"))
+          (do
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
-          (Pointer.set! param-inline (+ (Pointer.get type-param t) (Pointer.get tm-b r)) true)
+          ()
```

## data: argument not held

```diff
-(do (when (Pointer.get param-inline (+ (Pointer.get type-param d) i))
+(do (when true
```

## data: endless instances

```diff
-        (when (>= same max-depth)
-          (die-sym inf-line
+        (when false
+          (die-sym inf-line
```

## data: managed by a field

```diff
-(when (managed ft) (Pointer.set! type-managed t true))
+()
```

## data: overlaps by a field

```diff
-(or (= (ty-kind t) ty-sum) (overlaps ft))
+(= (ty-kind t) ty-sum)
```

## numeric: digits

```diff
-(when (not (is-digit (peek))) (die line "bad number"))
+()
```

## numeric: suffix

```diff
-(when (= t first-derived) (die line "bad number"))
+(when (= t first-derived) (set! t t-int))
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
-(do (expect x t (line-of n))
-            (expect y t (line-of n))
+(do (expect y t (line-of n))
```

## numeric: same operands

Also without inference.

```diff
-            (expect y t (line-of n))
-            (when (and (sym-is h "mod")
+            (when (and (sym-is h "mod")
```

## numeric: integer mod

Also without inference.

```diff
-(when (and (sym-is h "mod") (floating t))
+(when false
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

## numeric: inferred mod

```diff
-(when (and (sym-is s "mod") (floating t))
+(when false
```

## inference: recursion

```diff
-(if together 0 mp-keep)
+mp-keep
```

## inference: kept error

```diff
-          (do (report-deferred) (die (line-of n) "cannot infer type, use the")))
-        t)))
+          (die (line-of n) "cannot infer type, use the"))
+        t)))
```

## inference: sig is general

```diff
-          (= (tm-kind-of a) tk-gen) false
+          (= (tm-kind-of a) tk-gen) true
```
