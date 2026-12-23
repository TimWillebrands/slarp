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
-                (when (borrows ret) (absorb-argument r (Pointer.get arg-val i)))
+                (when (borrows ret) ())
```

## C call: small integers are extended

```diff
-            (when (or (= p t-bool) (and (numeric p) (< (Pointer.get num-bits p) 32)))
+            (when false
```

## C call: extended by their sign

```diff
-              (emit (if (signed-int p) " {llvm.signext}" " {llvm.zeroext}")))
+              (emit " {llvm.signext}"))
```

## register: result fits the arguments

```diff
-(when (and (is-ref p) (not (points-into ret (ty-arg p))))
+(when false
```

## register: any result that borrows

```diff
-    (when (borrows ret)
-      (while (< i (params-of ft))
+    (when (is-ref ret)
+      (while (< i (params-of ft))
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

## private

```diff
-                    (not (ns-inside c (Pointer.get sym-off t) (Pointer.get ns-private t)))))
+                    false))
```

## private: what a type provides

```diff
-(let [t (if (> (Pointer.get ns-private r) 0) r (ns-member-of r))]
+(let [t r]
```

## private: for the module that says so

```diff
-                    (not (ns-inside c (Pointer.get sym-off t) (Pointer.get ns-private t)))))
+                    (not (ns-inside c (Pointer.get sym-off t) (last-dot t)))))
```

## private: also in a do

```diff
-            (node-is head "do")
-            (let [child (next head)]
-              (while (/= child 0) (do (ns-survey child c) (set! child (next child)))))
```

## private: not asked of the head of a list

```diff
-              (if ns-quiet (set! ns-hushed true) (die-sym line "private" hidden)))
+              (die-sym line "private" hidden))
```

## private: only its own module

```diff
-              (or (= clen len) (= (Pointer.get src (+ coff len)) \.))))))
+              true))))
```

## private: has a definition

```diff
-        (ns-check-privates)
```

## use: one module has the name

```diff
-(do (when (and (>= q 0) (and (>= found 0) (/= q found)))
+(do (when false
```

## use: module exists

```diff
-        (ns-check-uses)
```

## use: for its own context

```diff
-          (let [at (Pointer.get ctx-uses level)]
+          (let [at (if (= use-count 0) 0 1)]
```

```diff
-                      (set! at (Pointer.get use-next (- at 1)))))
+                      (set! at (if (< at use-count) (+ at 1) 0))))
```

## use: top level first

```diff
-                (ns-defined s types) s
```

## names: local wins

```diff
-                (if (>= local 0)
-                  (ns-use n local)
+                (if false
+                  (ns-use n local)
```

## names: a local binds what was written with it

```diff
-                              (= (Pointer.get ns-bound-mark i) mark))))
+                              true)))
```

## names: a local of a macro has its own name

```diff
-          (if (/= mark 0)
-            (Pointer.set! node-val n (ns-new-name (value n) false))
+          (if false
+            (Pointer.set! node-val n (ns-new-name (value n) false))
```

## names: also one with a made name

```diff
-          (if (/= mark 0)
-            (Pointer.set! node-val n (ns-new-name (value n) false))
+          (if (and (/= mark 0) (= (Pointer.get sym-serial (value n)) 0))
+            (Pointer.set! node-val n (ns-new-name (value n) false))
```

## names: a made name makes way for a written one

```diff
-            (ns-keep-made (value n)))
+            ())
```

## names: a form is a form

```diff
-              (/= form f-call) (ns-walk-all a)
```

## names: true is true

```diff
-        (cond (and (= k k-sym) (ns-is-literal (value n))) ()
-              (= k k-sym)
+        (cond (= k k-sym)
```

## names: a built-in type is no macro

```diff
-                                 (= where in-type) (not (ns-is-type-word (value h)))
+                                 (= where in-type) true
```

## names: a local is nothing in a type

```diff
-                                 (= where in-type) (not (ns-is-type-word (value h)))
+                                 (= where in-type) (and (not (ns-is-type-word (value h))) (< (ns-bound-at h) 0))
```

## use: where a macro wrote it

```diff
-                            (if (= (Pointer.get node-ctx name) 0) c (Pointer.get node-ctx name)))
+                            c)
```

## names: not a name in scope

```diff
-                  (when (or (>= q before) (and (not unused) (not (ns-in-scope q))))
+                  (when (or (>= q before) (not unused))
```

## names: a new name for a local that makes way

```diff
-                  (when (or (>= q before) (and (not unused) (not (ns-in-scope q))))
+                  (when (or (>= q before) (not (ns-in-scope q)))
```

## names: a local makes way for what a macro means

```diff
-                    (do (ns-keep-free r)
+                    (do (when (/= (classify r) f-call) (ns-keep-free r))
```

## names: also for a form

```diff
-                    (do (ns-keep-free r)
+                    (do (when (= (classify r) f-call) (ns-keep-free r))
```

## names: so do its uses

```diff
-        (while (/= u 0)
-          (do (Pointer.set! node-val u fresh) (set! u (Pointer.get ns-use-next u)))))))
+        ())))
```

## names: a local hides a macro

```diff
-                                 (< (ns-bound-at h) 0)))
-                    (ns-head h (line-of n))
+                                 true))
+                    (ns-head h (line-of n))
```

## names: each expansion its own

```diff
-          (do (Pointer.set! node-mark c (+ mx-serial 1))
-              (Pointer.set! node-line c mx-line)))
+          (do (Pointer.set! node-mark c 2)
+              (Pointer.set! node-line c mx-line)))
```

## names: the caller's are the caller's

```diff
-              (when (= (Pointer.get node-ctx c) 0) (Pointer.set! node-ctx c cur-ctx))
-              (or (= k k-ref) (= k k-copy)) (Pointer.set! node-val c (mx-copy (value n) line))
+              ()
+              (or (= k k-ref) (= k k-copy)) (Pointer.set! node-val c (mx-copy (value n) line))
```

## names: a macro's can be where it ends up

```diff
-          (ns-resolve-in s cur-ctx types line 1)
-          r)))))
+          r
+          r)))))
```

## names: the caller's cannot

```diff
-                 (and (> mark 0) (not (ns-defined s types))))
+                 (and true (not (ns-defined s types))))
```

## names: nor what a macro's maker was given

```diff
-                 (and (> mark 0) (not (ns-defined s types))))
+                 (and (/= mark 0) (not (ns-defined s types))))
```

## names: what a macro defined is its own first

```diff
-    (if (>= own 0)
-      own
+    (if false
+      own
```

## names: what another defined is not

```diff
-      (if (and (>= by 0) (= (Pointer.get ns-def-mark by) mark)) q -1))
+      (if (>= by 0) q -1))
```

## names: nor what the program defined

```diff
-  (if (and (and (> mark 1) (Pointer.get ns-made-by (mod mark 4096)))
+  (if (and (and true true)
```

## names: a type a macro defined provides its own

```diff
-                   types -1
-                   (ns-member-of q))]
+                   -1)]
```

## names: built-in types

```diff
-        (and types (ns-is-type-word s)) s
```

## names: symbols without macros

```diff
-      (text-end)
-      (read-top)))
+      (text-end)
+      (intern-keywords)
+      (read-top)))
```

## use: not asked of a type

```diff
-                                (if ns-quiet
-                                  (set! ns-hushed true)
-                                  (die-sym line "ambiguous, in more than one used module" s)))
+                                (die-sym line "ambiguous, in more than one used module" s))
```

## use: module from the inside out

```diff
-    (do (while (and (> len 0) (< found 0))
-          (let [before sym-count text (text-begin)]
+    (do (while false
+          (let [before sym-count text (text-begin)]
```

## use: an empty module

```diff
-              (ns-note-module (Pointer.get sym-off q) (Pointer.get sym-len q))
```

## names: local ends with its form

```diff
-              (ns-walk-all head))
-        (set! bound-count depth))))
+              (ns-walk-all head)))))
```

## names: a type where a type goes

```diff
-      (and (not types)
-           (or (or (Pointer.get ns-value q)
+      (and true
+           (or (or (Pointer.get ns-value q)
```

## names: what a type has

```diff
-      (if (ns-has-member (Pointer.get ns-typeform t) (+ off (+ dot 1))
-                         (- (Pointer.get sym-len q) (+ dot 1)))
-        t
-        -1)
+      t
```

## names: register keeps the C name

```diff
-        (when (and (node-is (value f) "register") (/= q (value name))) (ns-keep-link f name))
```

## macro: names of its module

```diff
-                    (mx-stamp (next params) c own other))))))))
+                    ())))))))
```

## macro: what its maker was given is not its own

```diff
-    (do (cond (= mark own)
-              (do (Pointer.set! node-mark n 1)
+    (do (cond true
+              (do (Pointer.set! node-mark n 1)
```

## macro: nor a local where it is called

```diff
-              (= mark 0) (Pointer.set! node-mark n other)
```

## macro: its parameters are its maker's or its caller's

```diff
-                    (mx-stamp params c own other)
```

## macro: a name in it is its writer's

```diff
-                    (not (and (= (Pointer.get dy-sym i) s) (= (Pointer.get dy-mark i) mark))))
+                    (/= (Pointer.get dy-sym i) s))
```

## macro: a function of the compiler keeps its name

```diff
-              (when (and (node-is (value f) "defndynamic") (/= (dy-classify word) d-call))
-                (die-sym (line-of f) "already defined" q))
```

## macro: x# is new

```diff
-        (when (and (> len 1) (= (Pointer.get src (+ (Pointer.get sym-off s) (- len 1))) \#))
+        (when false
```

## macro: too many arguments

```diff
-        (when (< i argc) (die-sym line "wrong number of arguments" who)))))
+        ())))
```

## macro: name is free

```diff
-          (do (when (or (or (/= (ns-classify q) f-call) (ns-is-top word))
+          (do (when (or (or false false)
```

## macro: no top-level word in a module

```diff
-          (do (when (or (or (/= (ns-classify q) f-call) (ns-is-top word))
+          (do (when (or (or (/= (ns-classify q) f-call) (ns-is-top q))
```

## macro: not also a function

```diff
-    (do (when (/= (Pointer.get ns-macro q) 0) (die-sym (line-of f) "already defined" q))
+    (do
```

## macro: defndynamic sees its own

```diff
-            (set! dy-base saved-count)
```

## macro: division by zero

```diff
-        (= b 0) (do (dy-bad n) n)
```

## macro: template depth

```diff
-    (do (set! dy-depth (+ dy-depth 1))
-        (when (> dy-depth max-dy-depth) (die (line-of t) "nested too deeply"))
+    (do (set! dy-depth (+ dy-depth 0))
+        (when (> dy-depth max-dy-depth) (die (line-of t) "nested too deeply"))
```

## macro: depth of what it builds

```diff
-      (when (> mx-depth max-nesting) (die (line-of n) "nested too deeply"))
+      ()
```

## macro: one list is equal to itself

```diff
-                    (= (value a) (value b)) true
```

## macro: and wants two Bools

```diff
-              (dy-bool (if (dy-truth n (dy-eval a)) (dy-truth n (dy-eval (next a))) false)))
+              (if (dy-truth n (dy-eval a)) (dy-eval (next a)) (dy-bool false)))
```

## macro: or wants two Bools

```diff
-              (dy-bool (if (dy-truth n (dy-eval a)) true (dy-truth n (dy-eval (next a))))))
+              (if (dy-truth n (dy-eval a)) (dy-bool true) (dy-eval (next a))))
```

## macro: cond has a default

```diff
-    (do (when (= (mod (chain-len a) 2) 0) (die (line-of n) "cond needs a default"))
+    (do (when (= a 0) (die (line-of n) "cond needs a default"))
```

## macro: numbers that can be written

```diff
-  (do (when (or (> v 999999999999999999) (< v -999999999999999999)) (dy-bad n))
+  (do
```

## macro: product that fits

```diff
-        (do (when (and (/= a 0) (/= (/ (* a b) a) b)) (dy-bad n))
-            (dy-result n (* a b)))
+        (dy-result n (* a b))
```

## macro: splice only in a list

```diff
-          (dy-tagged t s-splice) (do (dy-bad t) t)
```

## macro: note for any name

```diff
-  (when (>= mx-name 0)
+  (when (> mx-name 0)
```

## macro: error text as it reads

```diff
-      (emit-text (value x) (Pointer.get node-len x))
+      (emit-source (value x) (Pointer.get node-len x))
```

## macro: gensym is new

```diff
-                  (when (>= q before) (set! found q))))))
-        (Pointer.set! sym-serial found mx-serial)
+                  (set! found q)))))
+        (Pointer.set! sym-serial found mx-serial)
```

## macro: x# is not a name of the program

```diff
-                      (if (= (Pointer.get sym-serial q) mx-serial)
+                      (if true
```

## macro: its literals are on the line of the call

```diff
-              (Pointer.set! node-line c mx-line)))
-        (cond (= k k-sym)
+              ()))
+        (cond (= k k-sym)
```

## macro: in the value of a global

```diff
-              (do (mx-expand rest in-code)
-                  (when (and (= (kind rest) k-list)
+              (do
+                  (when (and (= (kind rest) k-list)
```

## macro: in the size of a static

```diff
-                          (when (/= (next t) 0) (mx-expand (next t) in-code))))))
+                          ()))))
```

## macro: static keeps its name

```diff
-(or (or (sym-is s "defmacro") (sym-is s "defndynamic")) (sym-is s "static"))
+(or (or (sym-is s "defmacro") (sym-is s "defndynamic")) false)
```

## names: numeric types are built in

```diff
-        (or (or (< t first-derived) (or (sym-is s "Int64") (sym-is s "UInt8")))
+        (or (or false (or (sym-is s "Int64") (sym-is s "UInt8")))
```

## names: cast takes a type

```diff
-              (or (= form f-the) (= form f-cast))
+              (= form f-the)
```

## macro: a number keeps its type

```diff
-        (Pointer.set! node-type c (Pointer.get node-type n)) ; of a number
```

## macro: numbers of two types differ

```diff
-                              (or (= k k-str) (= (Pointer.get node-type a) (Pointer.get node-type b))))
+                              true)
```

## macro: equal numbers are equal

```diff
-                    (or (= k k-str) (= k k-number))
+                    (= k k-str)
```

## macro: a number is written with its type

```diff
-              (text-cstr (Pointer.get num-suffix (Pointer.get node-type v))))
+              ())
```

## names: a parameter of a type is no type

```diff
-(ns-walk-deftype (if (= (kind name) k-list) name rest))
+(ns-walk-deftype rest)
```

