# Broken compilers

`./nob.slarp mutants` makes every change here to the compiler in `src/`, one at a time, and
requires the tests to notice. Each change takes away a rule of the type and ownership checker. If a
change survives, no test covers that rule.

The `-` lines have to be in the source exactly once, from the first character to the last. They
can start halfway a line. If the source changes under an entry, the entry is stale: update it.

## Without inference

Inference finds most type errors too and reports what `gen` misses. Breaking a rule of `gen` only
shows without that. So the entries that say "Also without inference." get this change as well.

```diff
-              (define f)
-              (report-deferred)
+              (define f)
```

## borrow check: env

```diff
-(and (<= (Pointer.get env-lo i) e) (>= (Pointer.get env-hi i) e))
+false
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
-              (Pointer.set! env-moved i saved)
```

## branch merge

```diff
-(when (Pointer.get snap (+ snap-top i)) (Pointer.set! env-moved i true))
+(when false (Pointer.set! env-moved i true))
```

## move: borrow check

```diff
-          (when (managed t) (check-unborrowed e (line-of n)))
```

## move: zero slot

```diff
-(do (emit-store (emit-zero t) slot)
-                      (Pointer.set! env-moved e true))
+(Pointer.set! env-moved e true)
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
-                (emit-ref
+(do (emit-ref
```

## set!: borrow check

```diff
-                    (when (or (managed (type-of v)) (or (overlaps (type-of v)) (borrows (type-of v))))
-                      (check-unborrowed e (line-of n)))
```

## set!: borrower is borrowed

```diff
-(or (overlaps (type-of v)) (borrows (type-of v)))
+(overlaps (type-of v))
```

## set!: older only

```diff
-(when (>= (Pointer.get val-hi v) e)
-                      (die
+(when false
+                      (die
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
-                (set! out-len out-mark)
```

## set!: drop old

```diff
-                    (emit-drop (Pointer.get env-val e) (type-of v))
```

## set!: type

Also without inference.

```diff
-(do (expect v (Pointer.get env-type e) (line-of n))
+(do
```

## set!: revives

```diff
-                    (Pointer.set! env-moved e false))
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
-                  (when (borrows ret) (absorb-argument r (Pointer.get arg-val i)))
+                  (when (borrows ret) ())
```

## C call: small integers are extended

```diff
-        (when (or (= p t-bool) (and (numeric p) (< (Pointer.get num-bits p) 32)))
+        (when false
```

## C call: extended by their sign

```diff
-          (emit (if (signed-int p) " {llvm.signext}" " {llvm.zeroext}")))))
+          (emit " {llvm.signext}"))))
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
-array (push-arg (gen a)) t (type-of array)]
-      (do
-        (check-array n t)
-        (let [x 
+array (gen a) t (type-of array)]
+      (do
+        (check-array n t)
+        (let [x 
```

## aset: pending array

```diff
-array (push-arg (gen a)) t (type-of array)]
-      (do
-        (check-array n t)
-        (let [i 
+array (gen a) t (type-of array)]
+      (do
+        (check-array n t)
+        (let [i 
```

## set-field: pending

```diff
-v (push-arg (gen-as a t (line-of n)))
+v (gen-as a t (line-of n))
```

## match: field borrows

```diff
-                        (absorb-value v r)
```

## nth: result borrows

```diff
-(do (set! arg-count base) (borrow-from v r) v)
+(do (set! arg-count base) v)
```

## nth: pending array

```diff
-r (push-arg (gen-array-ref n a))
-          i
+r (gen-array-ref n a)
+          i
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
-        (check-in-place n (Pointer.get field-type f))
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
-      (do (check-raw n t) (if volatile
+      (do (if volatile
```

## Pointer.set! managed

```diff
-      (do (check-raw n t)
-          (let [v (gen-as
+      (do (let [v (gen-as
```

## exhaustive

```diff
-              (when (not covered)
+              (when false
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
-              (expect y t (line-of n))
-              (emit-binary t-bool
+              (emit-binary t-bool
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
-        (when (borrows t) (die-type (line-of n) "holds a reference, cannot be used here: " t))
+        ()
```

## no ref to ref

Also without inference.

```diff
-    (do (when (is-ref t) (die (line-of n) "cannot borrow a reference"))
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
-        (let [v (gen (next params))]
-          (if (= ret t-unit)
-            (do (drop-value v)
-                (scope-end 0 0
+                        ())
+                    (push-env (value p) v t false false))
+                  (set! p (next p))
+                  (set! v (+ v 1))))))
+        (let [v (gen (next params))]
+          (if (= ret t-unit)
+            (do (drop-value v)
+                (scope-end 0 0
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
-          (when (managed t) (check-not-captured e (line-of n)))
```

## closure: borrows captures

```diff
-(absorb-args (emit-insert f (gen-captures n q) 1) base)
+(do (set! f (emit-insert f (gen-captures n q) 1)) (set! arg-count base) f)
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
-(when (and (= (Pointer.get sym-kind s) g-fn) (is-main s)) (check-main s))
+()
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
-              (expect y t (line-of n))
+(do (expect y t (line-of n))
```

## numeric: same operands

Also without inference.

```diff
-              (expect y t (line-of n))
-              (when (and (sym-is h "mod")
+              (when (and (sym-is h "mod")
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

## bits: integers

Also without inference.

```diff
-(when (and (bit-op h) (floating t))
+(when false
```

## bits: inferred integers

```diff
-(when (and (bit-op s) (floating t))
+(when false
```

## bits: integer bit-not

Also without inference.

```diff
-(when (floating t) (die
+(when false (die
```

## bits: inferred integer bit-not

```diff
-(when (floating t) (ifail
+(when false (ifail
```

## bits: bit-not takes a number

Also without inference.

```diff
-      (do (expect x t (line-of n))
-          (when (floating t) (die
+      (do (when (floating t) (die
```

## bits: inferred bit-not takes a number

```diff
-      (do (expect-term x t (line-of n))
-          (when (floating t) (ifail
+      (do (when (floating t) (ifail
```

## pointer: address of a pointer

Also without inference.

```diff
-(do (when (/= (ty-kind (type-of p)) ty-ptr)
+(do (when false
```

## pointer: call what is at a pointer

Also without inference.

```diff
-          (when (/= (ty-kind (type-of p)) ty-ptr)
+          (when false
```

## pointer: inferred address of a pointer

```diff
-(when (< (tm-open p ty-ptr) 0) (ifail-term (line-of n) "expected a pointer, got " p))
-          t-int)))
+t-int)))
```

## pointer: an address is an Int

Also without inference.

```diff
-(parse-pointee a)) i (gen-as (next a) t-int (line-of n))
+(parse-pointee a)) i (gen (next a))
```

## pointer: inferred address is an Int

```diff
-          (expect-term (infer (next a)) t-int (line-of n))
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
-(when (or (= e t-unit) (= (tm-kind-of e) ty-ref)) (ifail (line-of n) "bad type"))
+(when false (ifail (line-of n) "bad type"))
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
-        (do (infer a) (set! inf-line line) (tm-make ty-array t-byte))
+        (do (infer a) (tm-make ty-array t-byte))
```

## show: a function of the program comes first

```diff
-(and (sym-is s "show") (= (Pointer.get sym-kind s) g-none)) f-show
+(sym-is s "show") f-show
```

## show: so does one in a module

```diff
-(if (sym-is s "show") f-call (classify s))
+(classify s)
```

## show: so does a local

```diff
-(if (and (= (form-of s) f-show) (>= (ienv-lookup s) 0)) f-call (form-of s))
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
-(and (/= (form-of s) f-member) (/= (form-of s) f-show))
+(/= (form-of s) f-member)
```

## inference: recursion

```diff
-(if together 0 mp-keep)
+mp-keep
```

## inference: kept error

```diff
-            (do (report-deferred) (die (line-of n) "cannot infer type, use the")))
-          t)))
+            (die (line-of n) "cannot infer type, use the"))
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
-        (text-end)
-        (read-top)
-        (read-safe-files)
+        (text-end)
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
-          (when (< i argc) (die-sym line "wrong number of arguments" who)))))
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
-              (set! dy-base saved-count)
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
-      (do (when (= (mod (chain-len a) 2) 0) (die (line-of n) "cond needs a default"))
+      (do (when (= a 0) (die (line-of n) "cond needs a default"))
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
-(or (or (sym-is s "static") (sym-is s "offer")) (sym-is s "implement"))
+(or (sym-is s "offer") (sym-is s "implement"))
```

## names: numeric types are built in

```diff
-          (or (or (< t first-derived) (or (sym-is s "Int64") (sym-is s "UInt8")))
+          (or (or false (or (sym-is s "Int64") (sym-is s "UInt8")))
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
-                  (set! at (Pointer.get node-ctx form))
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
-      (do (when (/= (kind name) k-sym) (die (line-of f) "bad top-level form"))
-          (let [q (ns-qualify c
+      (do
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
-              (do (when (>= i argc) (die-sym line "wrong number of arguments" who))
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

## macro: no such name

```diff
-            (do (die-sym (line-of n) "unbound symbol" s) n))))
+            n)))
```

## macro: no such function

```diff
-        (do (die-sym (line-of n) "unknown function" (value h)) n)
+        n
```

## macro: calls a name

```diff
-      (cond (= code 0) (do (die (line-of n) "cannot call this") n)
+      (cond (= code 0) n
```

## macro: let takes pairs

```diff
-    (let [depth dy-count b (value bindings)]
-      (do (when (or (/= (kind bindings) k-arr) (/= (mod (chain-len b) 2) 0))
-            (die (line-of n) "bad let bindings"))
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
-                (when (not (and (= (Pointer.get node-type v) t-f64)
-                                (dy-is-decimal (value v) (Pointer.get node-len v))))
+                (when true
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
-(emit "llvm.load volatile ")
+(emit "llvm.load ")
```

## volatile: a store that stays

```diff
-(emit "  llvm.store volatile ")
+(emit "  llvm.store ")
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
-          (when (/= (chain-len arg) (params-of t))
+          (when false
```

## Pointer.call: a type and a pointer

```diff
-(when (< (chain-len a) 2) (die-sym
+(when false (die-sym
```

## Pointer.call: the type of a function

```diff
-(when (/= (ty-kind t) ty-fn) (die (line-of n) "expected (Fn [args] ret)"))
+(when false (die (line-of n) "expected (Fn [args] ret)"))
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
-(when (not (is-plain t)) (die-type (line-of n) "cannot be passed to or from C: " t))
+(when (not (or (is-ref t) (is-plain t))) (die-type (line-of n) "cannot be passed to or from C: " t))
```

## Pointer.call: arguments are inferred

```diff
-(do (expect-term (infer arg) (tm-param t i) (line-of n))
+(do (infer arg)
```

## Pointer.call: a pointer, says inference

```diff
-(do (ifail-term (line-of n) "expected a pointer, got " p) (new-var))
+(tm-arg t)
```

## asm: it has effects

```diff
-(emit "llvm.inline_asm has_side_effects \"")
+(emit "llvm.inline_asm \"")
```

## asm: memory is not what it was

```diff
-          (emit "~{memory},~{cc}\"")
+          (emit "~{cc}\"")
```

## asm: nor are the flags

```diff
-          (emit "~{memory},~{cc}\"")
+          (emit "~{memory}\"")
```

## asm: text

Also without inference.

```diff
-      (do (when (/= (kind a) k-str) (die (line-of n) "asm needs its text in quotes"))
+      (do
```

## asm: text, inference

```diff
-      (do (when (/= (kind a) k-str) (ifail (line-of n) "asm needs its text in quotes"))
+      (do
```

## asm: constraints

Also without inference.

```diff
-          (when (< need 0) (die (line-of n) "bad asm constraints"))
```

## asm: constraints, inference

```diff
-          (when (< need 0) (ifail (line-of n) "bad asm constraints"))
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
-            (die-sym (line-of n)
+          (when false
+            (die-sym (line-of n)
```

## asm: as many inputs as constraints, inference

```diff
-          (when (/= (chain-len arg) need)
-            (ifail-sym (line-of n)
+          (when false
+            (ifail-sym (line-of n)
```

## asm: inputs are Int

Also without inference.

```diff
-(push-arg (gen-as arg t-int (line-of n)))
+(push-arg (gen arg))
```

## asm: inputs are Int, inference

```diff
-(expect-term (infer arg) t-int (line-of n))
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
-          (do (when (Pointer.get fn-generic (Pointer.get sym-fn s))
+          (do (when false
```

## export: parameters

```diff
-                (do (when (not (passes-c (param-of t p)))
+                (do (when false
```

## export: result

```diff
-              (when (not (or (= ret t-unit) (passes-c ret)))
+              (when false
```

## export: a type that was registered

```diff
-              (when (and (>= other 0) (/= (Pointer.get sym-type other) t))
+              (when false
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
-                    (or (or (sym-is s "static") (sym-is s "offer")) (sym-is s "implement")))))))
+                    (or (sym-is s "static") (sym-is s "offer")))))))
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
-          (emit "(") (emit-val p) (emit ") : (!llvm.ptr) -> ()\n")
-          (emit-drop-data p t)
+          (emit "(") (emit-val p) (emit ") : (!llvm.ptr) -> ()\n")
```

## drop function: the fields as well

```diff
-          (emit "(") (emit-val p) (emit ") : (!llvm.ptr) -> ()\n")
-          (emit-drop-data p t)
+          (emit "(") (emit-val p) (emit ") : (!llvm.ptr) -> ()\n")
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
-                        (when (and (managed ft) (has-drop t))
+                        (when false
```

## drop function: match may copy what is plain

```diff
-                        (when (and (managed ft) (has-drop t))
+                        (when (has-drop t)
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
-              (Pointer.set! env-kept i kept)
```

## kept: not after set!

```diff
-                    (Pointer.set! env-kept e false)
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
-          (do (when (and (not (ctx-within (ctx-at h) m)) (gets-sealed a m h))
+          (do (when (gets-sealed a m h)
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
-(or (sym-is s "Pointer.get") (sym-is s "Pointer.set!")))
+(sym-is s "Pointer.set!"))
```

## safe: Pointer.set!

```diff
-(or (sym-is s "Pointer.get") (sym-is s "Pointer.set!")))
+(sym-is s "Pointer.get"))
```

## safe: Array.unsafe-raw

```diff
-(or (sym-is s "Array.unsafe-raw") (sym-is s "Pointer.of"))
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
-
-  ; Top-level form f
+(set! n 0))))))
+
+  ; Top-level form f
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
-c (if (and (Pointer.get node-safe n) (not (Pointer.get ctx-safe (ctx-at n)))) 0 (ctx-at n))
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
-(Pointer.set! node-safe f (any-safe f))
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
-                (set! now-safe true)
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
-(emit-divisible t x y)
+()
```

## safe: division by zero

```diff
-(let [bad (emit-binary t-bool "arith.cmpi " "eq," y (emit-const t 0))]
+(let [bad (emit-binary t-bool "arith.cmpi " "eq," y (emit-const t 1))]
```

## safe: division of the least by -1

```diff
-(when (signed-int t)
-            (let [least
+(when false
+            (let [least
```

## safe: division without a sign

```diff
-(when (signed-int t)
-            (let [least
+(when true
+            (let [least
```

## safe: mod

```diff
-(or (sym-is h "/") (sym-is h "mod")))
-                (emit
+(sym-is h "/"))
+                (emit
```

## safe: division in trusted code

```diff
-(and (Pointer.get node-safe (value n)) (not (floating t)))
+(not (floating t))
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

## safe: Pointer.of

```diff
-(or (sym-is s "Array.unsafe-raw") (sym-is s "Pointer.of"))
+(sym-is s "Array.unsafe-raw")
```

## safe: export

```diff
-(or (sym-is s "export") (or (sym-is s "register") (sym-is s "static")))
+(or (sym-is s "register") (sym-is s "static"))
```

## safe: define show

```diff
-                                (when (sym-is q "show") (not-safe (line-of f) q))
```

## show: what is private in a sealed module stays in

```diff
-              (and (is-data t) (is-closed t))
+              false
```

## show: only if the module is sealed

```diff
-          found)))
-
-  (sig emit-show-data
+          (> (Pointer.get ns-private s) 0))))
+
+  (sig emit-show-data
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
-(or (sym-is s "print-float") (sym-is s "String.print"))
+(sym-is s "String.print")
```

## outside: may String.print

```diff
-(or (sym-is s "print-float") (sym-is s "String.print"))
+(sym-is s "print-float")
```

## outside: may panic

```diff
-(or (or (sym-is s "print-float") (sym-is s "String.print")) (sym-is s "panic"))
+(or (sym-is s "print-float") (sym-is s "String.print"))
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
-(node-is (value f) "implement") (value (next (next (value f))))
+(node-is (value f) "implement") -1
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
-             (sym-is (ns-word r) "init"))
+true
```

## outside: the variants of a sum

```diff
-(or (/= (kind (next (next (value (Pointer.get ns-typeform t))))) k-arr)
-             (sym-is (ns-word r) "init"))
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
-          (when (Pointer.get ctx-safe c) (not-safe (line-of f) (value (value f))))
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
-        (when (not (Pointer.get env-mut e)) (die-sym (line-of n) "cannot set!" (Pointer.get env-sym e)))
```

## replace!: the place is in use

```diff
-(push-arg (gen a)) t (ty-arg
+(gen a) t (ty-arg
```

## replace!: borrow check

```diff
-            (when (or (managed t) (or (overlaps t) (borrows t))) (check-unborrowed e (line-of n)))
```

## replace!: borrower is borrowed

```diff
-(when (or (managed t) (or (overlaps t) (borrows t))) (check-unborrowed
+(when (managed t) (check-unborrowed
```

## replace!: older only

```diff
-(when (>= (Pointer.get val-hi v) e)
-              (die
+(when false
+              (die
```

## replace!: borrows

```diff
-              (die (line-of n) "reference outlives the value it borrows"))
-            (widen-local e v)
+              (die (line-of n) "reference outlives the value it borrows"))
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
