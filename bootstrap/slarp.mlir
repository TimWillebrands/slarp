func.func private @"read"(i64, !llvm.ptr, i64) -> i64
func.func private @"write"(i64, !llvm.ptr, i64) -> i64
func.func private @"exit"(i64) -> ()
llvm.mlir.global internal @"slarp.max-src"(4000000 : i64) : i64
llvm.mlir.global internal @"slarp.src"() : !llvm.array<4000001 x i8> {
  %z = llvm.mlir.zero : !llvm.array<4000001 x i8>
  llvm.return %z : !llvm.array<4000001 x i8>
}
llvm.mlir.global internal @"slarp.src-len"(0 : i64) : i64
llvm.mlir.global internal @"slarp.max-out"(16000000 : i64) : i64
llvm.mlir.global internal @"slarp.out"() : !llvm.array<16000000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<16000000 x i8>
  llvm.return %z : !llvm.array<16000000 x i8>
}
llvm.mlir.global internal @"slarp.out-len"(0 : i64) : i64
llvm.mlir.global internal @"slarp.body"() : !llvm.array<16000000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<16000000 x i8>
  llvm.return %z : !llvm.array<16000000 x i8>
}
llvm.mlir.global internal @"slarp.body-len"(0 : i64) : i64
llvm.mlir.global internal @"slarp.to-body"(0 : i1) : i1
llvm.mlir.global internal @"slarp.k-int"(1 : i64) : i64
llvm.mlir.global internal @"slarp.k-byte"(2 : i64) : i64
llvm.mlir.global internal @"slarp.k-str"(3 : i64) : i64
llvm.mlir.global internal @"slarp.k-sym"(4 : i64) : i64
llvm.mlir.global internal @"slarp.k-list"(5 : i64) : i64
llvm.mlir.global internal @"slarp.k-arr"(6 : i64) : i64
llvm.mlir.global internal @"slarp.k-ref"(7 : i64) : i64
llvm.mlir.global internal @"slarp.k-copy"(8 : i64) : i64
llvm.mlir.global internal @"slarp.max-nodes"(500000 : i64) : i64
llvm.mlir.global internal @"slarp.node-count"(1 : i64) : i64
llvm.mlir.global internal @"slarp.node-kind"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"slarp.node-val"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"slarp.node-len"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"slarp.node-next"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"slarp.node-line"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"slarp.g-none"(0 : i64) : i64
llvm.mlir.global internal @"slarp.g-fn"(1 : i64) : i64
llvm.mlir.global internal @"slarp.g-var"(2 : i64) : i64
llvm.mlir.global internal @"slarp.g-static"(3 : i64) : i64
llvm.mlir.global internal @"slarp.max-syms"(20000 : i64) : i64
llvm.mlir.global internal @"slarp.sym-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.sym-off"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-len"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-kind"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-type"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-link"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-defined"() : !llvm.array<20000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i1>
  llvm.return %z : !llvm.array<20000 x i1>
}
llvm.mlir.global internal @"slarp.sym-line"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-typedef"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.global-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.global-sym"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.max-env"(10000 : i64) : i64
llvm.mlir.global internal @"slarp.env-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.env-sym"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.env-val"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.env-type"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.env-slot"() : !llvm.array<10000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i1>
  llvm.return %z : !llvm.array<10000 x i1>
}
llvm.mlir.global internal @"slarp.env-mut"() : !llvm.array<10000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i1>
  llvm.return %z : !llvm.array<10000 x i1>
}
llvm.mlir.global internal @"slarp.env-moved"() : !llvm.array<10000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i1>
  llvm.return %z : !llvm.array<10000 x i1>
}
llvm.mlir.global internal @"slarp.env-lo"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.env-hi"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.no-lo"(1000000000 : i64) : i64
llvm.mlir.global internal @"slarp.max-snap"(1000000 : i64) : i64
llvm.mlir.global internal @"slarp.snap-top"(0 : i64) : i64
llvm.mlir.global internal @"slarp.snap"() : !llvm.array<1000000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i1>
  llvm.return %z : !llvm.array<1000000 x i1>
}
llvm.mlir.global internal @"slarp.arg-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.arg-val"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.t-unit"(0 : i64) : i64
llvm.mlir.global internal @"slarp.t-bool"(1 : i64) : i64
llvm.mlir.global internal @"slarp.t-byte"(2 : i64) : i64
llvm.mlir.global internal @"slarp.t-int"(3 : i64) : i64
llvm.mlir.global internal @"slarp.ty-ptr"(1 : i64) : i64
llvm.mlir.global internal @"slarp.ty-ref"(2 : i64) : i64
llvm.mlir.global internal @"slarp.ty-array"(3 : i64) : i64
llvm.mlir.global internal @"slarp.ty-fn"(4 : i64) : i64
llvm.mlir.global internal @"slarp.ty-struct"(5 : i64) : i64
llvm.mlir.global internal @"slarp.ty-sum"(6 : i64) : i64
llvm.mlir.global internal @"slarp.max-types"(10000 : i64) : i64
llvm.mlir.global internal @"slarp.type-count"(4 : i64) : i64
llvm.mlir.global internal @"slarp.type-kind"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-arg"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-managed"() : !llvm.array<10000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i1>
  llvm.return %z : !llvm.array<10000 x i1>
}
llvm.mlir.global internal @"slarp.type-overlaps"() : !llvm.array<10000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i1>
  llvm.return %z : !llvm.array<10000 x i1>
}
llvm.mlir.global internal @"slarp.type-done"() : !llvm.array<10000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i1>
  llvm.return %z : !llvm.array<10000 x i1>
}
llvm.mlir.global internal @"slarp.type-variant"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-variants"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-field"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-fields"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-param"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-params"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.max-params"(50000 : i64) : i64
llvm.mlir.global internal @"slarp.param-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.param-type"() : !llvm.array<50000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<50000 x i64>
  llvm.return %z : !llvm.array<50000 x i64>
}
llvm.mlir.global internal @"slarp.first-array-line"(0 : i64) : i64
llvm.mlir.global internal @"slarp.max-variants"(20000 : i64) : i64
llvm.mlir.global internal @"slarp.variant-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.variant-sym"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.variant-field"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.variant-fields"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.max-fields"(50000 : i64) : i64
llvm.mlir.global internal @"slarp.field-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.field-type"() : !llvm.array<50000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<50000 x i64>
  llvm.return %z : !llvm.array<50000 x i64>
}
llvm.mlir.global internal @"slarp.field-sym"() : !llvm.array<50000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<50000 x i64>
  llvm.return %z : !llvm.array<50000 x i64>
}
llvm.mlir.global internal @"slarp.max-vals"(1000000 : i64) : i64
llvm.mlir.global internal @"slarp.val-count"(1 : i64) : i64
llvm.mlir.global internal @"slarp.val-type"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.val-lo"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.val-hi"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.max-strs"(100000 : i64) : i64
llvm.mlir.global internal @"slarp.str-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.str-node"() : !llvm.array<100000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i64>
  llvm.return %z : !llvm.array<100000 x i64>
}
llvm.mlir.global internal @"slarp.pos"(0 : i64) : i64
llvm.mlir.global internal @"slarp.line"(1 : i64) : i64
llvm.mlir.global internal @"slarp.max-nesting"(1000 : i64) : i64
llvm.mlir.global internal @"slarp.nesting"(0 : i64) : i64
llvm.mlir.global internal @"slarp.type-size"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.type-align"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.max-lambdas"(10000 : i64) : i64
llvm.mlir.global internal @"slarp.lambda-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.lambda-node"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.lambda-type"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.lambda-name"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.lambda-cap"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.lambda-caps"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.lambda-names"(0 : i64) : i64
llvm.mlir.global internal @"slarp.max-caps"(50000 : i64) : i64
llvm.mlir.global internal @"slarp.cap-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.cap-sym"() : !llvm.array<50000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<50000 x i64>
  llvm.return %z : !llvm.array<50000 x i64>
}
llvm.mlir.global internal @"slarp.cap-type"() : !llvm.array<50000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<50000 x i64>
  llvm.return %z : !llvm.array<50000 x i64>
}
llvm.mlir.global internal @"slarp.cap-node"() : !llvm.array<50000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<50000 x i64>
  llvm.return %z : !llvm.array<50000 x i64>
}
llvm.mlir.global internal @"slarp.capture-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.first-capture-line"(0 : i64) : i64
llvm.mlir.global internal @"slarp.fn-values"(0 : i1) : i1
llvm.mlir.global internal @"slarp.sym-thunk"() : !llvm.array<20000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i1>
  llvm.return %z : !llvm.array<20000 x i1>
}
llvm.mlir.global internal @"slarp.inst-thunk"() : !llvm.array<20000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i1>
  llvm.return %z : !llvm.array<20000 x i1>
}
llvm.mlir.global internal @"slarp.scan-base"(0 : i64) : i64
llvm.mlir.global internal @"slarp.bound-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.bound-sym"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.node-type"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"slarp.tk-var"(100 : i64) : i64
llvm.mlir.global internal @"slarp.tk-gen"(101 : i64) : i64
llvm.mlir.global internal @"slarp.max-terms"(1000000 : i64) : i64
llvm.mlir.global internal @"slarp.tm-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.tm-kind"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.tm-a"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.tm-b"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.tm-n"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.tm-keep"(0 : i64) : i64
llvm.mlir.global internal @"slarp.tp-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.tp"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"slarp.max-scratch"(100000 : i64) : i64
llvm.mlir.global internal @"slarp.ts-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.ts"() : !llvm.array<100000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i64>
  llvm.return %z : !llvm.array<100000 x i64>
}
llvm.mlir.global internal @"slarp.max-fns"(20000 : i64) : i64
llvm.mlir.global internal @"slarp.fn-count"(1 : i64) : i64
llvm.mlir.global internal @"slarp.fn-sym"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-node"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-sigged"() : !llvm.array<20000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i1>
  llvm.return %z : !llvm.array<20000 x i1>
}
llvm.mlir.global internal @"slarp.fn-scheme"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-generic"() : !llvm.array<20000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i1>
  llvm.return %z : !llvm.array<20000 x i1>
}
llvm.mlir.global internal @"slarp.fn-state"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-index"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-low"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-vars"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-var-count"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-scc"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.fn-insts"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-fn"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-form"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.sym-owner"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.inf-fn"(0 : i64) : i64
llvm.mlir.global internal @"slarp.tj-next"(1 : i64) : i64
llvm.mlir.global internal @"slarp.tj-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.tj-stack"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.max-insts"(20000 : i64) : i64
llvm.mlir.global internal @"slarp.max-depth"(40 : i64) : i64
llvm.mlir.global internal @"slarp.inst-count"(1 : i64) : i64
llvm.mlir.global internal @"slarp.inst-fn"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.inst-type"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.inst-next"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.inst-line"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.inst-parent"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"slarp.cur-inst"(0 : i64) : i64
llvm.mlir.global internal @"slarp.max-ienv"(100000 : i64) : i64
llvm.mlir.global internal @"slarp.ienv-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.ienv-base"(0 : i64) : i64
llvm.mlir.global internal @"slarp.ienv-sym"() : !llvm.array<100000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i64>
  llvm.return %z : !llvm.array<100000 x i64>
}
llvm.mlir.global internal @"slarp.ienv-term"() : !llvm.array<100000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i64>
  llvm.return %z : !llvm.array<100000 x i64>
}
llvm.mlir.global internal @"slarp.max-scoped"(10000 : i64) : i64
llvm.mlir.global internal @"slarp.sv-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.sv-base"(0 : i64) : i64
llvm.mlir.global internal @"slarp.sv-perm"(0 : i64) : i64
llvm.mlir.global internal @"slarp.sv-sym"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.sv-term"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.sv-type"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.sig-mode"(0 : i1) : i1
llvm.mlir.global internal @"slarp.mp-start"(0 : i64) : i64
llvm.mlir.global internal @"slarp.mp-keep"(0 : i64) : i64
llvm.mlir.global internal @"slarp.mp-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.mp-gen"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.mp-term"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"slarp.gen-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.max-records"(100000 : i64) : i64
llvm.mlir.global internal @"slarp.rec-count"(0 : i64) : i64
llvm.mlir.global internal @"slarp.rec-node"() : !llvm.array<100000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i64>
  llvm.return %z : !llvm.array<100000 x i64>
}
llvm.mlir.global internal @"slarp.rec-term"() : !llvm.array<100000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i64>
  llvm.return %z : !llvm.array<100000 x i64>
}
llvm.mlir.global internal @"slarp.defer-errors"(0 : i1) : i1
llvm.mlir.global internal @"slarp.max-deferred"(100000 : i64) : i64
llvm.mlir.global internal @"slarp.deferred-len"(0 : i64) : i64
llvm.mlir.global internal @"slarp.deferred"() : !llvm.array<100000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i8>
  llvm.return %z : !llvm.array<100000 x i8>
}
llvm.mlir.global internal @"slarp.inf-line"(0 : i64) : i64
llvm.mlir.global internal @"slarp.max-work"(20000000 : i64) : i64
llvm.mlir.global internal @"slarp.work"(0 : i64) : i64
llvm.mlir.global internal @"slarp.inst-scc"(0 : i64) : i64
llvm.mlir.global internal @"slarp.f-call"(1 : i64) : i64
llvm.mlir.global internal @"slarp.f-member"(2 : i64) : i64
llvm.mlir.global internal @"slarp.f-do"(3 : i64) : i64
llvm.mlir.global internal @"slarp.f-cond"(4 : i64) : i64
llvm.mlir.global internal @"slarp.f-match"(5 : i64) : i64
llvm.mlir.global internal @"slarp.f-match-ref"(6 : i64) : i64
llvm.mlir.global internal @"slarp.f-true"(7 : i64) : i64
llvm.mlir.global internal @"slarp.f-false"(8 : i64) : i64
llvm.mlir.global internal @"slarp.f-not"(10 : i64) : i64
llvm.mlir.global internal @"slarp.f-to-int"(11 : i64) : i64
llvm.mlir.global internal @"slarp.f-to-byte"(12 : i64) : i64
llvm.mlir.global internal @"slarp.f-length"(13 : i64) : i64
llvm.mlir.global internal @"slarp.f-raw"(14 : i64) : i64
llvm.mlir.global internal @"slarp.f-let"(20 : i64) : i64
llvm.mlir.global internal @"slarp.f-loop"(21 : i64) : i64
llvm.mlir.global internal @"slarp.f-set"(22 : i64) : i64
llvm.mlir.global internal @"slarp.f-and-or"(23 : i64) : i64
llvm.mlir.global internal @"slarp.f-arith"(24 : i64) : i64
llvm.mlir.global internal @"slarp.f-compare"(25 : i64) : i64
llvm.mlir.global internal @"slarp.f-offset"(26 : i64) : i64
llvm.mlir.global internal @"slarp.f-pointer-get"(27 : i64) : i64
llvm.mlir.global internal @"slarp.f-the"(28 : i64) : i64
llvm.mlir.global internal @"slarp.f-nth"(29 : i64) : i64
llvm.mlir.global internal @"slarp.f-push-back"(30 : i64) : i64
llvm.mlir.global internal @"slarp.f-fn"(31 : i64) : i64
llvm.mlir.global internal @"slarp.f-if"(40 : i64) : i64
llvm.mlir.global internal @"slarp.f-pointer-set"(41 : i64) : i64
llvm.mlir.global internal @"slarp.f-aset"(42 : i64) : i64
llvm.mlir.global internal @"slarp.f-aset-ref"(43 : i64) : i64
llvm.mlir.global internal @"slarp.max-infer-depth"(20000 : i64) : i64
llvm.mlir.global internal @"slarp.infer-depth"(0 : i64) : i64
func.func private @"open"(!llvm.ptr, i64) -> i64
func.func private @"close"(i64) -> i64
func.func private @"getenv"(!llvm.ptr) -> !llvm.ptr
func.func private @"setenv"(!llvm.ptr, !llvm.ptr, i64) -> i64
llvm.mlir.global internal @"slarp.line-base"(10000000 : i64) : i64
llvm.mlir.global internal @"slarp.max-files"(1000 : i64) : i64
llvm.mlir.global internal @"slarp.file-count"(1 : i64) : i64
llvm.mlir.global internal @"slarp.file-path"() : !llvm.array<1000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000 x i64>
  llvm.return %z : !llvm.array<1000 x i64>
}
llvm.mlir.global internal @"slarp.file-path-len"() : !llvm.array<1000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000 x i64>
  llvm.return %z : !llvm.array<1000 x i64>
}
llvm.mlir.global internal @"slarp.src-end"(0 : i64) : i64
llvm.mlir.global internal @"slarp.top-first"(0 : i64) : i64
llvm.mlir.global internal @"slarp.top-last"(0 : i64) : i64
func.func private @"fork"() -> i64
func.func private @"execvp"(!llvm.ptr, !llvm.ptr) -> i64
func.func private @"waitpid"(i64, !llvm.ptr, i64) -> i64
func.func private @"alarm"(i64) -> i64
func.func private @"pipe"(!llvm.ptr) -> i64
func.func private @"dup2"(i64, i64) -> i64
func.func private @"creat"(!llvm.ptr, i64) -> i64
func.func private @"unsetenv"(!llvm.ptr) -> i64
func.func private @"_exit"(i64) -> ()
llvm.mlir.global internal @"slarp.cmd-text"() : !llvm.array<1000001 x i8> {
  %z = llvm.mlir.zero : !llvm.array<1000001 x i8>
  llvm.return %z : !llvm.array<1000001 x i8>
}
llvm.mlir.global internal @"slarp.cmd-len"(0 : i64) : i64
llvm.mlir.global internal @"slarp.cmd-argv"() : !llvm.array<10001 x !llvm.ptr> {
  %z = llvm.mlir.zero : !llvm.array<10001 x !llvm.ptr>
  llvm.return %z : !llvm.array<10001 x !llvm.ptr>
}
llvm.mlir.global internal @"slarp.cmd-argc"(0 : i64) : i64
llvm.mlir.global internal @"slarp.cmd-null"() : !llvm.array<1 x !llvm.ptr> {
  %z = llvm.mlir.zero : !llvm.array<1 x !llvm.ptr>
  llvm.return %z : !llvm.array<1 x !llvm.ptr>
}
llvm.mlir.global internal @"slarp.cmd-line"() : !llvm.array<1000100 x i8> {
  %z = llvm.mlir.zero : !llvm.array<1000100 x i8>
  llvm.return %z : !llvm.array<1000100 x i8>
}
llvm.mlir.global internal @"slarp.cmd-timeout"(0 : i64) : i64
llvm.mlir.global internal @"slarp.cmd-status"() : !llvm.array<8 x i8> {
  %z = llvm.mlir.zero : !llvm.array<8 x i8>
  llvm.return %z : !llvm.array<8 x i8>
}
llvm.mlir.global internal @"slarp.cmd-code"(0 : i64) : i64
llvm.mlir.global internal @"slarp.pipe-fds"() : !llvm.array<8 x i8> {
  %z = llvm.mlir.zero : !llvm.array<8 x i8>
  llvm.return %z : !llvm.array<8 x i8>
}
llvm.mlir.global internal @"slarp.pipe-in"(0 : i64) : i64
llvm.mlir.global internal @"slarp.pipe-out"(0 : i64) : i64
func.func private @"mkstemp"(!llvm.ptr) -> i64
func.func private @"unlink"(!llvm.ptr) -> i64
func.func private @"lseek"(i64, i64, i64) -> i64
func.func private @"access"(!llvm.ptr, i64) -> i64
func.func private @"realpath"(!llvm.ptr, !llvm.ptr) -> !llvm.ptr
llvm.mlir.global internal @"slarp.temp-path"() : !llvm.array<5000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<5000 x i8>
  llvm.return %z : !llvm.array<5000 x i8>
}
llvm.mlir.global internal @"slarp.self-path"() : !llvm.array<5000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<5000 x i8>
  llvm.return %z : !llvm.array<5000 x i8>
}
llvm.mlir.global internal @"slarp.std-path"() : !llvm.array<5000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<5000 x i8>
  llvm.return %z : !llvm.array<5000 x i8>
}
llvm.mlir.global internal @"slarp.out-path"() : !llvm.array<5000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<5000 x i8>
  llvm.return %z : !llvm.array<5000 x i8>
}
llvm.mlir.global internal @"slarp.digit"() : !llvm.array<2 x i8> {
  %z = llvm.mlir.zero : !llvm.array<2 x i8>
  llvm.return %z : !llvm.array<2 x i8>
}
func.func private @"slarp.str-len"(%v1: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.getelementptr %v1[%v4] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v6 = llvm.load %v5 : !llvm.ptr -> i8
  %v7 = arith.constant 0 : i64
  %v8 = arith.trunci %v7 : i64 to i8
  %v9 = arith.cmpi ne, %v6, %v8 : i8
  scf.condition(%v9)
  } do {
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = arith.constant 1 : i64
  %v12 = arith.addi %v10, %v11 : i64
  llvm.store %v12, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.fatal"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 2 : i64
  %v3 = func.call @"slarp.str-len"(%v1) : (!llvm.ptr) -> i64
  %v4 = func.call @"write"(%v2, %v1, %v3) : (i64, !llvm.ptr, i64) -> i64
  %v5 = arith.constant 1 : i64
  func.call @"exit"(%v5) : (i64) -> ()
  func.return
}
func.func private @"slarp.check-room"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = arith.cmpi sge, %v1, %v2 : i64
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @".str0" : !llvm.ptr
  func.call @"slarp.fatal"(%v4) : (!llvm.ptr) -> ()
  }
  func.return
}
func.func private @"slarp.put"(%v1: i8) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i1
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.max-out" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v5, %v7) : (i64, i64) -> ()
  %v8 = llvm.mlir.addressof @"slarp.body" : !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v8[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  llvm.store %v1, %v11 : i8, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.constant 1 : i64
  %v15 = arith.addi %v13, %v14 : i64
  %v16 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.mlir.addressof @"slarp.out-len" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.max-out" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v18, %v20) : (i64, i64) -> ()
  %v21 = llvm.mlir.addressof @"slarp.out" : !llvm.ptr
  %v22 = llvm.mlir.addressof @"slarp.out-len" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.getelementptr %v21[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  llvm.store %v1, %v24 : i8, !llvm.ptr
  %v25 = llvm.mlir.addressof @"slarp.out-len" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 1 : i64
  %v28 = arith.addi %v26, %v27 : i64
  %v29 = llvm.mlir.addressof @"slarp.out-len" : !llvm.ptr
  llvm.store %v28, %v29 : i64, !llvm.ptr
  }
  func.return
}
func.func private @"slarp.emit"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.getelementptr %v1[%v4] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v6 = llvm.load %v5 : !llvm.ptr -> i8
  %v7 = arith.constant 0 : i64
  %v8 = arith.trunci %v7 : i64 to i8
  %v9 = arith.cmpi ne, %v6, %v8 : i8
  scf.condition(%v9)
  } do {
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v1[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v12 = llvm.load %v11 : !llvm.ptr -> i8
  func.call @"slarp.put"(%v12) : (i8) -> ()
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = arith.constant 1 : i64
  %v15 = arith.addi %v13, %v14 : i64
  llvm.store %v15, %v3 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.emit-int"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 0 : i64
  %v3 = arith.cmpi slt, %v1, %v2 : i64
  scf.if %v3 {
  %v4 = arith.constant 45 : i8
  func.call @"slarp.put"(%v4) : (i8) -> ()
  %v5 = arith.constant 0 : i64
  %v6 = arith.subi %v5, %v1 : i64
  func.call @"slarp.emit-int"(%v6) : (i64) -> ()
  } else {
  %v7 = arith.constant 10 : i64
  %v8 = arith.cmpi slt, %v1, %v7 : i64
  scf.if %v8 {
  %v9 = arith.constant 48 : i64
  %v10 = arith.addi %v1, %v9 : i64
  %v11 = arith.trunci %v10 : i64 to i8
  func.call @"slarp.put"(%v11) : (i8) -> ()
  } else {
  %v12 = arith.constant 10 : i64
  %v13 = arith.divsi %v1, %v12 : i64
  func.call @"slarp.emit-int"(%v13) : (i64) -> ()
  %v14 = arith.constant 10 : i64
  %v15 = arith.remsi %v1, %v14 : i64
  func.call @"slarp.emit-int"(%v15) : (i64) -> ()
  }
  }
  func.return
}
func.func private @"slarp.emit-source"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v5, %v2 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.addi %v1, %v8 : i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  func.call @"slarp.put"(%v11) : (i8) -> ()
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = arith.constant 1 : i64
  %v14 = arith.addi %v12, %v13 : i64
  llvm.store %v14, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.emit-sym"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.emit-source"(%v4, %v7) : (i64, i64) -> ()
  func.return
}
func.func private @"slarp.write-all"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = arith.constant 0 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  scf.while : () -> () {
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi slt, %v6, %v3 : i64
  scf.condition(%v7)
  } do {
  %v8 = llvm.load %v5 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v2[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  %v11 = arith.subi %v3, %v10 : i64
  %v12 = func.call @"write"(%v1, %v9, %v11) : (i64, !llvm.ptr, i64) -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi sle, %v14, %v15 : i64
  scf.if %v16 {
  %v17 = arith.constant 1 : i64
  func.call @"exit"(%v17) : (i64) -> ()
  } else {
  %v18 = llvm.load %v5 : !llvm.ptr -> i64
  %v19 = llvm.load %v13 : !llvm.ptr -> i64
  %v20 = arith.addi %v18, %v19 : i64
  llvm.store %v20, %v5 : i64, !llvm.ptr
  }
  scf.yield
  }
  func.return
}
func.func private @"slarp.emit-line"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.line-base" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.divsi %v1, %v3 : i64
  func.call @"slarp.emit-file"(%v4) : (i64) -> ()
  %v5 = llvm.mlir.addressof @".str1" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  %v6 = llvm.mlir.addressof @"slarp.line-base" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.remsi %v1, %v7 : i64
  func.call @"slarp.emit-int"(%v8) : (i64) -> ()
  func.return
}
func.func private @"slarp.error-begin"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 1 : i1
  %v3 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v2, %v3 : i1, !llvm.ptr
  %v4 = arith.constant 0 : i64
  %v5 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str2" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-line"(%v1) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str3" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.error-end"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.emit-instance-note"() : () -> ()
  %v1 = arith.constant 10 : i8
  func.call @"slarp.put"(%v1) : (i8) -> ()
  %v2 = arith.constant 2 : i64
  %v3 = llvm.mlir.addressof @"slarp.body" : !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.write-all"(%v2, %v3, %v5) : (i64, !llvm.ptr, i64) -> ()
  %v6 = arith.constant 1 : i64
  func.call @"exit"(%v6) : (i64) -> ()
  func.return
}
func.func private @"slarp.die"(%v1: i64, %v2: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.error-begin"(%v1) : (i64) -> ()
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"slarp.error-end"() : () -> ()
  func.return
}
func.func private @"slarp.die-sym"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.error-begin"(%v1) : (i64) -> ()
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  %v4 = llvm.mlir.addressof @".str4" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-sym"(%v3) : (i64) -> ()
  func.call @"slarp.error-end"() : () -> ()
  func.return
}
func.func private @"slarp.kind"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.node-kind" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.value"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.node-val" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.next"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.node-next" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.line-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.node-line" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.new-node"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.node-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.max-nodes" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v7, %v9) : (i64, i64) -> ()
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  %v11 = arith.constant 1 : i64
  %v12 = arith.addi %v10, %v11 : i64
  %v13 = llvm.mlir.addressof @"slarp.node-count" : !llvm.ptr
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.node-kind" : !llvm.ptr
  %v15 = llvm.load %v6 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v16 : i64, !llvm.ptr
  %v17 = llvm.mlir.addressof @"slarp.node-val" : !llvm.ptr
  %v18 = llvm.load %v6 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v19 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.node-line" : !llvm.ptr
  %v21 = llvm.load %v6 : !llvm.ptr -> i64
  %v22 = llvm.getelementptr %v20[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v22 : i64, !llvm.ptr
  %v23 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v23 : i64
}
func.func private @"slarp.chain-len"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v2 : !llvm.ptr -> i64
  %v6 = arith.constant 0 : i64
  %v7 = arith.cmpi ne, %v5, %v6 : i64
  scf.condition(%v7)
  } do {
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.constant 1 : i64
  %v10 = arith.addi %v8, %v9 : i64
  llvm.store %v10, %v4 : i64, !llvm.ptr
  %v11 = llvm.load %v2 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.next"(%v11) : (i64) -> i64
  llvm.store %v12, %v2 : i64, !llvm.ptr
  scf.yield
  }
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.same-bytes"(%v1: !llvm.ptr, %v2: !llvm.ptr, %v3: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = arith.constant 0 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  scf.while : () -> () {
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi slt, %v6, %v3 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = llvm.load %v5 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v1[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v2[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v14 = llvm.load %v13 : !llvm.ptr -> i8
  %v15 = arith.cmpi eq, %v11, %v14 : i8
  llvm.store %v15, %v8 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v8 : !llvm.ptr -> i1
  scf.condition(%v16)
  } do {
  %v17 = llvm.load %v5 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = arith.addi %v17, %v18 : i64
  llvm.store %v19, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v20 = llvm.load %v5 : !llvm.ptr -> i64
  %v21 = arith.cmpi eq, %v20, %v3 : i64
  func.return %v21 : i1
}
func.func private @"slarp.intern"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.sym-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v10[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v2, %v13 : i64
  llvm.store %v14, %v15 : i1, !llvm.ptr
  scf.if %v14 {
  %v16 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v17 = llvm.getelementptr %v16[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v18 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v20 = llvm.load %v4 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v18[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v24 = func.call @"slarp.same-bytes"(%v17, %v23, %v2) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v24, %v15 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v15 : !llvm.ptr -> i1
  %v26 = arith.constant 1 : i1
  %v27 = arith.xori %v25, %v26 : i1
  llvm.store %v27, %v9 : i1, !llvm.ptr
  }
  %v28 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v28)
  } do {
  %v29 = llvm.load %v4 : !llvm.ptr -> i64
  %v30 = arith.constant 1 : i64
  %v31 = arith.addi %v29, %v30 : i64
  llvm.store %v31, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v32 = llvm.load %v4 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.sym-count" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi eq, %v32, %v34 : i64
  scf.if %v35 {
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = llvm.mlir.addressof @"slarp.max-syms" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v36, %v38) : (i64, i64) -> ()
  %v39 = llvm.load %v4 : !llvm.ptr -> i64
  %v40 = arith.constant 1 : i64
  %v41 = arith.addi %v39, %v40 : i64
  %v42 = llvm.mlir.addressof @"slarp.sym-count" : !llvm.ptr
  llvm.store %v41, %v42 : i64, !llvm.ptr
  %v43 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v44 = llvm.load %v4 : !llvm.ptr -> i64
  %v45 = llvm.getelementptr %v43[%v44] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v45 : i64, !llvm.ptr
  %v46 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v47 = llvm.load %v4 : !llvm.ptr -> i64
  %v48 = llvm.getelementptr %v46[%v47] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v48 : i64, !llvm.ptr
  }
  %v49 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v49 : i64
}
func.func private @"slarp.source-is"(%v1: i64, %v2: i64, %v3: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.str-len"(%v3) : (!llvm.ptr) -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  scf.if %v5 {
  %v7 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v9 = func.call @"slarp.same-bytes"(%v8, %v3, %v2) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v9, %v6 : i1, !llvm.ptr
  }
  %v10 = llvm.load %v6 : !llvm.ptr -> i1
  func.return %v10 : i1
}
func.func private @"slarp.sym-is"(%v1: i64, %v2: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = func.call @"slarp.source-is"(%v5, %v8, %v2) : (i64, i64, !llvm.ptr) -> i1
  func.return %v9 : i1
}
func.func private @"slarp.node-is"(%v1: i64, %v2: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi eq, %v3, %v5 : i64
  llvm.store %v6, %v7 : i1, !llvm.ptr
  scf.if %v6 {
  %v8 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v9 = func.call @"slarp.sym-is"(%v8, %v2) : (i64, !llvm.ptr) -> i1
  llvm.store %v9, %v7 : i1, !llvm.ptr
  }
  %v10 = llvm.load %v7 : !llvm.ptr -> i1
  func.return %v10 : i1
}
func.func private @"slarp.form-is"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v5 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v10 = func.call @"slarp.chain-len"(%v9) : (i64) -> i64
  %v11 = arith.cmpi eq, %v10, %v3 : i64
  llvm.store %v11, %v12 : i1, !llvm.ptr
  scf.if %v11 {
  %v13 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v14 = func.call @"slarp.node-is"(%v13, %v2) : (i64, !llvm.ptr) -> i1
  llvm.store %v14, %v12 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v12 : !llvm.ptr -> i1
  llvm.store %v15, %v8 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v8 : !llvm.ptr -> i1
  func.return %v16 : i1
}
func.func private @"slarp.peek"() -> i8 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.getelementptr %v1[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v5 = llvm.load %v4 : !llvm.ptr -> i8
  func.return %v5 : i8
}
func.func private @"slarp.at-end"() -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.src-end" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi sge, %v2, %v4 : i64
  func.return %v5 : i1
}
func.func private @"slarp.advance"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = func.call @"slarp.peek"() : () -> i8
  %v2 = arith.constant 10 : i8
  %v3 = arith.cmpi eq, %v1, %v2 : i8
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.constant 1 : i64
  %v7 = arith.addi %v5, %v6 : i64
  %v8 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  llvm.store %v7, %v8 : i64, !llvm.ptr
  }
  %v9 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 1 : i64
  %v12 = arith.addi %v10, %v11 : i64
  %v13 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  llvm.store %v12, %v13 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.is-space"(%v1: i8) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = arith.constant 32 : i8
  %v3 = arith.cmpi eq, %v1, %v2 : i8
  llvm.store %v3, %v4 : i1, !llvm.ptr
  %v5 = arith.constant 1 : i1
  %v6 = arith.xori %v3, %v5 : i1
  scf.if %v6 {
  %v7 = arith.constant 10 : i8
  %v8 = arith.cmpi eq, %v1, %v7 : i8
  llvm.store %v8, %v4 : i1, !llvm.ptr
  }
  %v9 = llvm.load %v4 : !llvm.ptr -> i1
  llvm.store %v9, %v10 : i1, !llvm.ptr
  %v11 = arith.constant 1 : i1
  %v12 = arith.xori %v9, %v11 : i1
  scf.if %v12 {
  %v13 = arith.constant 9 : i8
  %v14 = arith.cmpi eq, %v1, %v13 : i8
  llvm.store %v14, %v15 : i1, !llvm.ptr
  %v16 = arith.constant 1 : i1
  %v17 = arith.xori %v14, %v16 : i1
  scf.if %v17 {
  %v18 = arith.constant 13 : i8
  %v19 = arith.cmpi eq, %v1, %v18 : i8
  llvm.store %v19, %v15 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v15 : !llvm.ptr -> i1
  llvm.store %v20, %v10 : i1, !llvm.ptr
  }
  %v21 = llvm.load %v10 : !llvm.ptr -> i1
  func.return %v21 : i1
}
func.func private @"slarp.is-digit"(%v1: i8) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = arith.constant 48 : i8
  %v3 = arith.cmpi uge, %v1, %v2 : i8
  llvm.store %v3, %v4 : i1, !llvm.ptr
  scf.if %v3 {
  %v5 = arith.constant 57 : i8
  %v6 = arith.cmpi ule, %v1, %v5 : i8
  llvm.store %v6, %v4 : i1, !llvm.ptr
  }
  %v7 = llvm.load %v4 : !llvm.ptr -> i1
  func.return %v7 : i1
}
func.func private @"slarp.is-alpha"(%v1: i8) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = arith.constant 97 : i8
  %v3 = arith.cmpi uge, %v1, %v2 : i8
  llvm.store %v3, %v4 : i1, !llvm.ptr
  scf.if %v3 {
  %v5 = arith.constant 122 : i8
  %v6 = arith.cmpi ule, %v1, %v5 : i8
  llvm.store %v6, %v4 : i1, !llvm.ptr
  }
  %v7 = llvm.load %v4 : !llvm.ptr -> i1
  llvm.store %v7, %v8 : i1, !llvm.ptr
  %v9 = arith.constant 1 : i1
  %v10 = arith.xori %v7, %v9 : i1
  scf.if %v10 {
  %v11 = arith.constant 65 : i8
  %v12 = arith.cmpi uge, %v1, %v11 : i8
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = arith.constant 90 : i8
  %v15 = arith.cmpi ule, %v1, %v14 : i8
  llvm.store %v15, %v13 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v13 : !llvm.ptr -> i1
  llvm.store %v16, %v8 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v8 : !llvm.ptr -> i1
  func.return %v17 : i1
}
func.func private @"slarp.is-delimiter"(%v1: i8) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.is-space"(%v1) : (i8) -> i1
  llvm.store %v2, %v3 : i1, !llvm.ptr
  %v4 = arith.constant 1 : i1
  %v5 = arith.xori %v2, %v4 : i1
  scf.if %v5 {
  %v6 = arith.constant 59 : i8
  %v7 = arith.cmpi eq, %v1, %v6 : i8
  llvm.store %v7, %v8 : i1, !llvm.ptr
  %v9 = arith.constant 1 : i1
  %v10 = arith.xori %v7, %v9 : i1
  scf.if %v10 {
  %v11 = arith.constant 34 : i8
  %v12 = arith.cmpi eq, %v1, %v11 : i8
  llvm.store %v12, %v8 : i1, !llvm.ptr
  }
  %v13 = llvm.load %v8 : !llvm.ptr -> i1
  llvm.store %v13, %v3 : i1, !llvm.ptr
  }
  %v14 = llvm.load %v3 : !llvm.ptr -> i1
  llvm.store %v14, %v15 : i1, !llvm.ptr
  %v16 = arith.constant 1 : i1
  %v17 = arith.xori %v14, %v16 : i1
  scf.if %v17 {
  %v18 = arith.constant 40 : i8
  %v19 = arith.cmpi eq, %v1, %v18 : i8
  llvm.store %v19, %v20 : i1, !llvm.ptr
  %v21 = arith.constant 1 : i1
  %v22 = arith.xori %v19, %v21 : i1
  scf.if %v22 {
  %v23 = arith.constant 41 : i8
  %v24 = arith.cmpi eq, %v1, %v23 : i8
  llvm.store %v24, %v20 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v20 : !llvm.ptr -> i1
  llvm.store %v25, %v26 : i1, !llvm.ptr
  %v27 = arith.constant 1 : i1
  %v28 = arith.xori %v25, %v27 : i1
  scf.if %v28 {
  %v29 = arith.constant 91 : i8
  %v30 = arith.cmpi eq, %v1, %v29 : i8
  llvm.store %v30, %v31 : i1, !llvm.ptr
  %v32 = arith.constant 1 : i1
  %v33 = arith.xori %v30, %v32 : i1
  scf.if %v33 {
  %v34 = arith.constant 93 : i8
  %v35 = arith.cmpi eq, %v1, %v34 : i8
  llvm.store %v35, %v31 : i1, !llvm.ptr
  }
  %v36 = llvm.load %v31 : !llvm.ptr -> i1
  llvm.store %v36, %v37 : i1, !llvm.ptr
  %v38 = arith.constant 1 : i1
  %v39 = arith.xori %v36, %v38 : i1
  scf.if %v39 {
  %v40 = arith.constant 0 : i64
  %v41 = arith.trunci %v40 : i64 to i8
  %v42 = arith.cmpi eq, %v1, %v41 : i8
  llvm.store %v42, %v37 : i1, !llvm.ptr
  }
  %v43 = llvm.load %v37 : !llvm.ptr -> i1
  llvm.store %v43, %v26 : i1, !llvm.ptr
  }
  %v44 = llvm.load %v26 : !llvm.ptr -> i1
  llvm.store %v44, %v15 : i1, !llvm.ptr
  }
  %v45 = llvm.load %v15 : !llvm.ptr -> i1
  func.return %v45 : i1
}
func.func private @"slarp.skip-blank"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  scf.while : () -> () {
  %v1 = func.call @"slarp.peek"() : () -> i8
  %v2 = func.call @"slarp.is-space"(%v1) : (i8) -> i1
  llvm.store %v2, %v3 : i1, !llvm.ptr
  %v4 = arith.constant 1 : i1
  %v5 = arith.xori %v2, %v4 : i1
  scf.if %v5 {
  %v6 = func.call @"slarp.peek"() : () -> i8
  %v7 = arith.constant 59 : i8
  %v8 = arith.cmpi eq, %v6, %v7 : i8
  llvm.store %v8, %v3 : i1, !llvm.ptr
  }
  %v9 = llvm.load %v3 : !llvm.ptr -> i1
  scf.condition(%v9)
  } do {
  %v10 = func.call @"slarp.peek"() : () -> i8
  %v11 = arith.constant 59 : i8
  %v12 = arith.cmpi eq, %v10, %v11 : i8
  scf.if %v12 {
  scf.while : () -> () {
  %v13 = func.call @"slarp.at-end"() : () -> i1
  %v14 = arith.constant 1 : i1
  %v15 = arith.xori %v13, %v14 : i1
  llvm.store %v15, %v16 : i1, !llvm.ptr
  scf.if %v15 {
  %v17 = func.call @"slarp.peek"() : () -> i8
  %v18 = arith.constant 10 : i8
  %v19 = arith.cmpi ne, %v17, %v18 : i8
  llvm.store %v19, %v16 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v16 : !llvm.ptr -> i1
  scf.condition(%v20)
  } do {
  func.call @"slarp.advance"() : () -> ()
  scf.yield
  }
  } else {
  func.call @"slarp.advance"() : () -> ()
  }
  scf.yield
  }
  func.return
}
func.func private @"slarp.read-seq"(%v1: i64, %v2: i8) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.new-node"(%v1, %v3, %v5) : (i64, i64, i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  func.call @"slarp.advance"() : () -> ()
  func.call @"slarp.skip-blank"() : () -> ()
  scf.while : () -> () {
  %v10 = func.call @"slarp.peek"() : () -> i8
  %v11 = arith.cmpi ne, %v10, %v2 : i8
  scf.condition(%v11)
  } do {
  %v12 = func.call @"slarp.at-end"() : () -> i1
  scf.if %v12 {
  %v13 = llvm.load %v7 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.line-of"(%v13) : (i64) -> i64
  %v15 = llvm.mlir.addressof @".str5" : !llvm.ptr
  func.call @"slarp.die"(%v14, %v15) : (i64, !llvm.ptr) -> ()
  }
  %v16 = func.call @"slarp.read-form"() : () -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = llvm.load %v9 : !llvm.ptr -> i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi eq, %v18, %v19 : i64
  scf.if %v20 {
  %v21 = llvm.mlir.addressof @"slarp.node-val" : !llvm.ptr
  %v22 = llvm.load %v7 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v24, %v23 : i64, !llvm.ptr
  } else {
  %v25 = llvm.mlir.addressof @"slarp.node-next" : !llvm.ptr
  %v26 = llvm.load %v9 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v28, %v27 : i64, !llvm.ptr
  }
  %v29 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v29, %v9 : i64, !llvm.ptr
  func.call @"slarp.skip-blank"() : () -> ()
  scf.yield
  }
  func.call @"slarp.advance"() : () -> ()
  %v30 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v30 : i64
}
func.func private @"slarp.read-string"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.k-str" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 1 : i64
  %v6 = arith.addi %v4, %v5 : i64
  %v7 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = func.call @"slarp.new-node"(%v2, %v6, %v8) : (i64, i64, i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  func.call @"slarp.advance"() : () -> ()
  scf.while : () -> () {
  %v11 = func.call @"slarp.peek"() : () -> i8
  %v12 = arith.constant 34 : i8
  %v13 = arith.cmpi ne, %v11, %v12 : i8
  scf.condition(%v13)
  } do {
  %v14 = func.call @"slarp.peek"() : () -> i8
  %v15 = arith.constant 92 : i8
  %v16 = arith.cmpi eq, %v14, %v15 : i8
  scf.if %v16 {
  func.call @"slarp.advance"() : () -> ()
  }
  %v17 = func.call @"slarp.at-end"() : () -> i1
  scf.if %v17 {
  %v18 = llvm.load %v10 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.line-of"(%v18) : (i64) -> i64
  %v20 = llvm.mlir.addressof @".str6" : !llvm.ptr
  func.call @"slarp.die"(%v19, %v20) : (i64, !llvm.ptr) -> ()
  }
  func.call @"slarp.advance"() : () -> ()
  scf.yield
  }
  %v21 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v22 = llvm.load %v10 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = llvm.load %v10 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.value"(%v26) : (i64) -> i64
  %v28 = arith.subi %v25, %v27 : i64
  llvm.store %v28, %v23 : i64, !llvm.ptr
  func.call @"slarp.advance"() : () -> ()
  %v29 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v29 : i64
}
func.func private @"slarp.char-named"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 1 : i64
  %v4 = arith.cmpi eq, %v2, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v7 = llvm.load %v6 : !llvm.ptr -> i8
  %v8 = arith.extui %v7 : i8 to i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = llvm.mlir.addressof @".str7" : !llvm.ptr
  %v11 = func.call @"slarp.source-is"(%v1, %v2, %v10) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v11 {
  %v12 = arith.constant 32 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = llvm.mlir.addressof @".str8" : !llvm.ptr
  %v15 = func.call @"slarp.source-is"(%v1, %v2, %v14) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v15 {
  %v16 = arith.constant 10 : i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = llvm.mlir.addressof @".str9" : !llvm.ptr
  %v19 = func.call @"slarp.source-is"(%v1, %v2, %v18) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v19 {
  %v20 = arith.constant 9 : i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @".str10" : !llvm.ptr
  %v23 = func.call @"slarp.source-is"(%v1, %v2, %v22) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v23 {
  %v24 = arith.constant 13 : i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  } else {
  %v26 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @".str11" : !llvm.ptr
  func.call @"slarp.die"(%v27, %v28) : (i64, !llvm.ptr) -> ()
  %v29 = arith.constant 0 : i64
  llvm.store %v29, %v25 : i64, !llvm.ptr
  }
  %v30 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v30, %v21 : i64, !llvm.ptr
  }
  %v31 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v31, %v17 : i64, !llvm.ptr
  }
  %v32 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v32, %v13 : i64, !llvm.ptr
  }
  %v33 = llvm.load %v13 : !llvm.ptr -> i64
  llvm.store %v33, %v9 : i64, !llvm.ptr
  }
  %v34 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v34 : i64
}
func.func private @"slarp.read-char"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  func.call @"slarp.advance"() : () -> ()
  %v1 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = func.call @"slarp.peek"() : () -> i8
  %v5 = func.call @"slarp.is-alpha"(%v4) : (i8) -> i1
  llvm.store %v5, %v6 : i1, !llvm.ptr
  func.call @"slarp.advance"() : () -> ()
  scf.while : () -> () {
  %v7 = llvm.load %v6 : !llvm.ptr -> i1
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = func.call @"slarp.peek"() : () -> i8
  %v10 = func.call @"slarp.is-alpha"(%v9) : (i8) -> i1
  llvm.store %v10, %v8 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v8 : !llvm.ptr -> i1
  scf.condition(%v11)
  } do {
  func.call @"slarp.advance"() : () -> ()
  scf.yield
  }
  %v12 = llvm.mlir.addressof @"slarp.k-byte" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.load %v3 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = arith.subi %v16, %v17 : i64
  %v19 = func.call @"slarp.char-named"(%v14, %v18) : (i64, i64) -> i64
  %v20 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = func.call @"slarp.new-node"(%v13, %v19, %v21) : (i64, i64, i64) -> i64
  func.return %v22 : i64
}
func.func private @"slarp.read-number"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = func.call @"slarp.peek"() : () -> i8
  %v2 = arith.constant 45 : i8
  %v3 = arith.cmpi eq, %v1, %v2 : i8
  llvm.store %v3, %v4 : i1, !llvm.ptr
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 0 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v4 : !llvm.ptr -> i1
  scf.if %v9 {
  func.call @"slarp.advance"() : () -> ()
  }
  scf.while : () -> () {
  %v10 = func.call @"slarp.peek"() : () -> i8
  %v11 = func.call @"slarp.is-digit"(%v10) : (i8) -> i1
  scf.condition(%v11)
  } do {
  %v12 = llvm.load %v6 : !llvm.ptr -> i64
  %v13 = arith.constant 10 : i64
  %v14 = arith.muli %v12, %v13 : i64
  %v15 = func.call @"slarp.peek"() : () -> i8
  %v16 = arith.extui %v15 : i8 to i64
  %v17 = arith.constant 48 : i64
  %v18 = arith.subi %v16, %v17 : i64
  %v19 = arith.addi %v14, %v18 : i64
  llvm.store %v19, %v6 : i64, !llvm.ptr
  %v20 = llvm.load %v8 : !llvm.ptr -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.addi %v20, %v21 : i64
  llvm.store %v22, %v8 : i64, !llvm.ptr
  func.call @"slarp.advance"() : () -> ()
  scf.yield
  }
  %v23 = llvm.load %v8 : !llvm.ptr -> i64
  %v24 = arith.constant 18 : i64
  %v25 = arith.cmpi sgt, %v23, %v24 : i64
  scf.if %v25 {
  %v26 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @".str12" : !llvm.ptr
  func.call @"slarp.die"(%v27, %v28) : (i64, !llvm.ptr) -> ()
  }
  %v29 = func.call @"slarp.peek"() : () -> i8
  %v30 = func.call @"slarp.is-delimiter"(%v29) : (i8) -> i1
  %v31 = arith.constant 1 : i1
  %v32 = arith.xori %v30, %v31 : i1
  scf.if %v32 {
  %v33 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = llvm.mlir.addressof @".str13" : !llvm.ptr
  func.call @"slarp.die"(%v34, %v35) : (i64, !llvm.ptr) -> ()
  }
  %v36 = llvm.mlir.addressof @"slarp.k-int" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = llvm.load %v4 : !llvm.ptr -> i1
  scf.if %v38 {
  %v39 = arith.constant 0 : i64
  %v40 = llvm.load %v6 : !llvm.ptr -> i64
  %v41 = arith.subi %v39, %v40 : i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  } else {
  %v43 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v43, %v42 : i64, !llvm.ptr
  }
  %v44 = llvm.load %v42 : !llvm.ptr -> i64
  %v45 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.new-node"(%v37, %v44, %v46) : (i64, i64, i64) -> i64
  func.return %v47 : i64
}
func.func private @"slarp.read-symbol"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = func.call @"slarp.peek"() : () -> i8
  %v5 = func.call @"slarp.is-delimiter"(%v4) : (i8) -> i1
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v5, %v6 : i1
  scf.condition(%v7)
  } do {
  func.call @"slarp.advance"() : () -> ()
  scf.yield
  }
  %v8 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = arith.cmpi eq, %v9, %v10 : i64
  scf.if %v11 {
  %v12 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @".str14" : !llvm.ptr
  func.call @"slarp.die"(%v13, %v14) : (i64, !llvm.ptr) -> ()
  }
  %v15 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.load %v3 : !llvm.ptr -> i64
  %v21 = arith.subi %v19, %v20 : i64
  %v22 = func.call @"slarp.intern"(%v17, %v21) : (i64, i64) -> i64
  %v23 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.new-node"(%v16, %v22, %v24) : (i64, i64, i64) -> i64
  func.return %v25 : i64
}
func.func private @"slarp.read-prefix"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  %v3 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.new-node"(%v1, %v2, %v4) : (i64, i64, i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  func.call @"slarp.advance"() : () -> ()
  %v7 = llvm.mlir.addressof @"slarp.node-val" : !llvm.ptr
  %v8 = llvm.load %v6 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = func.call @"slarp.read-form"() : () -> i64
  llvm.store %v10, %v9 : i64, !llvm.ptr
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v11 : i64
}
func.func private @"slarp.read-form"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.nesting" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = arith.constant 1 : i64
  %v4 = arith.addi %v2, %v3 : i64
  %v5 = llvm.mlir.addressof @"slarp.nesting" : !llvm.ptr
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.nesting" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.max-nesting" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi sgt, %v7, %v9 : i64
  scf.if %v10 {
  %v11 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @".str15" : !llvm.ptr
  func.call @"slarp.die"(%v12, %v13) : (i64, !llvm.ptr) -> ()
  }
  %v14 = func.call @"slarp.read-form-here"() : () -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.nesting" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = arith.subi %v17, %v18 : i64
  %v20 = llvm.mlir.addressof @"slarp.nesting" : !llvm.ptr
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v15 : !llvm.ptr -> i64
  func.return %v21 : i64
}
func.func private @"slarp.read-form-here"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i8 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v41 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v55 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v67 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  func.call @"slarp.skip-blank"() : () -> ()
  %v1 = func.call @"slarp.at-end"() : () -> i1
  scf.if %v1 {
  %v2 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @".str16" : !llvm.ptr
  func.call @"slarp.die"(%v3, %v4) : (i64, !llvm.ptr) -> ()
  }
  %v5 = func.call @"slarp.peek"() : () -> i8
  llvm.store %v5, %v6 : i8, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i8
  %v8 = arith.constant 40 : i8
  %v9 = arith.cmpi eq, %v7, %v8 : i8
  scf.if %v9 {
  %v10 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 41 : i8
  %v13 = func.call @"slarp.read-seq"(%v11, %v12) : (i64, i8) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  } else {
  %v15 = llvm.load %v6 : !llvm.ptr -> i8
  %v16 = arith.constant 91 : i8
  %v17 = arith.cmpi eq, %v15, %v16 : i8
  scf.if %v17 {
  %v18 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.constant 93 : i8
  %v21 = func.call @"slarp.read-seq"(%v19, %v20) : (i64, i8) -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  } else {
  %v23 = llvm.load %v6 : !llvm.ptr -> i8
  %v24 = arith.constant 34 : i8
  %v25 = arith.cmpi eq, %v23, %v24 : i8
  scf.if %v25 {
  %v26 = func.call @"slarp.read-string"() : () -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v6 : !llvm.ptr -> i8
  %v29 = arith.constant 38 : i8
  %v30 = arith.cmpi eq, %v28, %v29 : i8
  scf.if %v30 {
  %v31 = llvm.mlir.addressof @"slarp.k-ref" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.read-prefix"(%v32) : (i64) -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  } else {
  %v35 = llvm.load %v6 : !llvm.ptr -> i8
  %v36 = arith.constant 64 : i8
  %v37 = arith.cmpi eq, %v35, %v36 : i8
  scf.if %v37 {
  %v38 = llvm.mlir.addressof @"slarp.k-copy" : !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.read-prefix"(%v39) : (i64) -> i64
  llvm.store %v40, %v41 : i64, !llvm.ptr
  } else {
  %v42 = llvm.load %v6 : !llvm.ptr -> i8
  %v43 = arith.constant 92 : i8
  %v44 = arith.cmpi eq, %v42, %v43 : i8
  scf.if %v44 {
  %v45 = func.call @"slarp.read-char"() : () -> i64
  llvm.store %v45, %v46 : i64, !llvm.ptr
  } else {
  %v47 = llvm.load %v6 : !llvm.ptr -> i8
  %v48 = func.call @"slarp.is-digit"(%v47) : (i8) -> i1
  llvm.store %v48, %v49 : i1, !llvm.ptr
  %v50 = arith.constant 1 : i1
  %v51 = arith.xori %v48, %v50 : i1
  scf.if %v51 {
  %v52 = llvm.load %v6 : !llvm.ptr -> i8
  %v53 = arith.constant 45 : i8
  %v54 = arith.cmpi eq, %v52, %v53 : i8
  llvm.store %v54, %v55 : i1, !llvm.ptr
  scf.if %v54 {
  %v56 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v57 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v58 = llvm.load %v57 : !llvm.ptr -> i64
  %v59 = arith.constant 1 : i64
  %v60 = arith.addi %v58, %v59 : i64
  %v61 = llvm.getelementptr %v56[%v60] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v62 = llvm.load %v61 : !llvm.ptr -> i8
  %v63 = func.call @"slarp.is-digit"(%v62) : (i8) -> i1
  llvm.store %v63, %v55 : i1, !llvm.ptr
  }
  %v64 = llvm.load %v55 : !llvm.ptr -> i1
  llvm.store %v64, %v49 : i1, !llvm.ptr
  }
  %v65 = llvm.load %v49 : !llvm.ptr -> i1
  scf.if %v65 {
  %v66 = func.call @"slarp.read-number"() : () -> i64
  llvm.store %v66, %v67 : i64, !llvm.ptr
  } else {
  %v68 = func.call @"slarp.read-symbol"() : () -> i64
  llvm.store %v68, %v67 : i64, !llvm.ptr
  }
  %v69 = llvm.load %v67 : !llvm.ptr -> i64
  llvm.store %v69, %v46 : i64, !llvm.ptr
  }
  %v70 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v70, %v41 : i64, !llvm.ptr
  }
  %v71 = llvm.load %v41 : !llvm.ptr -> i64
  llvm.store %v71, %v34 : i64, !llvm.ptr
  }
  %v72 = llvm.load %v34 : !llvm.ptr -> i64
  llvm.store %v72, %v27 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v73, %v22 : i64, !llvm.ptr
  }
  %v74 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v74, %v14 : i64, !llvm.ptr
  }
  %v75 = llvm.load %v14 : !llvm.ptr -> i64
  func.return %v75 : i64
}
func.func private @"slarp.ty-kind"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.type-kind" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.ty-arg"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.type-arg" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.managed"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.type-managed" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v4 = llvm.load %v3 : !llvm.ptr -> i1
  func.return %v4 : i1
}
func.func private @"slarp.overlaps"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.type-overlaps" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v4 = llvm.load %v3 : !llvm.ptr -> i1
  func.return %v4 : i1
}
func.func private @"slarp.is-ref"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  func.return %v5 : i1
}
func.func private @"slarp.is-data"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.ty-struct" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi sge, %v2, %v4 : i64
  func.return %v5 : i1
}
func.func private @"slarp.new-type"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v6, %v8) : (i64, i64) -> ()
  %v9 = llvm.load %v5 : !llvm.ptr -> i64
  %v10 = arith.constant 1 : i64
  %v11 = arith.addi %v9, %v10 : i64
  %v12 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.type-kind" : !llvm.ptr
  %v14 = llvm.load %v5 : !llvm.ptr -> i64
  %v15 = llvm.getelementptr %v13[%v14] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v15 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.type-arg" : !llvm.ptr
  %v17 = llvm.load %v5 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v16[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v18 : i64, !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.type-managed" : !llvm.ptr
  %v20 = llvm.load %v5 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v22 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.cmpi eq, %v1, %v23 : i64
  llvm.store %v24, %v25 : i1, !llvm.ptr
  %v26 = arith.constant 1 : i1
  %v27 = arith.xori %v24, %v26 : i1
  scf.if %v27 {
  %v28 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = arith.cmpi eq, %v1, %v29 : i64
  llvm.store %v30, %v25 : i1, !llvm.ptr
  }
  %v31 = llvm.load %v25 : !llvm.ptr -> i1
  llvm.store %v31, %v21 : i1, !llvm.ptr
  %v32 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v32 : i64
}
func.func private @"slarp.make-type"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 4 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.ty-kind"(%v10) : (i64) -> i64
  %v12 = arith.cmpi eq, %v11, %v1 : i64
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = llvm.load %v4 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.ty-arg"(%v14) : (i64) -> i64
  %v16 = arith.cmpi eq, %v15, %v2 : i64
  llvm.store %v16, %v13 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v13 : !llvm.ptr -> i1
  %v18 = arith.constant 1 : i1
  %v19 = arith.xori %v17, %v18 : i1
  llvm.store %v19, %v9 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v20)
  } do {
  %v21 = llvm.load %v4 : !llvm.ptr -> i64
  %v22 = arith.constant 1 : i64
  %v23 = arith.addi %v21, %v22 : i64
  llvm.store %v23, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v24 = llvm.load %v4 : !llvm.ptr -> i64
  %v25 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.cmpi eq, %v24, %v26 : i64
  scf.if %v27 {
  %v28 = func.call @"slarp.new-type"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v28, %v29 : i64, !llvm.ptr
  } else {
  %v30 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v30, %v29 : i64, !llvm.ptr
  }
  %v31 = llvm.load %v29 : !llvm.ptr -> i64
  func.return %v31 : i64
}
func.func private @"slarp.param-of"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.param-type" : !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.type-param" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.addi %v6, %v2 : i64
  %v8 = llvm.getelementptr %v3[%v7] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.return %v9 : i64
}
func.func private @"slarp.params-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.type-params" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.push-param"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"slarp.max-params" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v3, %v5) : (i64, i64) -> ()
  %v6 = llvm.mlir.addressof @"slarp.param-type" : !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v6[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 1 : i64
  %v13 = arith.addi %v11, %v12 : i64
  %v14 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.is-fn-type"(%v1: i64, %v2: i64, %v3: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = arith.constant 0 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.subi %v7, %v2 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi eq, %v10, %v12 : i64
  llvm.store %v13, %v14 : i1, !llvm.ptr
  scf.if %v13 {
  %v15 = func.call @"slarp.ty-arg"(%v1) : (i64) -> i64
  %v16 = arith.cmpi eq, %v15, %v3 : i64
  llvm.store %v16, %v17 : i1, !llvm.ptr
  scf.if %v16 {
  %v18 = func.call @"slarp.params-of"(%v1) : (i64) -> i64
  %v19 = llvm.load %v9 : !llvm.ptr -> i64
  %v20 = arith.cmpi eq, %v18, %v19 : i64
  llvm.store %v20, %v17 : i1, !llvm.ptr
  }
  %v21 = llvm.load %v17 : !llvm.ptr -> i1
  llvm.store %v21, %v14 : i1, !llvm.ptr
  }
  %v22 = llvm.load %v14 : !llvm.ptr -> i1
  scf.if %v22 {
  scf.while : () -> () {
  %v23 = llvm.load %v5 : !llvm.ptr -> i64
  %v24 = llvm.load %v9 : !llvm.ptr -> i64
  %v25 = arith.cmpi slt, %v23, %v24 : i64
  llvm.store %v25, %v26 : i1, !llvm.ptr
  scf.if %v25 {
  %v27 = llvm.load %v5 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.param-of"(%v1, %v27) : (i64, i64) -> i64
  %v29 = llvm.mlir.addressof @"slarp.param-type" : !llvm.ptr
  %v30 = llvm.load %v5 : !llvm.ptr -> i64
  %v31 = arith.addi %v2, %v30 : i64
  %v32 = llvm.getelementptr %v29[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = arith.cmpi eq, %v28, %v33 : i64
  llvm.store %v34, %v26 : i1, !llvm.ptr
  }
  %v35 = llvm.load %v26 : !llvm.ptr -> i1
  scf.condition(%v35)
  } do {
  %v36 = llvm.load %v5 : !llvm.ptr -> i64
  %v37 = arith.constant 1 : i64
  %v38 = arith.addi %v36, %v37 : i64
  llvm.store %v38, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v39 = llvm.load %v5 : !llvm.ptr -> i64
  %v40 = llvm.load %v9 : !llvm.ptr -> i64
  %v41 = arith.cmpi eq, %v39, %v40 : i64
  llvm.store %v41, %v42 : i1, !llvm.ptr
  } else {
  %v43 = arith.constant 0 : i1
  llvm.store %v43, %v42 : i1, !llvm.ptr
  }
  %v44 = llvm.load %v42 : !llvm.ptr -> i1
  func.return %v44 : i1
}
func.func private @"slarp.make-fn-type"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = arith.constant 4 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.subi %v6, %v1 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  scf.while : () -> () {
  %v9 = llvm.load %v4 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi slt, %v9, %v11 : i64
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = llvm.load %v4 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.is-fn-type"(%v14, %v1, %v2) : (i64, i64, i64) -> i1
  %v16 = arith.constant 1 : i1
  %v17 = arith.xori %v15, %v16 : i1
  llvm.store %v17, %v13 : i1, !llvm.ptr
  }
  %v18 = llvm.load %v13 : !llvm.ptr -> i1
  scf.condition(%v18)
  } do {
  %v19 = llvm.load %v4 : !llvm.ptr -> i64
  %v20 = arith.constant 1 : i64
  %v21 = arith.addi %v19, %v20 : i64
  llvm.store %v21, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v22 = llvm.load %v4 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.cmpi slt, %v22, %v24 : i64
  scf.if %v25 {
  %v26 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  llvm.store %v1, %v26 : i64, !llvm.ptr
  } else {
  %v27 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.new-type"(%v28, %v2) : (i64, i64) -> i64
  %v30 = llvm.mlir.addressof @"slarp.type-param" : !llvm.ptr
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v32 : i64, !llvm.ptr
  %v33 = llvm.mlir.addressof @"slarp.type-params" : !llvm.ptr
  %v34 = llvm.load %v4 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v36, %v35 : i64, !llvm.ptr
  }
  %v37 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v37 : i64
}
func.func private @"slarp.emit-fn-type-name"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str17" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v5 = llvm.load %v3 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.params-of"(%v1) : (i64) -> i64
  %v7 = arith.cmpi slt, %v5, %v6 : i64
  scf.condition(%v7)
  } do {
  %v8 = llvm.load %v3 : !llvm.ptr -> i64
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi sgt, %v8, %v9 : i64
  scf.if %v10 {
  %v11 = arith.constant 32 : i8
  func.call @"slarp.put"(%v11) : (i8) -> ()
  }
  %v12 = llvm.load %v3 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.param-of"(%v1, %v12) : (i64, i64) -> i64
  func.call @"slarp.emit-type-name"(%v13) : (i64) -> ()
  %v14 = llvm.load %v3 : !llvm.ptr -> i64
  %v15 = arith.constant 1 : i64
  %v16 = arith.addi %v14, %v15 : i64
  llvm.store %v16, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v17 = llvm.mlir.addressof @".str18" : !llvm.ptr
  func.call @"slarp.emit"(%v17) : (!llvm.ptr) -> ()
  %v18 = func.call @"slarp.ty-arg"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type-name"(%v18) : (i64) -> ()
  %v19 = llvm.mlir.addressof @".str19" : !llvm.ptr
  func.call @"slarp.emit"(%v19) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-type-name"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi eq, %v1, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @".str20" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  } else {
  %v8 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi eq, %v1, %v9 : i64
  scf.if %v10 {
  %v11 = llvm.mlir.addressof @".str21" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  } else {
  %v12 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v1, %v13 : i64
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @".str22" : !llvm.ptr
  func.call @"slarp.emit"(%v15) : (!llvm.ptr) -> ()
  } else {
  %v16 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = arith.cmpi eq, %v1, %v17 : i64
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @".str23" : !llvm.ptr
  func.call @"slarp.emit"(%v19) : (!llvm.ptr) -> ()
  } else {
  %v20 = func.call @"slarp.is-data"(%v1) : (i64) -> i1
  scf.if %v20 {
  %v21 = func.call @"slarp.ty-arg"(%v1) : (i64) -> i64
  func.call @"slarp.emit-sym"(%v21) : (i64) -> ()
  } else {
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.cmpi eq, %v22, %v24 : i64
  scf.if %v25 {
  func.call @"slarp.emit-fn-type-name"(%v1) : (i64) -> ()
  } else {
  %v26 = llvm.load %v3 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = arith.cmpi eq, %v26, %v28 : i64
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @".str24" : !llvm.ptr
  llvm.store %v30, %v31 : !llvm.ptr, !llvm.ptr
  } else {
  %v32 = llvm.load %v3 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi eq, %v32, %v34 : i64
  scf.if %v35 {
  %v36 = llvm.mlir.addressof @".str25" : !llvm.ptr
  llvm.store %v36, %v37 : !llvm.ptr, !llvm.ptr
  } else {
  %v38 = llvm.mlir.addressof @".str26" : !llvm.ptr
  llvm.store %v38, %v37 : !llvm.ptr, !llvm.ptr
  }
  %v39 = llvm.load %v37 : !llvm.ptr -> !llvm.ptr
  llvm.store %v39, %v31 : !llvm.ptr, !llvm.ptr
  }
  %v40 = llvm.load %v31 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.emit"(%v40) : (!llvm.ptr) -> ()
  %v41 = func.call @"slarp.ty-arg"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type-name"(%v41) : (i64) -> ()
  %v42 = llvm.mlir.addressof @".str27" : !llvm.ptr
  func.call @"slarp.emit"(%v42) : (!llvm.ptr) -> ()
  }
  }
  }
  }
  }
  }
  func.return
}
func.func private @"slarp.emit-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi eq, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @".str28" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  } else {
  %v6 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi eq, %v1, %v7 : i64
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @".str29" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  } else {
  %v10 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi eq, %v1, %v11 : i64
  scf.if %v12 {
  %v13 = llvm.mlir.addressof @".str30" : !llvm.ptr
  func.call @"slarp.emit"(%v13) : (!llvm.ptr) -> ()
  } else {
  %v14 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v1, %v15 : i64
  scf.if %v16 {
  %v17 = llvm.mlir.addressof @".str31" : !llvm.ptr
  func.call @"slarp.emit"(%v17) : (!llvm.ptr) -> ()
  } else {
  %v18 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v19 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi eq, %v18, %v20 : i64
  scf.if %v21 {
  %v22 = llvm.mlir.addressof @".str32" : !llvm.ptr
  func.call @"slarp.emit"(%v22) : (!llvm.ptr) -> ()
  } else {
  %v23 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v24 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = arith.cmpi eq, %v23, %v25 : i64
  scf.if %v26 {
  %v27 = llvm.mlir.addressof @".str33" : !llvm.ptr
  func.call @"slarp.emit"(%v27) : (!llvm.ptr) -> ()
  } else {
  %v28 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v29 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = arith.cmpi eq, %v28, %v30 : i64
  scf.if %v31 {
  func.call @"slarp.emit-sum-type"(%v1) : (i64) -> ()
  } else {
  %v32 = func.call @"slarp.is-data"(%v1) : (i64) -> i1
  scf.if %v32 {
  func.call @"slarp.emit-data-type"(%v1) : (i64) -> ()
  } else {
  %v33 = llvm.mlir.addressof @".str34" : !llvm.ptr
  func.call @"slarp.emit"(%v33) : (!llvm.ptr) -> ()
  }
  }
  }
  }
  }
  }
  }
  }
  func.return
}
func.func private @"slarp.emit-data-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str35" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v5 = llvm.load %v3 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.type-fields" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.cmpi slt, %v5, %v8 : i64
  scf.condition(%v9)
  } do {
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi sgt, %v10, %v11 : i64
  scf.if %v12 {
  %v13 = llvm.mlir.addressof @".str36" : !llvm.ptr
  func.call @"slarp.emit"(%v13) : (!llvm.ptr) -> ()
  }
  %v14 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.type-field" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = llvm.load %v3 : !llvm.ptr -> i64
  %v19 = arith.addi %v17, %v18 : i64
  %v20 = llvm.getelementptr %v14[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v21) : (i64) -> ()
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = arith.constant 1 : i64
  %v24 = arith.addi %v22, %v23 : i64
  llvm.store %v24, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v25 = llvm.mlir.addressof @".str37" : !llvm.ptr
  func.call @"slarp.emit"(%v25) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.parse-fn-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.value"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = arith.constant 0 : i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.kind"(%v12) : (i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi ne, %v13, %v15 : i64
  scf.if %v16 {
  %v17 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v18 = llvm.mlir.addressof @".str38" : !llvm.ptr
  func.call @"slarp.die"(%v17, %v18) : (i64, !llvm.ptr) -> ()
  }
  scf.while : () -> () {
  %v19 = llvm.load %v7 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi ne, %v19, %v20 : i64
  scf.condition(%v21)
  } do {
  %v22 = llvm.load %v7 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.parse-type"(%v22) : (i64) -> i64
  %v24 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = arith.cmpi eq, %v23, %v25 : i64
  scf.if %v26 {
  %v27 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v28 = llvm.mlir.addressof @".str39" : !llvm.ptr
  func.call @"slarp.die"(%v27, %v28) : (i64, !llvm.ptr) -> ()
  }
  %v29 = llvm.load %v7 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.next"(%v29) : (i64) -> i64
  llvm.store %v30, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  %v32 = func.call @"slarp.next"(%v31) : (i64) -> i64
  %v33 = func.call @"slarp.parse-type"(%v32) : (i64) -> i64
  llvm.store %v33, %v9 : i64, !llvm.ptr
  %v34 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  llvm.store %v35, %v11 : i64, !llvm.ptr
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.value"(%v36) : (i64) -> i64
  llvm.store %v37, %v7 : i64, !llvm.ptr
  scf.while : () -> () {
  %v38 = llvm.load %v7 : !llvm.ptr -> i64
  %v39 = arith.constant 0 : i64
  %v40 = arith.cmpi ne, %v38, %v39 : i64
  scf.condition(%v40)
  } do {
  %v41 = llvm.load %v7 : !llvm.ptr -> i64
  %v42 = func.call @"slarp.parse-type"(%v41) : (i64) -> i64
  func.call @"slarp.push-param"(%v42) : (i64) -> ()
  %v43 = llvm.load %v7 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.next"(%v43) : (i64) -> i64
  llvm.store %v44, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v45 = llvm.load %v11 : !llvm.ptr -> i64
  %v46 = llvm.load %v9 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.make-fn-type"(%v45, %v46) : (i64, i64) -> i64
  func.return %v47 : i64
}
func.func private @"slarp.parse-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v41 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v62 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v67 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v79 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v84 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v90 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @".str40" : !llvm.ptr
  %v3 = func.call @"slarp.node-is"(%v1, %v2) : (i64, !llvm.ptr) -> i1
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = llvm.mlir.addressof @".str41" : !llvm.ptr
  %v8 = func.call @"slarp.node-is"(%v1, %v7) : (i64, !llvm.ptr) -> i1
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = llvm.mlir.addressof @".str42" : !llvm.ptr
  %v13 = func.call @"slarp.node-is"(%v1, %v12) : (i64, !llvm.ptr) -> i1
  scf.if %v13 {
  %v14 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.mlir.addressof @".str43" : !llvm.ptr
  %v18 = func.call @"slarp.node-is"(%v1, %v17) : (i64, !llvm.ptr) -> i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @".str44" : !llvm.ptr
  %v23 = arith.constant 2 : i64
  %v24 = func.call @"slarp.form-is"(%v1, %v22, %v23) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v24 {
  %v25 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v28 = func.call @"slarp.next"(%v27) : (i64) -> i64
  %v29 = func.call @"slarp.parse-element"(%v28) : (i64) -> i64
  %v30 = func.call @"slarp.make-type"(%v26, %v29) : (i64, i64) -> i64
  llvm.store %v30, %v31 : i64, !llvm.ptr
  } else {
  %v32 = llvm.mlir.addressof @".str45" : !llvm.ptr
  %v33 = arith.constant 2 : i64
  %v34 = func.call @"slarp.form-is"(%v1, %v32, %v33) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v34 {
  %v35 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v38 = func.call @"slarp.next"(%v37) : (i64) -> i64
  %v39 = func.call @"slarp.parse-element"(%v38) : (i64) -> i64
  %v40 = func.call @"slarp.make-type"(%v36, %v39) : (i64, i64) -> i64
  llvm.store %v40, %v41 : i64, !llvm.ptr
  } else {
  %v42 = llvm.mlir.addressof @".str46" : !llvm.ptr
  %v43 = arith.constant 3 : i64
  %v44 = func.call @"slarp.form-is"(%v1, %v42, %v43) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v44 {
  %v45 = func.call @"slarp.parse-fn-type"(%v1) : (i64) -> i64
  llvm.store %v45, %v46 : i64, !llvm.ptr
  } else {
  %v47 = llvm.mlir.addressof @".str47" : !llvm.ptr
  %v48 = arith.constant 2 : i64
  %v49 = func.call @"slarp.form-is"(%v1, %v47, %v48) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v49 {
  %v50 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v51 = llvm.load %v50 : !llvm.ptr -> i64
  %v52 = arith.constant 0 : i64
  %v53 = arith.cmpi eq, %v51, %v52 : i64
  scf.if %v53 {
  %v54 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v55 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  llvm.store %v54, %v55 : i64, !llvm.ptr
  }
  %v56 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v57 = llvm.load %v56 : !llvm.ptr -> i64
  %v58 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v59 = func.call @"slarp.next"(%v58) : (i64) -> i64
  %v60 = func.call @"slarp.parse-element"(%v59) : (i64) -> i64
  %v61 = func.call @"slarp.make-type"(%v57, %v60) : (i64, i64) -> i64
  llvm.store %v61, %v62 : i64, !llvm.ptr
  } else {
  %v63 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v64 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v65 = llvm.load %v64 : !llvm.ptr -> i64
  %v66 = arith.cmpi eq, %v63, %v65 : i64
  llvm.store %v66, %v67 : i1, !llvm.ptr
  scf.if %v66 {
  %v68 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v69 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v70 = llvm.getelementptr %v68[%v69] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v71 = llvm.load %v70 : !llvm.ptr -> i64
  %v72 = arith.constant 0 : i64
  %v73 = arith.cmpi ne, %v71, %v72 : i64
  llvm.store %v73, %v67 : i1, !llvm.ptr
  }
  %v74 = llvm.load %v67 : !llvm.ptr -> i1
  scf.if %v74 {
  %v75 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v76 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v77 = llvm.getelementptr %v75[%v76] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v78 = llvm.load %v77 : !llvm.ptr -> i64
  llvm.store %v78, %v79 : i64, !llvm.ptr
  } else {
  %v80 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v81 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v82 = llvm.load %v81 : !llvm.ptr -> i64
  %v83 = arith.cmpi eq, %v80, %v82 : i64
  llvm.store %v83, %v84 : i1, !llvm.ptr
  scf.if %v83 {
  %v85 = func.call @"slarp.scoped-type"(%v1) : (i64) -> i64
  %v86 = arith.constant 0 : i64
  %v87 = arith.cmpi sge, %v85, %v86 : i64
  llvm.store %v87, %v84 : i1, !llvm.ptr
  }
  %v88 = llvm.load %v84 : !llvm.ptr -> i1
  scf.if %v88 {
  %v89 = func.call @"slarp.scoped-type"(%v1) : (i64) -> i64
  llvm.store %v89, %v90 : i64, !llvm.ptr
  } else {
  %v91 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v92 = llvm.mlir.addressof @".str48" : !llvm.ptr
  func.call @"slarp.die"(%v91, %v92) : (i64, !llvm.ptr) -> ()
  %v93 = arith.constant 0 : i64
  llvm.store %v93, %v90 : i64, !llvm.ptr
  }
  %v94 = llvm.load %v90 : !llvm.ptr -> i64
  llvm.store %v94, %v79 : i64, !llvm.ptr
  }
  %v95 = llvm.load %v79 : !llvm.ptr -> i64
  llvm.store %v95, %v62 : i64, !llvm.ptr
  }
  %v96 = llvm.load %v62 : !llvm.ptr -> i64
  llvm.store %v96, %v46 : i64, !llvm.ptr
  }
  %v97 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v97, %v41 : i64, !llvm.ptr
  }
  %v98 = llvm.load %v41 : !llvm.ptr -> i64
  llvm.store %v98, %v31 : i64, !llvm.ptr
  }
  %v99 = llvm.load %v31 : !llvm.ptr -> i64
  llvm.store %v99, %v21 : i64, !llvm.ptr
  }
  %v100 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v100, %v16 : i64, !llvm.ptr
  }
  %v101 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v101, %v11 : i64, !llvm.ptr
  }
  %v102 = llvm.load %v11 : !llvm.ptr -> i64
  llvm.store %v102, %v6 : i64, !llvm.ptr
  }
  %v103 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v103 : i64
}
func.func private @"slarp.parse-element"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.parse-type"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  %v9 = arith.constant 1 : i1
  %v10 = arith.xori %v7, %v9 : i1
  scf.if %v10 {
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.is-ref"(%v11) : (i64) -> i1
  llvm.store %v12, %v8 : i1, !llvm.ptr
  }
  %v13 = llvm.load %v8 : !llvm.ptr -> i1
  scf.if %v13 {
  %v14 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v15 = llvm.mlir.addressof @".str49" : !llvm.ptr
  func.call @"slarp.die"(%v14, %v15) : (i64, !llvm.ptr) -> ()
  }
  %v16 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v16 : i64
}
func.func private @"slarp.type-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.val-type" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.die-type"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.error-begin"(%v1) : (i64) -> ()
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type-name"(%v3) : (i64) -> ()
  func.call @"slarp.error-end"() : () -> ()
  func.return
}
func.func private @"slarp.expect"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  %v5 = arith.cmpi ne, %v4, %v2 : i64
  scf.if %v5 {
  func.call @"slarp.error-begin"(%v3) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str50" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type-name"(%v2) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str51" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  %v8 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type-name"(%v8) : (i64) -> ()
  func.call @"slarp.error-end"() : () -> ()
  }
  func.return
}
func.func private @"slarp.arity"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v4 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v5 = func.call @"slarp.chain-len"(%v4) : (i64) -> i64
  %v6 = arith.cmpi ne, %v5, %v2 : i64
  scf.if %v6 {
  %v7 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v8 = llvm.mlir.addressof @".str52" : !llvm.ptr
  %v9 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v10 = func.call @"slarp.value"(%v9) : (i64) -> i64
  func.call @"slarp.die-sym"(%v7, %v8, %v10) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.new-val"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.val-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.max-vals" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v5, %v7) : (i64, i64) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.constant 1 : i64
  %v10 = arith.addi %v8, %v9 : i64
  %v11 = llvm.mlir.addressof @"slarp.val-count" : !llvm.ptr
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.val-type" : !llvm.ptr
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.val-lo" : !llvm.ptr
  %v16 = llvm.load %v4 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v15[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.mlir.addressof @"slarp.no-lo" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v19, %v17 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v21 = llvm.load %v4 : !llvm.ptr -> i64
  %v22 = llvm.getelementptr %v20[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v23 = arith.constant -1 : i64
  llvm.store %v23, %v22 : i64, !llvm.ptr
  %v24 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v24 : i64
}
func.func private @"slarp.emit-val"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @".str53" : !llvm.ptr
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v1) : (i64) -> ()
  func.return
}
func.func private @"slarp.fresh"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.new-val"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str54" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  %v5 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v5) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str55" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func private @"slarp.new-slot"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i1
  %v3 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v2, %v3 : i1, !llvm.ptr
  %v4 = func.call @"slarp.fresh"(%v1) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str56" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v1) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str57" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  %v8 = arith.constant 1 : i1
  %v9 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v8, %v9 : i1, !llvm.ptr
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v10 : i64
}
func.func private @"slarp.emit-load"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.size-of"(%v2) : (i64) -> i64
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi eq, %v3, %v4 : i64
  scf.if %v5 {
  %v6 = func.call @"slarp.emit-zero"(%v2) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  } else {
  %v8 = func.call @"slarp.emit-load-sized"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v8, %v7 : i64, !llvm.ptr
  }
  %v9 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v9 : i64
}
func.func private @"slarp.emit-load-sized"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.fresh"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str58" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str59" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v2) : (i64) -> ()
  %v7 = arith.constant 10 : i8
  func.call @"slarp.put"(%v7) : (i8) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v8 : i64
}
func.func private @"slarp.emit-store"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  %v4 = func.call @"slarp.size-of"(%v3) : (i64) -> i64
  %v5 = arith.constant 0 : i64
  %v6 = arith.cmpi ne, %v4, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @".str60" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v8 = llvm.mlir.addressof @".str61" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v2) : (i64) -> ()
  %v9 = llvm.mlir.addressof @".str62" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  %v10 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type"(%v10) : (i64) -> ()
  %v11 = llvm.mlir.addressof @".str63" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  }
  func.return
}
func.func private @"slarp.emit-const"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.fresh"(%v1) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str64" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v2) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str65" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v1) : (i64) -> ()
  %v7 = arith.constant 10 : i8
  func.call @"slarp.put"(%v7) : (i8) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v8 : i64
}
func.func private @"slarp.emit-binary"(%v1: i64, %v2: !llvm.ptr, %v3: !llvm.ptr, %v4: i64, %v5: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = func.call @"slarp.fresh"(%v1) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"slarp.emit"(%v3) : (!llvm.ptr) -> ()
  %v8 = arith.constant 32 : i8
  func.call @"slarp.put"(%v8) : (i8) -> ()
  func.call @"slarp.emit-val"(%v4) : (i64) -> ()
  %v9 = llvm.mlir.addressof @".str66" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v5) : (i64) -> ()
  %v10 = llvm.mlir.addressof @".str67" : !llvm.ptr
  func.call @"slarp.emit"(%v10) : (!llvm.ptr) -> ()
  %v11 = func.call @"slarp.type-of"(%v4) : (i64) -> i64
  func.call @"slarp.emit-type"(%v11) : (i64) -> ()
  %v12 = arith.constant 10 : i8
  func.call @"slarp.put"(%v12) : (i8) -> ()
  %v13 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.emit-not"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @".str68" : !llvm.ptr
  %v5 = llvm.mlir.addressof @".str69" : !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 1 : i64
  %v9 = func.call @"slarp.emit-const"(%v7, %v8) : (i64, i64) -> i64
  %v10 = func.call @"slarp.emit-binary"(%v3, %v4, %v5, %v1, %v9) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.return %v10 : i64
}
func.func private @"slarp.emit-if"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @".str70" : !llvm.ptr
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v3 = llvm.mlir.addressof @".str71" : !llvm.ptr
  func.call @"slarp.emit"(%v3) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-hex"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 10 : i64
  %v3 = arith.cmpi slt, %v1, %v2 : i64
  scf.if %v3 {
  %v4 = arith.constant 48 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  } else {
  %v6 = arith.constant 55 : i64
  llvm.store %v6, %v5 : i64, !llvm.ptr
  }
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  %v8 = arith.addi %v1, %v7 : i64
  %v9 = arith.trunci %v8 : i64 to i8
  func.call @"slarp.put"(%v9) : (i8) -> ()
  func.return
}
func.func private @"slarp.emit-escaped"(%v1: i8) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = arith.constant 32 : i8
  %v3 = arith.cmpi uge, %v1, %v2 : i8
  llvm.store %v3, %v4 : i1, !llvm.ptr
  scf.if %v3 {
  %v5 = arith.constant 126 : i8
  %v6 = arith.cmpi ule, %v1, %v5 : i8
  llvm.store %v6, %v4 : i1, !llvm.ptr
  }
  %v7 = llvm.load %v4 : !llvm.ptr -> i1
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = arith.constant 34 : i8
  %v10 = arith.cmpi ne, %v1, %v9 : i8
  llvm.store %v10, %v11 : i1, !llvm.ptr
  scf.if %v10 {
  %v12 = arith.constant 92 : i8
  %v13 = arith.cmpi ne, %v1, %v12 : i8
  llvm.store %v13, %v11 : i1, !llvm.ptr
  }
  %v14 = llvm.load %v11 : !llvm.ptr -> i1
  llvm.store %v14, %v8 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v8 : !llvm.ptr -> i1
  scf.if %v15 {
  func.call @"slarp.put"(%v1) : (i8) -> ()
  } else {
  %v16 = arith.constant 92 : i8
  func.call @"slarp.put"(%v16) : (i8) -> ()
  %v17 = arith.extui %v1 : i8 to i64
  %v18 = arith.constant 16 : i64
  %v19 = arith.divsi %v17, %v18 : i64
  func.call @"slarp.emit-hex"(%v19) : (i64) -> ()
  %v20 = arith.extui %v1 : i8 to i64
  %v21 = arith.constant 16 : i64
  %v22 = arith.remsi %v20, %v21 : i64
  func.call @"slarp.emit-hex"(%v22) : (i64) -> ()
  }
  func.return
}
func.func private @"slarp.emit-escaped-source"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v5, %v2 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.addi %v1, %v8 : i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  func.call @"slarp.emit-escaped"(%v11) : (i8) -> ()
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = arith.constant 1 : i64
  %v14 = arith.addi %v12, %v13 : i64
  llvm.store %v14, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.emit-link"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.sym-link" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str72" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi ne, %v7, %v8 : i64
  scf.if %v9 {
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.value"(%v10) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v13 = llvm.load %v5 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  func.call @"slarp.emit-escaped-source"(%v11, %v15) : (i64, i64) -> ()
  } else {
  %v16 = llvm.mlir.addressof @".str73" : !llvm.ptr
  %v17 = func.call @"slarp.sym-is"(%v1, %v16) : (i64, !llvm.ptr) -> i1
  %v18 = arith.constant 1 : i1
  %v19 = arith.xori %v17, %v18 : i1
  scf.if %v19 {
  %v20 = llvm.mlir.addressof @".str74" : !llvm.ptr
  func.call @"slarp.emit"(%v20) : (!llvm.ptr) -> ()
  }
  %v21 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v22 = llvm.getelementptr %v21[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v25 = llvm.getelementptr %v24[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  func.call @"slarp.emit-escaped-source"(%v23, %v26) : (i64, i64) -> ()
  }
  %v27 = arith.constant 34 : i8
  func.call @"slarp.put"(%v27) : (i8) -> ()
  func.return
}
func.func private @"slarp.emit-address"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.fresh"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str75" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-link"(%v1) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str76" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func private @"slarp.emit-zero"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.fresh"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str77" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v1) : (i64) -> ()
  %v5 = arith.constant 10 : i8
  func.call @"slarp.put"(%v5) : (i8) -> ()
  %v6 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v6 : i64
}
func.func private @"slarp.spill"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.new-slot"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v1, %v5) : (i64, i64) -> ()
  %v6 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v6 : i64
}
func.func private @"slarp.emit-retype"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.fresh"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str78" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str79" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func private @"slarp.emit-member"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.fresh"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @".str80" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v8 = llvm.mlir.addressof @".str81" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v3) : (i64) -> ()
  %v9 = llvm.mlir.addressof @".str82" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v2) : (i64) -> ()
  %v10 = arith.constant 10 : i8
  func.call @"slarp.put"(%v10) : (i8) -> ()
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v11 : i64
}
func.func private @"slarp.emit-insert"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  %v5 = func.call @"slarp.fresh"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @".str83" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v2) : (i64) -> ()
  %v8 = llvm.mlir.addressof @".str84" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v9 = arith.constant 91 : i8
  func.call @"slarp.put"(%v9) : (i8) -> ()
  func.call @"slarp.emit-int"(%v3) : (i64) -> ()
  %v10 = llvm.mlir.addressof @".str85" : !llvm.ptr
  func.call @"slarp.emit"(%v10) : (!llvm.ptr) -> ()
  %v11 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type"(%v11) : (i64) -> ()
  %v12 = arith.constant 10 : i8
  func.call @"slarp.put"(%v12) : (i8) -> ()
  %v13 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.emit-extract"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.fresh"(%v3) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str86" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v7 = arith.constant 91 : i8
  func.call @"slarp.put"(%v7) : (i8) -> ()
  func.call @"slarp.emit-int"(%v2) : (i64) -> ()
  %v8 = llvm.mlir.addressof @".str87" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  %v9 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type"(%v9) : (i64) -> ()
  %v10 = arith.constant 10 : i8
  func.call @"slarp.put"(%v10) : (i8) -> ()
  %v11 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v11 : i64
}
func.func private @"slarp.emit-size"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = func.call @"slarp.size-of"(%v1) : (i64) -> i64
  %v5 = func.call @"slarp.emit-const"(%v3, %v4) : (i64, i64) -> i64
  func.return %v5 : i64
}
func.func private @"slarp.emit-element"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.fresh"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @".str88" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v8 = arith.constant 91 : i8
  func.call @"slarp.put"(%v8) : (i8) -> ()
  func.call @"slarp.emit-val"(%v2) : (i64) -> ()
  %v9 = llvm.mlir.addressof @".str89" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v3) : (i64) -> ()
  %v10 = arith.constant 10 : i8
  func.call @"slarp.put"(%v10) : (i8) -> ()
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v11 : i64
}
func.func private @"slarp.emit-drop"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.managed"(%v2) : (i64) -> i1
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @".str90" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-helper"(%v2) : (i64) -> ()
  %v5 = llvm.mlir.addressof @".str91" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str92" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  }
  func.return
}
func.func private @"slarp.drop-value"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.managed"(%v2) : (i64) -> i1
  scf.if %v3 {
  %v4 = func.call @"slarp.spill"(%v1) : (i64) -> i64
  %v5 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  func.call @"slarp.emit-drop"(%v4, %v5) : (i64, i64) -> ()
  }
  func.return
}
func.func private @"slarp.emit-copy"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.managed"(%v2) : (i64) -> i1
  scf.if %v3 {
  %v4 = func.call @"slarp.fresh"(%v2) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str93" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-helper"(%v2) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str94" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v8 = llvm.mlir.addressof @".str95" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v2) : (i64) -> ()
  %v9 = arith.constant 10 : i8
  func.call @"slarp.put"(%v9) : (i8) -> ()
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = func.call @"slarp.emit-load"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v12, %v11 : i64, !llvm.ptr
  }
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.emit-params"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.params-of"(%v1) : (i64) -> i64
  %v6 = arith.cmpi slt, %v4, %v5 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.load %v3 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi sgt, %v7, %v8 : i64
  scf.if %v9 {
  %v10 = llvm.mlir.addressof @".str96" : !llvm.ptr
  func.call @"slarp.emit"(%v10) : (!llvm.ptr) -> ()
  }
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.param-of"(%v1, %v11) : (i64, i64) -> i64
  func.call @"slarp.emit-type"(%v12) : (i64) -> ()
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = arith.constant 1 : i64
  %v15 = arith.addi %v13, %v14 : i64
  llvm.store %v15, %v3 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.push-env"(%v1: i64, %v2: i64, %v3: i64, %v4: i1, %v5: i1) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.max-env" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v7, %v9) : (i64, i64) -> ()
  %v10 = llvm.mlir.addressof @"slarp.env-sym" : !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v10[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v13 : i64, !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v14[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v17 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v18[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v21 : i64, !llvm.ptr
  %v22 = llvm.mlir.addressof @"slarp.env-slot" : !llvm.ptr
  %v23 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = llvm.getelementptr %v22[%v24] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  llvm.store %v4, %v25 : i1, !llvm.ptr
  %v26 = llvm.mlir.addressof @"slarp.env-mut" : !llvm.ptr
  %v27 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v26[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  llvm.store %v5, %v29 : i1, !llvm.ptr
  %v30 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v31 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = llvm.getelementptr %v30[%v32] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v34 = arith.constant 0 : i1
  llvm.store %v34, %v33 : i1, !llvm.ptr
  %v35 = llvm.mlir.addressof @"slarp.env-lo" : !llvm.ptr
  %v36 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = llvm.getelementptr %v35[%v37] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v39 = llvm.mlir.addressof @"slarp.no-lo" : !llvm.ptr
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  llvm.store %v40, %v38 : i64, !llvm.ptr
  %v41 = llvm.mlir.addressof @"slarp.env-hi" : !llvm.ptr
  %v42 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = llvm.getelementptr %v41[%v43] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v45 = arith.constant -1 : i64
  llvm.store %v45, %v44 : i64, !llvm.ptr
  %v46 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = arith.constant 1 : i64
  %v49 = arith.addi %v47, %v48 : i64
  %v50 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  llvm.store %v49, %v50 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.bind-value"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.spill"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v2) : (i64) -> i64
  %v7 = arith.constant 1 : i1
  %v8 = func.call @"slarp.type-of"(%v2) : (i64) -> i64
  %v9 = func.call @"slarp.is-ref"(%v8) : (i64) -> i1
  %v10 = arith.constant 1 : i1
  %v11 = arith.xori %v9, %v10 : i1
  func.call @"slarp.push-env"(%v1, %v5, %v6, %v7, %v11) : (i64, i64, i64, i1, i1) -> ()
  %v12 = llvm.mlir.addressof @"slarp.env-lo" : !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.constant 1 : i64
  %v16 = arith.subi %v14, %v15 : i64
  %v17 = llvm.getelementptr %v12[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.mlir.addressof @"slarp.val-lo" : !llvm.ptr
  %v19 = llvm.getelementptr %v18[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v17 : i64, !llvm.ptr
  %v21 = llvm.mlir.addressof @"slarp.env-hi" : !llvm.ptr
  %v22 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.constant 1 : i64
  %v25 = arith.subi %v23, %v24 : i64
  %v26 = llvm.getelementptr %v21[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v28 = llvm.getelementptr %v27[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  llvm.store %v29, %v26 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.lookup"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 1 : i64
  %v5 = arith.subi %v3, %v4 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  scf.while : () -> () {
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi sge, %v7, %v8 : i64
  llvm.store %v9, %v10 : i1, !llvm.ptr
  scf.if %v9 {
  %v11 = llvm.mlir.addressof @"slarp.env-sym" : !llvm.ptr
  %v12 = llvm.load %v6 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v11[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi ne, %v14, %v1 : i64
  llvm.store %v15, %v10 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v10 : !llvm.ptr -> i1
  scf.condition(%v16)
  } do {
  %v17 = llvm.load %v6 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = arith.subi %v17, %v18 : i64
  llvm.store %v19, %v6 : i64, !llvm.ptr
  scf.yield
  }
  %v20 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v20 : i64
}
func.func private @"slarp.expect-name"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi ne, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @".str97" : !llvm.ptr
  func.call @"slarp.die"(%v2, %v7) : (i64, !llvm.ptr) -> ()
  }
  func.return
}
func.func private @"slarp.widen-borrow"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.mlir.addressof @"slarp.val-lo" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi slt, %v2, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.val-lo" : !llvm.ptr
  %v9 = llvm.getelementptr %v8[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v9 : i64, !llvm.ptr
  }
  %v10 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v11 = llvm.getelementptr %v10[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi sgt, %v3, %v12 : i64
  scf.if %v13 {
  %v14 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v15 = llvm.getelementptr %v14[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v15 : i64, !llvm.ptr
  }
  func.return
}
func.func private @"slarp.borrow-from"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.val-lo" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.widen-borrow"(%v1, %v5, %v8) : (i64, i64, i64) -> ()
  func.return
}
func.func private @"slarp.check-unborrowed"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v43 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  scf.condition(%v8)
  } do {
  %v9 = llvm.mlir.addressof @"slarp.env-lo" : !llvm.ptr
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v9[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi sle, %v12, %v1 : i64
  llvm.store %v13, %v14 : i1, !llvm.ptr
  scf.if %v13 {
  %v15 = llvm.mlir.addressof @"slarp.env-hi" : !llvm.ptr
  %v16 = llvm.load %v4 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v15[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.cmpi sge, %v18, %v1 : i64
  llvm.store %v19, %v14 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v14 : !llvm.ptr -> i1
  scf.if %v20 {
  %v21 = llvm.mlir.addressof @".str98" : !llvm.ptr
  %v22 = llvm.mlir.addressof @"slarp.env-sym" : !llvm.ptr
  %v23 = llvm.getelementptr %v22[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v2, %v21, %v24) : (i64, !llvm.ptr, i64) -> ()
  }
  %v25 = llvm.load %v4 : !llvm.ptr -> i64
  %v26 = arith.constant 1 : i64
  %v27 = arith.addi %v25, %v26 : i64
  llvm.store %v27, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v28 = arith.constant 0 : i64
  llvm.store %v28, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v29 = llvm.load %v4 : !llvm.ptr -> i64
  %v30 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = arith.cmpi slt, %v29, %v31 : i64
  scf.condition(%v32)
  } do {
  %v33 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v34 = llvm.load %v4 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  llvm.store %v36, %v37 : i64, !llvm.ptr
  %v38 = llvm.mlir.addressof @"slarp.val-lo" : !llvm.ptr
  %v39 = llvm.load %v37 : !llvm.ptr -> i64
  %v40 = llvm.getelementptr %v38[%v39] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  %v42 = arith.cmpi sle, %v41, %v1 : i64
  llvm.store %v42, %v43 : i1, !llvm.ptr
  scf.if %v42 {
  %v44 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v45 = llvm.load %v37 : !llvm.ptr -> i64
  %v46 = llvm.getelementptr %v44[%v45] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = arith.cmpi sge, %v47, %v1 : i64
  llvm.store %v48, %v43 : i1, !llvm.ptr
  }
  %v49 = llvm.load %v43 : !llvm.ptr -> i1
  scf.if %v49 {
  %v50 = llvm.mlir.addressof @".str99" : !llvm.ptr
  %v51 = llvm.mlir.addressof @"slarp.env-sym" : !llvm.ptr
  %v52 = llvm.getelementptr %v51[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v53 = llvm.load %v52 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v2, %v50, %v53) : (i64, !llvm.ptr, i64) -> ()
  }
  %v54 = llvm.load %v4 : !llvm.ptr -> i64
  %v55 = arith.constant 1 : i64
  %v56 = arith.addi %v54, %v55 : i64
  llvm.store %v56, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.check-unmoved"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v5 = llvm.load %v4 : !llvm.ptr -> i1
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @".str100" : !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.env-sym" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v2, %v6, %v9) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.scope-end"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi sge, %v6, %v1 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @".str101" : !llvm.ptr
  func.call @"slarp.die"(%v3, %v8) : (i64, !llvm.ptr) -> ()
  }
  scf.while : () -> () {
  %v9 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi sgt, %v10, %v1 : i64
  scf.condition(%v11)
  } do {
  %v12 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.constant 1 : i64
  %v15 = arith.subi %v13, %v14 : i64
  %v16 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.getelementptr %v17[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v23 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = llvm.getelementptr %v22[%v24] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop"(%v21, %v26) : (i64, i64) -> ()
  scf.yield
  }
  func.return
}
func.func private @"slarp.moves-push"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = arith.constant 0 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.addi %v4, %v6 : i64
  %v8 = llvm.mlir.addressof @"slarp.max-snap" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v7, %v9) : (i64, i64) -> ()
  scf.while : () -> () {
  %v10 = llvm.load %v2 : !llvm.ptr -> i64
  %v11 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi slt, %v10, %v12 : i64
  scf.condition(%v13)
  } do {
  %v14 = llvm.mlir.addressof @"slarp.snap" : !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.load %v2 : !llvm.ptr -> i64
  %v18 = arith.addi %v16, %v17 : i64
  %v19 = llvm.getelementptr %v14[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v20 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v21 = llvm.load %v2 : !llvm.ptr -> i64
  %v22 = llvm.getelementptr %v20[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v23 = llvm.load %v22 : !llvm.ptr -> i1
  llvm.store %v23, %v19 : i1, !llvm.ptr
  %v24 = llvm.load %v2 : !llvm.ptr -> i64
  %v25 = arith.constant 1 : i64
  %v26 = arith.addi %v24, %v25 : i64
  llvm.store %v26, %v2 : i64, !llvm.ptr
  scf.yield
  }
  %v27 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = arith.addi %v28, %v30 : i64
  %v32 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  llvm.store %v31, %v32 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.moves-swap"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v1 = arith.constant 0 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.subi %v4, %v6 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  scf.while : () -> () {
  %v9 = llvm.load %v2 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi slt, %v9, %v11 : i64
  scf.condition(%v12)
  } do {
  %v13 = llvm.mlir.addressof @"slarp.snap" : !llvm.ptr
  %v14 = llvm.load %v8 : !llvm.ptr -> i64
  %v15 = llvm.load %v2 : !llvm.ptr -> i64
  %v16 = arith.addi %v14, %v15 : i64
  %v17 = llvm.getelementptr %v13[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v18 = llvm.load %v17 : !llvm.ptr -> i1
  llvm.store %v18, %v19 : i1, !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.snap" : !llvm.ptr
  %v21 = llvm.load %v8 : !llvm.ptr -> i64
  %v22 = llvm.load %v2 : !llvm.ptr -> i64
  %v23 = arith.addi %v21, %v22 : i64
  %v24 = llvm.getelementptr %v20[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v25 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v26 = llvm.load %v2 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v28 = llvm.load %v27 : !llvm.ptr -> i1
  llvm.store %v28, %v24 : i1, !llvm.ptr
  %v29 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v30 = llvm.load %v2 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v32 = llvm.load %v19 : !llvm.ptr -> i1
  llvm.store %v32, %v31 : i1, !llvm.ptr
  %v33 = llvm.load %v2 : !llvm.ptr -> i64
  %v34 = arith.constant 1 : i64
  %v35 = arith.addi %v33, %v34 : i64
  llvm.store %v35, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.moves-merge"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = arith.constant 0 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.subi %v4, %v6 : i64
  %v8 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  llvm.store %v7, %v8 : i64, !llvm.ptr
  scf.while : () -> () {
  %v9 = llvm.load %v2 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi slt, %v9, %v11 : i64
  scf.condition(%v12)
  } do {
  %v13 = llvm.mlir.addressof @"slarp.snap" : !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = llvm.load %v2 : !llvm.ptr -> i64
  %v17 = arith.addi %v15, %v16 : i64
  %v18 = llvm.getelementptr %v13[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v19 = llvm.load %v18 : !llvm.ptr -> i1
  scf.if %v19 {
  %v20 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v21 = llvm.load %v2 : !llvm.ptr -> i64
  %v22 = llvm.getelementptr %v20[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v23 = arith.constant 1 : i1
  llvm.store %v23, %v22 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v2 : !llvm.ptr -> i64
  %v25 = arith.constant 1 : i64
  %v26 = arith.addi %v24, %v25 : i64
  llvm.store %v26, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.check-loop-moves"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.snap-top" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.subi %v5, %v7 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  scf.while : () -> () {
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi slt, %v10, %v12 : i64
  scf.condition(%v13)
  } do {
  %v14 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v15 = llvm.load %v3 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v17 = llvm.load %v16 : !llvm.ptr -> i1
  llvm.store %v17, %v18 : i1, !llvm.ptr
  scf.if %v17 {
  %v19 = llvm.mlir.addressof @"slarp.snap" : !llvm.ptr
  %v20 = llvm.load %v9 : !llvm.ptr -> i64
  %v21 = llvm.load %v3 : !llvm.ptr -> i64
  %v22 = arith.addi %v20, %v21 : i64
  %v23 = llvm.getelementptr %v19[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v24 = llvm.load %v23 : !llvm.ptr -> i1
  %v25 = arith.constant 1 : i1
  %v26 = arith.xori %v24, %v25 : i1
  llvm.store %v26, %v18 : i1, !llvm.ptr
  }
  %v27 = llvm.load %v18 : !llvm.ptr -> i1
  scf.if %v27 {
  %v28 = llvm.mlir.addressof @".str102" : !llvm.ptr
  %v29 = llvm.mlir.addressof @"slarp.env-sym" : !llvm.ptr
  %v30 = llvm.load %v3 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v1, %v28, %v32) : (i64, !llvm.ptr, i64) -> ()
  }
  %v33 = llvm.load %v3 : !llvm.ptr -> i64
  %v34 = arith.constant 1 : i64
  %v35 = arith.addi %v33, %v34 : i64
  llvm.store %v35, %v3 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.push-arg"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"slarp.max-env" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v3, %v5) : (i64, i64) -> ()
  %v6 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v6[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 1 : i64
  %v13 = arith.addi %v11, %v12 : i64
  %v14 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  func.return %v1 : i64
}
func.func private @"slarp.gen"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v43 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v55 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v59 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v66 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.k-int" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v11 = func.call @"slarp.emit-const"(%v9, %v10) : (i64, i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  } else {
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @"slarp.k-byte" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  scf.if %v16 {
  %v17 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v20 = func.call @"slarp.emit-const"(%v18, %v19) : (i64, i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @"slarp.k-str" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.cmpi eq, %v22, %v24 : i64
  scf.if %v25 {
  %v26 = func.call @"slarp.gen-string"(%v1) : (i64) -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v3 : !llvm.ptr -> i64
  %v29 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = arith.cmpi eq, %v28, %v30 : i64
  scf.if %v31 {
  %v32 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v33 = func.call @"slarp.gen-symbol"(%v1, %v32) : (i64, i64) -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  } else {
  %v35 = llvm.load %v3 : !llvm.ptr -> i64
  %v36 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = arith.cmpi eq, %v35, %v37 : i64
  scf.if %v38 {
  %v39 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v40 = arith.constant 0 : i64
  %v41 = arith.cmpi eq, %v39, %v40 : i64
  scf.if %v41 {
  %v42 = arith.constant 0 : i64
  llvm.store %v42, %v43 : i64, !llvm.ptr
  } else {
  %v44 = func.call @"slarp.gen-list"(%v1) : (i64) -> i64
  llvm.store %v44, %v43 : i64, !llvm.ptr
  }
  %v45 = llvm.load %v43 : !llvm.ptr -> i64
  llvm.store %v45, %v46 : i64, !llvm.ptr
  } else {
  %v47 = llvm.load %v3 : !llvm.ptr -> i64
  %v48 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v49 = llvm.load %v48 : !llvm.ptr -> i64
  %v50 = arith.cmpi eq, %v47, %v49 : i64
  scf.if %v50 {
  %v51 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v52 = arith.constant 0 : i64
  %v53 = arith.cmpi eq, %v51, %v52 : i64
  scf.if %v53 {
  %v54 = func.call @"slarp.gen-empty-array"(%v1) : (i64) -> i64
  llvm.store %v54, %v55 : i64, !llvm.ptr
  } else {
  %v56 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v57 = func.call @"slarp.gen-array"(%v1, %v56) : (i64, i64) -> i64
  llvm.store %v57, %v55 : i64, !llvm.ptr
  }
  %v58 = llvm.load %v55 : !llvm.ptr -> i64
  llvm.store %v58, %v59 : i64, !llvm.ptr
  } else {
  %v60 = llvm.load %v3 : !llvm.ptr -> i64
  %v61 = llvm.mlir.addressof @"slarp.k-ref" : !llvm.ptr
  %v62 = llvm.load %v61 : !llvm.ptr -> i64
  %v63 = arith.cmpi eq, %v60, %v62 : i64
  scf.if %v63 {
  %v64 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v65 = func.call @"slarp.gen-ref"(%v1, %v64) : (i64, i64) -> i64
  llvm.store %v65, %v66 : i64, !llvm.ptr
  } else {
  %v67 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v68 = func.call @"slarp.gen-copy"(%v1, %v67) : (i64, i64) -> i64
  llvm.store %v68, %v66 : i64, !llvm.ptr
  }
  %v69 = llvm.load %v66 : !llvm.ptr -> i64
  llvm.store %v69, %v59 : i64, !llvm.ptr
  }
  %v70 = llvm.load %v59 : !llvm.ptr -> i64
  llvm.store %v70, %v46 : i64, !llvm.ptr
  }
  %v71 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v71, %v34 : i64, !llvm.ptr
  }
  %v72 = llvm.load %v34 : !llvm.ptr -> i64
  llvm.store %v72, %v27 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v73, %v21 : i64, !llvm.ptr
  }
  %v74 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v74, %v12 : i64, !llvm.ptr
  }
  %v75 = llvm.load %v12 : !llvm.ptr -> i64
  func.return %v75 : i64
}
func.func private @"slarp.gen-as"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.gen"(%v1) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.expect"(%v6, %v2, %v3) : (i64, i64, i64) -> ()
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func private @"slarp.gen-string"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.str-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.max-strs" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v5, %v7) : (i64, i64) -> ()
  %v8 = llvm.mlir.addressof @"slarp.str-node" : !llvm.ptr
  %v9 = llvm.load %v4 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v8[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = arith.constant 1 : i64
  %v13 = arith.addi %v11, %v12 : i64
  %v14 = llvm.mlir.addressof @"slarp.str-count" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.make-type"(%v16, %v18) : (i64, i64) -> i64
  %v20 = func.call @"slarp.fresh"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.mlir.addressof @".str103" : !llvm.ptr
  func.call @"slarp.emit"(%v22) : (!llvm.ptr) -> ()
  %v23 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v23) : (i64) -> ()
  %v24 = llvm.mlir.addressof @".str104" : !llvm.ptr
  func.call @"slarp.emit"(%v24) : (!llvm.ptr) -> ()
  %v25 = llvm.load %v21 : !llvm.ptr -> i64
  func.return %v25 : i64
}
func.func private @"slarp.gen-symbol"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v51 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v58 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v64 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.lookup"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @".str105" : !llvm.ptr
  %v14 = func.call @"slarp.sym-is"(%v2, %v13) : (i64, !llvm.ptr) -> i1
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = func.call @"slarp.emit-const"(%v16, %v17) : (i64, i64) -> i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  } else {
  %v20 = llvm.mlir.addressof @".str106" : !llvm.ptr
  %v21 = func.call @"slarp.sym-is"(%v2, %v20) : (i64, !llvm.ptr) -> i1
  scf.if %v21 {
  %v22 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.constant 0 : i64
  %v25 = func.call @"slarp.emit-const"(%v23, %v24) : (i64, i64) -> i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  } else {
  %v27 = llvm.load %v4 : !llvm.ptr -> i64
  %v28 = arith.constant 0 : i64
  %v29 = arith.cmpi sge, %v27, %v28 : i64
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @"slarp.env-slot" : !llvm.ptr
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v33 = llvm.load %v32 : !llvm.ptr -> i1
  scf.if %v33 {
  %v34 = llvm.load %v4 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.gen-local"(%v1, %v34) : (i64, i64) -> i64
  llvm.store %v35, %v36 : i64, !llvm.ptr
  } else {
  %v37 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v38 = llvm.load %v4 : !llvm.ptr -> i64
  %v39 = llvm.getelementptr %v37[%v38] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  llvm.store %v40, %v36 : i64, !llvm.ptr
  }
  %v41 = llvm.load %v36 : !llvm.ptr -> i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  } else {
  %v43 = llvm.load %v8 : !llvm.ptr -> i64
  %v44 = llvm.mlir.addressof @"slarp.g-var" : !llvm.ptr
  %v45 = llvm.load %v44 : !llvm.ptr -> i64
  %v46 = arith.cmpi eq, %v43, %v45 : i64
  scf.if %v46 {
  %v47 = llvm.load %v12 : !llvm.ptr -> i64
  %v48 = func.call @"slarp.emit-address"(%v2, %v47) : (i64, i64) -> i64
  %v49 = llvm.load %v12 : !llvm.ptr -> i64
  %v50 = func.call @"slarp.emit-load"(%v48, %v49) : (i64, i64) -> i64
  llvm.store %v50, %v51 : i64, !llvm.ptr
  } else {
  %v52 = llvm.load %v8 : !llvm.ptr -> i64
  %v53 = llvm.mlir.addressof @"slarp.g-static" : !llvm.ptr
  %v54 = llvm.load %v53 : !llvm.ptr -> i64
  %v55 = arith.cmpi eq, %v52, %v54 : i64
  scf.if %v55 {
  %v56 = llvm.load %v12 : !llvm.ptr -> i64
  %v57 = func.call @"slarp.emit-address"(%v2, %v56) : (i64, i64) -> i64
  llvm.store %v57, %v58 : i64, !llvm.ptr
  } else {
  %v59 = llvm.load %v8 : !llvm.ptr -> i64
  %v60 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v61 = llvm.load %v60 : !llvm.ptr -> i64
  %v62 = arith.cmpi eq, %v59, %v61 : i64
  scf.if %v62 {
  %v63 = func.call @"slarp.gen-fn-value"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v63, %v64 : i64, !llvm.ptr
  } else {
  %v65 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v66 = llvm.mlir.addressof @".str107" : !llvm.ptr
  func.call @"slarp.die-sym"(%v65, %v66, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v67 = arith.constant 0 : i64
  llvm.store %v67, %v64 : i64, !llvm.ptr
  }
  %v68 = llvm.load %v64 : !llvm.ptr -> i64
  llvm.store %v68, %v58 : i64, !llvm.ptr
  }
  %v69 = llvm.load %v58 : !llvm.ptr -> i64
  llvm.store %v69, %v51 : i64, !llvm.ptr
  }
  %v70 = llvm.load %v51 : !llvm.ptr -> i64
  llvm.store %v70, %v42 : i64, !llvm.ptr
  }
  %v71 = llvm.load %v42 : !llvm.ptr -> i64
  llvm.store %v71, %v26 : i64, !llvm.ptr
  }
  %v72 = llvm.load %v26 : !llvm.ptr -> i64
  llvm.store %v72, %v19 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v19 : !llvm.ptr -> i64
  func.return %v73 : i64
}
func.func private @"slarp.gen-local"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.check-unmoved"(%v2, %v11) : (i64, i64) -> ()
  %v12 = llvm.load %v10 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.managed"(%v12) : (i64) -> i1
  scf.if %v13 {
  %v14 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.check-not-captured"(%v2, %v14) : (i64, i64) -> ()
  }
  %v15 = llvm.load %v10 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.managed"(%v15) : (i64) -> i1
  scf.if %v16 {
  %v17 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.check-unborrowed"(%v2, %v17) : (i64, i64) -> ()
  }
  %v18 = llvm.load %v6 : !llvm.ptr -> i64
  %v19 = llvm.load %v10 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.emit-load"(%v18, %v19) : (i64, i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v10 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.managed"(%v22) : (i64) -> i1
  scf.if %v23 {
  %v24 = llvm.load %v10 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.emit-zero"(%v24) : (i64) -> i64
  %v26 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v25, %v26) : (i64, i64) -> ()
  %v27 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v28 = llvm.getelementptr %v27[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v29 = arith.constant 1 : i1
  llvm.store %v29, %v28 : i1, !llvm.ptr
  }
  %v30 = llvm.load %v21 : !llvm.ptr -> i64
  %v31 = llvm.mlir.addressof @"slarp.env-lo" : !llvm.ptr
  %v32 = llvm.getelementptr %v31[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = llvm.mlir.addressof @"slarp.env-hi" : !llvm.ptr
  %v35 = llvm.getelementptr %v34[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  func.call @"slarp.widen-borrow"(%v30, %v33, %v36) : (i64, i64, i64) -> ()
  %v37 = llvm.load %v21 : !llvm.ptr -> i64
  func.return %v37 : i64
}
func.func private @"slarp.gen-ref"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v62 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v64 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi eq, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = func.call @"slarp.value"(%v2) : (i64) -> i64
  %v8 = func.call @"slarp.lookup"(%v7) : (i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = arith.constant -1 : i64
  llvm.store %v10, %v9 : i64, !llvm.ptr
  }
  %v11 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  llvm.store %v16, %v17 : i1, !llvm.ptr
  scf.if %v16 {
  %v18 = llvm.load %v12 : !llvm.ptr -> i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi slt, %v18, %v19 : i64
  llvm.store %v20, %v21 : i1, !llvm.ptr
  scf.if %v20 {
  %v22 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v23 = func.call @"slarp.value"(%v2) : (i64) -> i64
  %v24 = llvm.getelementptr %v22[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @"slarp.g-var" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.cmpi eq, %v25, %v27 : i64
  llvm.store %v28, %v21 : i1, !llvm.ptr
  }
  %v29 = llvm.load %v21 : !llvm.ptr -> i1
  llvm.store %v29, %v17 : i1, !llvm.ptr
  }
  %v30 = llvm.load %v17 : !llvm.ptr -> i1
  scf.if %v30 {
  %v31 = func.call @"slarp.value"(%v2) : (i64) -> i64
  %v32 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v35 = func.call @"slarp.value"(%v2) : (i64) -> i64
  %v36 = llvm.getelementptr %v34[%v35] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.make-type"(%v33, %v37) : (i64, i64) -> i64
  %v39 = func.call @"slarp.emit-address"(%v31, %v38) : (i64, i64) -> i64
  llvm.store %v39, %v40 : i64, !llvm.ptr
  } else {
  %v41 = llvm.load %v12 : !llvm.ptr -> i64
  %v42 = arith.constant 0 : i64
  %v43 = arith.cmpi sge, %v41, %v42 : i64
  llvm.store %v43, %v44 : i1, !llvm.ptr
  scf.if %v43 {
  %v45 = llvm.mlir.addressof @"slarp.env-slot" : !llvm.ptr
  %v46 = llvm.load %v12 : !llvm.ptr -> i64
  %v47 = llvm.getelementptr %v45[%v46] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v48 = llvm.load %v47 : !llvm.ptr -> i1
  llvm.store %v48, %v44 : i1, !llvm.ptr
  }
  %v49 = llvm.load %v44 : !llvm.ptr -> i1
  scf.if %v49 {
  %v50 = llvm.load %v12 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.check-unmoved"(%v50, %v51) : (i64, i64) -> ()
  %v52 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v53 = llvm.load %v12 : !llvm.ptr -> i64
  %v54 = llvm.getelementptr %v52[%v53] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v55 = llvm.load %v54 : !llvm.ptr -> i64
  %v56 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v57 = llvm.load %v12 : !llvm.ptr -> i64
  %v58 = llvm.getelementptr %v56[%v57] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v59 = llvm.load %v58 : !llvm.ptr -> i64
  %v60 = llvm.load %v12 : !llvm.ptr -> i64
  %v61 = func.call @"slarp.emit-ref"(%v1, %v55, %v59, %v60) : (i64, i64, i64, i64) -> i64
  llvm.store %v61, %v62 : i64, !llvm.ptr
  } else {
  %v63 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v63, %v64 : i64, !llvm.ptr
  %v65 = llvm.load %v64 : !llvm.ptr -> i64
  %v66 = func.call @"slarp.type-of"(%v65) : (i64) -> i64
  %v67 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v68 = llvm.load %v67 : !llvm.ptr -> i64
  %v69 = arith.cmpi eq, %v66, %v68 : i64
  scf.if %v69 {
  %v70 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v71 = llvm.mlir.addressof @".str108" : !llvm.ptr
  func.call @"slarp.die"(%v70, %v71) : (i64, !llvm.ptr) -> ()
  }
  %v72 = arith.constant -1 : i64
  %v73 = llvm.load %v64 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v72, %v73) : (i64, i64) -> ()
  %v74 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v75 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v76 = llvm.load %v75 : !llvm.ptr -> i64
  %v77 = arith.constant 1 : i64
  %v78 = arith.subi %v76, %v77 : i64
  %v79 = llvm.getelementptr %v74[%v78] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v80 = llvm.load %v79 : !llvm.ptr -> i64
  %v81 = llvm.load %v64 : !llvm.ptr -> i64
  %v82 = func.call @"slarp.type-of"(%v81) : (i64) -> i64
  %v83 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v84 = llvm.load %v83 : !llvm.ptr -> i64
  %v85 = arith.constant 1 : i64
  %v86 = arith.subi %v84, %v85 : i64
  %v87 = func.call @"slarp.emit-ref"(%v1, %v80, %v82, %v86) : (i64, i64, i64, i64) -> i64
  llvm.store %v87, %v62 : i64, !llvm.ptr
  }
  %v88 = llvm.load %v62 : !llvm.ptr -> i64
  llvm.store %v88, %v40 : i64, !llvm.ptr
  }
  %v89 = llvm.load %v40 : !llvm.ptr -> i64
  func.return %v89 : i64
}
func.func private @"slarp.emit-ref"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.is-ref"(%v3) : (i64) -> i1
  scf.if %v5 {
  %v6 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v7 = llvm.mlir.addressof @".str109" : !llvm.ptr
  func.call @"slarp.die"(%v6, %v7) : (i64, !llvm.ptr) -> ()
  }
  %v8 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.make-type"(%v9, %v3) : (i64, i64) -> i64
  %v11 = func.call @"slarp.emit-retype"(%v2, %v10) : (i64, i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.widen-borrow"(%v13, %v4, %v4) : (i64, i64, i64) -> ()
  %v14 = llvm.load %v12 : !llvm.ptr -> i64
  func.return %v14 : i64
}
func.func private @"slarp.gen-copy"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v5) : (i64) -> i64
  %v7 = func.call @"slarp.is-ref"(%v6) : (i64) -> i1
  %v8 = arith.constant 1 : i1
  %v9 = arith.xori %v7, %v8 : i1
  scf.if %v9 {
  %v10 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v11 = llvm.mlir.addressof @".str110" : !llvm.ptr
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.type-of"(%v12) : (i64) -> i64
  func.call @"slarp.die-type"(%v10, %v11, %v13) : (i64, !llvm.ptr, i64) -> ()
  }
  %v14 = llvm.load %v4 : !llvm.ptr -> i64
  %v15 = llvm.load %v4 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.type-of"(%v15) : (i64) -> i64
  %v17 = func.call @"slarp.ty-arg"(%v16) : (i64) -> i64
  %v18 = func.call @"slarp.emit-copy"(%v14, %v17) : (i64, i64) -> i64
  func.return %v18 : i64
}
func.func private @"slarp.gen-the"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.parse-type"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.ty-kind"(%v7) : (i64) -> i64
  %v9 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi eq, %v8, %v10 : i64
  llvm.store %v11, %v12 : i1, !llvm.ptr
  scf.if %v11 {
  %v13 = llvm.load %v6 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.kind"(%v13) : (i64) -> i64
  %v15 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi eq, %v14, %v16 : i64
  llvm.store %v17, %v18 : i1, !llvm.ptr
  scf.if %v17 {
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.value"(%v19) : (i64) -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi eq, %v20, %v21 : i64
  llvm.store %v22, %v18 : i1, !llvm.ptr
  }
  %v23 = llvm.load %v18 : !llvm.ptr -> i1
  llvm.store %v23, %v12 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v12 : !llvm.ptr -> i1
  scf.if %v24 {
  %v25 = llvm.load %v4 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.emit-zero"(%v25) : (i64) -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v6 : !llvm.ptr -> i64
  %v29 = llvm.load %v4 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v31 = func.call @"slarp.gen-as"(%v28, %v29, %v30) : (i64, i64, i64) -> i64
  llvm.store %v31, %v27 : i64, !llvm.ptr
  }
  %v32 = llvm.load %v27 : !llvm.ptr -> i64
  func.return %v32 : i64
}
func.func private @"slarp.gen-do"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi eq, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  scf.while : () -> () {
  %v7 = llvm.load %v2 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.next"(%v7) : (i64) -> i64
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi ne, %v8, %v9 : i64
  scf.condition(%v10)
  } do {
  %v11 = llvm.load %v2 : !llvm.ptr -> i64
  func.call @"slarp.gen-discard"(%v11) : (i64) -> ()
  %v12 = llvm.load %v2 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.next"(%v12) : (i64) -> i64
  llvm.store %v13, %v2 : i64, !llvm.ptr
  scf.yield
  }
  %v14 = llvm.load %v2 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.gen"(%v14) : (i64) -> i64
  llvm.store %v15, %v6 : i64, !llvm.ptr
  }
  %v16 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v16 : i64
}
func.func private @"slarp.gen-let"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v48 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = func.call @"slarp.value"(%v2) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v9 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi ne, %v8, %v10 : i64
  llvm.store %v11, %v12 : i1, !llvm.ptr
  %v13 = arith.constant 1 : i1
  %v14 = arith.xori %v11, %v13 : i1
  scf.if %v14 {
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.chain-len"(%v15) : (i64) -> i64
  %v17 = arith.constant 2 : i64
  %v18 = arith.remsi %v16, %v17 : i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi ne, %v18, %v19 : i64
  llvm.store %v20, %v12 : i1, !llvm.ptr
  }
  %v21 = llvm.load %v12 : !llvm.ptr -> i1
  scf.if %v21 {
  %v22 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v23 = llvm.mlir.addressof @".str111" : !llvm.ptr
  func.call @"slarp.die"(%v22, %v23) : (i64, !llvm.ptr) -> ()
  }
  scf.while : () -> () {
  %v24 = llvm.load %v7 : !llvm.ptr -> i64
  %v25 = arith.constant 0 : i64
  %v26 = arith.cmpi ne, %v24, %v25 : i64
  scf.condition(%v26)
  } do {
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v27, %v28) : (i64, i64) -> ()
  %v29 = llvm.load %v7 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.next"(%v29) : (i64) -> i64
  %v31 = func.call @"slarp.gen"(%v30) : (i64) -> i64
  llvm.store %v31, %v32 : i64, !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.type-of"(%v33) : (i64) -> i64
  %v35 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = arith.cmpi eq, %v34, %v36 : i64
  scf.if %v37 {
  %v38 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v39 = llvm.mlir.addressof @".str112" : !llvm.ptr
  func.call @"slarp.die"(%v38, %v39) : (i64, !llvm.ptr) -> ()
  }
  %v40 = llvm.load %v7 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.value"(%v40) : (i64) -> i64
  %v42 = llvm.load %v32 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v41, %v42) : (i64, i64) -> ()
  %v43 = llvm.load %v7 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.next"(%v43) : (i64) -> i64
  %v45 = func.call @"slarp.next"(%v44) : (i64) -> i64
  llvm.store %v45, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v46 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v47 = func.call @"slarp.gen"(%v46) : (i64) -> i64
  llvm.store %v47, %v48 : i64, !llvm.ptr
  %v49 = llvm.load %v5 : !llvm.ptr -> i64
  %v50 = llvm.load %v48 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v49, %v50, %v51) : (i64, i64, i64) -> ()
  %v52 = llvm.load %v48 : !llvm.ptr -> i64
  func.return %v52 : i64
}
func.func private @"slarp.gen-discard"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.gen"(%v1) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.drop-value"(%v7) : (i64) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.constant 0 : i64
  %v10 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v8, %v9, %v10) : (i64, i64, i64) -> ()
  func.return
}
func.func private @"slarp.branch-else"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  func.call @"slarp.scope-end"(%v1, %v2, %v3) : (i64, i64, i64) -> ()
  %v4 = func.call @"slarp.type-of"(%v2) : (i64) -> i64
  %v5 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = func.call @"slarp.spill"(%v2) : (i64) -> i64
  llvm.store %v10, %v9 : i64, !llvm.ptr
  }
  %v11 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @".str113" : !llvm.ptr
  func.call @"slarp.emit"(%v13) : (!llvm.ptr) -> ()
  func.call @"slarp.moves-swap"() : () -> ()
  %v14 = llvm.load %v12 : !llvm.ptr -> i64
  func.return %v14 : i64
}
func.func private @"slarp.branch-end"(%v1: i64, %v2: i64, %v3: i64, %v4: i64, %v5: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  func.call @"slarp.scope-end"(%v1, %v3, %v5) : (i64, i64, i64) -> ()
  %v6 = func.call @"slarp.type-of"(%v2) : (i64) -> i64
  func.call @"slarp.expect"(%v3, %v6, %v5) : (i64, i64, i64) -> ()
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi ne, %v4, %v7 : i64
  scf.if %v8 {
  func.call @"slarp.emit-store"(%v3, %v4) : (i64, i64) -> ()
  }
  %v9 = llvm.mlir.addressof @".str114" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  func.call @"slarp.moves-merge"() : () -> ()
  %v10 = arith.constant 0 : i64
  %v11 = arith.cmpi eq, %v4, %v10 : i64
  scf.if %v11 {
  %v12 = arith.constant 0 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = func.call @"slarp.type-of"(%v2) : (i64) -> i64
  %v15 = func.call @"slarp.emit-load"(%v4, %v14) : (i64, i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.borrow-from"(%v17, %v2) : (i64, i64) -> ()
  %v18 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.borrow-from"(%v18, %v3) : (i64, i64) -> ()
  %v19 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v19, %v13 : i64, !llvm.ptr
  }
  %v20 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v20 : i64
}
func.func private @"slarp.gen-cond"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi eq, %v2, %v3 : i64
  llvm.store %v4, %v5 : i1, !llvm.ptr
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v4, %v6 : i1
  scf.if %v7 {
  %v8 = func.call @"slarp.chain-len"(%v2) : (i64) -> i64
  %v9 = arith.constant 2 : i64
  %v10 = arith.cmpi eq, %v8, %v9 : i64
  llvm.store %v10, %v5 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v5 : !llvm.ptr -> i1
  scf.if %v11 {
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v13 = llvm.mlir.addressof @".str115" : !llvm.ptr
  func.call @"slarp.die"(%v12, %v13) : (i64, !llvm.ptr) -> ()
  }
  %v14 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi eq, %v14, %v15 : i64
  scf.if %v16 {
  %v17 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  %v19 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v22 = func.call @"slarp.gen-as"(%v2, %v20, %v21) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-if"(%v22) : (i64) -> ()
  func.call @"slarp.moves-push"() : () -> ()
  %v23 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v27 = func.call @"slarp.gen"(%v26) : (i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v25 : !llvm.ptr -> i64
  %v30 = llvm.load %v28 : !llvm.ptr -> i64
  %v31 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v32 = func.call @"slarp.branch-else"(%v29, %v30, %v31) : (i64, i64, i64) -> i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v35 = func.call @"slarp.next"(%v34) : (i64) -> i64
  %v36 = func.call @"slarp.gen-cond"(%v1, %v35) : (i64, i64) -> i64
  llvm.store %v36, %v37 : i64, !llvm.ptr
  %v38 = llvm.load %v25 : !llvm.ptr -> i64
  %v39 = llvm.load %v28 : !llvm.ptr -> i64
  %v40 = llvm.load %v37 : !llvm.ptr -> i64
  %v41 = llvm.load %v33 : !llvm.ptr -> i64
  %v42 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v43 = func.call @"slarp.branch-end"(%v38, %v39, %v40, %v41, %v42) : (i64, i64, i64, i64, i64) -> i64
  llvm.store %v43, %v18 : i64, !llvm.ptr
  }
  %v44 = llvm.load %v18 : !llvm.ptr -> i64
  func.return %v44 : i64
}
func.func private @"slarp.gen-when"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v6 = func.call @"slarp.gen-as"(%v2, %v4, %v5) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-if"(%v6) : (i64) -> ()
  func.call @"slarp.moves-push"() : () -> ()
  %v7 = func.call @"slarp.next"(%v2) : (i64) -> i64
  func.call @"slarp.gen-discard"(%v7) : (i64) -> ()
  func.call @"slarp.moves-merge"() : () -> ()
  %v8 = llvm.mlir.addressof @".str116" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  %v9 = arith.constant 0 : i64
  func.return %v9 : i64
}
func.func private @"slarp.gen-while"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @".str117" : !llvm.ptr
  func.call @"slarp.emit"(%v3) : (!llvm.ptr) -> ()
  func.call @"slarp.moves-push"() : () -> ()
  %v4 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v10 = func.call @"slarp.gen-as"(%v2, %v8, %v9) : (i64, i64, i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v6 : !llvm.ptr -> i64
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v12, %v13, %v14) : (i64, i64, i64) -> ()
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.check-loop-moves"(%v15) : (i64) -> ()
  %v16 = llvm.mlir.addressof @".str118" : !llvm.ptr
  func.call @"slarp.emit"(%v16) : (!llvm.ptr) -> ()
  %v17 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v17) : (i64) -> ()
  %v18 = llvm.mlir.addressof @".str119" : !llvm.ptr
  func.call @"slarp.emit"(%v18) : (!llvm.ptr) -> ()
  %v19 = func.call @"slarp.next"(%v2) : (i64) -> i64
  func.call @"slarp.gen-discard"(%v19) : (i64) -> ()
  %v20 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.check-loop-moves"(%v20) : (i64) -> ()
  func.call @"slarp.moves-merge"() : () -> ()
  %v21 = llvm.mlir.addressof @".str120" : !llvm.ptr
  func.call @"slarp.emit"(%v21) : (!llvm.ptr) -> ()
  %v22 = arith.constant 0 : i64
  func.return %v22 : i64
}
func.func private @"slarp.gen-and-or"(%v1: i64, %v2: i64, %v3: i1) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v7 = func.call @"slarp.gen-as"(%v2, %v5, %v6) : (i64, i64, i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.new-slot"(%v10) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v8 : !llvm.ptr -> i64
  %v14 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v13, %v14) : (i64, i64) -> ()
  scf.if %v3 {
  %v15 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.load %v8 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.emit-not"(%v17) : (i64) -> i64
  llvm.store %v18, %v16 : i64, !llvm.ptr
  }
  %v19 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.emit-if"(%v19) : (i64) -> ()
  func.call @"slarp.moves-push"() : () -> ()
  %v20 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v24 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v27 = func.call @"slarp.gen-as"(%v23, %v25, %v26) : (i64, i64, i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v29, %v30) : (i64, i64) -> ()
  %v31 = llvm.load %v22 : !llvm.ptr -> i64
  %v32 = llvm.load %v28 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v31, %v32, %v33) : (i64, i64, i64) -> ()
  func.call @"slarp.moves-merge"() : () -> ()
  %v34 = llvm.mlir.addressof @".str121" : !llvm.ptr
  func.call @"slarp.emit"(%v34) : (!llvm.ptr) -> ()
  %v35 = llvm.load %v12 : !llvm.ptr -> i64
  %v36 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.emit-load"(%v35, %v37) : (i64, i64) -> i64
  func.return %v38 : i64
}
func.func private @"slarp.gen-set"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v62 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v2, %v3) : (i64, i64) -> ()
  %v4 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v5 = func.call @"slarp.gen"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = func.call @"slarp.value"(%v2) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.lookup"(%v9) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v13 = llvm.load %v8 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.load %v11 : !llvm.ptr -> i64
  %v18 = arith.constant 0 : i64
  %v19 = arith.cmpi sge, %v17, %v18 : i64
  llvm.store %v19, %v20 : i1, !llvm.ptr
  scf.if %v19 {
  %v21 = llvm.mlir.addressof @"slarp.env-mut" : !llvm.ptr
  %v22 = llvm.load %v11 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v24 = llvm.load %v23 : !llvm.ptr -> i1
  llvm.store %v24, %v20 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v20 : !llvm.ptr -> i1
  scf.if %v25 {
  %v26 = llvm.load %v6 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v28 = llvm.load %v11 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v27[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v26, %v30, %v31) : (i64, i64, i64) -> ()
  %v32 = llvm.load %v6 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.type-of"(%v32) : (i64) -> i64
  %v34 = func.call @"slarp.managed"(%v33) : (i64) -> i1
  llvm.store %v34, %v35 : i1, !llvm.ptr
  %v36 = arith.constant 1 : i1
  %v37 = arith.xori %v34, %v36 : i1
  scf.if %v37 {
  %v38 = llvm.load %v6 : !llvm.ptr -> i64
  %v39 = func.call @"slarp.type-of"(%v38) : (i64) -> i64
  %v40 = func.call @"slarp.overlaps"(%v39) : (i64) -> i1
  llvm.store %v40, %v35 : i1, !llvm.ptr
  }
  %v41 = llvm.load %v35 : !llvm.ptr -> i1
  scf.if %v41 {
  %v42 = llvm.load %v11 : !llvm.ptr -> i64
  %v43 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.check-unborrowed"(%v42, %v43) : (i64, i64) -> ()
  }
  %v44 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v45 = llvm.load %v11 : !llvm.ptr -> i64
  %v46 = llvm.getelementptr %v44[%v45] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = llvm.load %v6 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.type-of"(%v48) : (i64) -> i64
  func.call @"slarp.emit-drop"(%v47, %v49) : (i64, i64) -> ()
  %v50 = llvm.load %v6 : !llvm.ptr -> i64
  %v51 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v52 = llvm.load %v11 : !llvm.ptr -> i64
  %v53 = llvm.getelementptr %v51[%v52] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v54 = llvm.load %v53 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v50, %v54) : (i64, i64) -> ()
  %v55 = llvm.mlir.addressof @"slarp.env-moved" : !llvm.ptr
  %v56 = llvm.load %v11 : !llvm.ptr -> i64
  %v57 = llvm.getelementptr %v55[%v56] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v58 = arith.constant 0 : i1
  llvm.store %v58, %v57 : i1, !llvm.ptr
  } else {
  %v59 = llvm.load %v11 : !llvm.ptr -> i64
  %v60 = arith.constant 0 : i64
  %v61 = arith.cmpi slt, %v59, %v60 : i64
  llvm.store %v61, %v62 : i1, !llvm.ptr
  scf.if %v61 {
  %v63 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v64 = llvm.load %v8 : !llvm.ptr -> i64
  %v65 = llvm.getelementptr %v63[%v64] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v66 = llvm.load %v65 : !llvm.ptr -> i64
  %v67 = llvm.mlir.addressof @"slarp.g-var" : !llvm.ptr
  %v68 = llvm.load %v67 : !llvm.ptr -> i64
  %v69 = arith.cmpi eq, %v66, %v68 : i64
  llvm.store %v69, %v62 : i1, !llvm.ptr
  }
  %v70 = llvm.load %v62 : !llvm.ptr -> i1
  scf.if %v70 {
  %v71 = llvm.load %v6 : !llvm.ptr -> i64
  %v72 = llvm.load %v16 : !llvm.ptr -> i64
  %v73 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v71, %v72, %v73) : (i64, i64, i64) -> ()
  %v74 = llvm.load %v6 : !llvm.ptr -> i64
  %v75 = llvm.load %v8 : !llvm.ptr -> i64
  %v76 = llvm.load %v16 : !llvm.ptr -> i64
  %v77 = func.call @"slarp.emit-address"(%v75, %v76) : (i64, i64) -> i64
  func.call @"slarp.emit-store"(%v74, %v77) : (i64, i64) -> ()
  } else {
  %v78 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v79 = llvm.mlir.addressof @".str122" : !llvm.ptr
  %v80 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v78, %v79, %v80) : (i64, !llvm.ptr, i64) -> ()
  }
  }
  %v81 = arith.constant 0 : i64
  func.return %v81 : i64
}
func.func private @"slarp.gen-arith"(%v1: i64, %v2: i64, %v3: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v4) : (i64, i64) -> ()
  %v5 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v8 = func.call @"slarp.gen"(%v7) : (i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  %v11 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v10, %v12, %v13) : (i64, i64, i64) -> ()
  %v14 = llvm.load %v9 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v14, %v16, %v17) : (i64, i64, i64) -> ()
  %v18 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @".str123" : !llvm.ptr
  %v21 = llvm.load %v6 : !llvm.ptr -> i64
  %v22 = llvm.load %v9 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.emit-binary"(%v19, %v3, %v20, %v21, %v22) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.return %v23 : i64
}
func.func private @"slarp.gen-compare"(%v1: i64, %v2: i64, %v3: !llvm.ptr, %v4: i1) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v5 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v5) : (i64, i64) -> ()
  %v6 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v9 = func.call @"slarp.gen"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v7 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.type-of"(%v11) : (i64) -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi eq, %v14, %v16 : i64
  llvm.store %v17, %v18 : i1, !llvm.ptr
  %v19 = arith.constant 1 : i1
  %v20 = arith.xori %v17, %v19 : i1
  scf.if %v20 {
  %v21 = llvm.load %v13 : !llvm.ptr -> i64
  %v22 = arith.constant 4 : i64
  %v23 = arith.cmpi sge, %v21, %v22 : i64
  llvm.store %v23, %v18 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v18 : !llvm.ptr -> i1
  scf.if %v24 {
  %v25 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v26 = llvm.mlir.addressof @".str124" : !llvm.ptr
  %v27 = llvm.load %v13 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v25, %v26, %v27) : (i64, !llvm.ptr, i64) -> ()
  }
  %v28 = llvm.load %v10 : !llvm.ptr -> i64
  %v29 = llvm.load %v13 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v28, %v29, %v30) : (i64, i64, i64) -> ()
  %v31 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = arith.constant 1 : i1
  %v34 = arith.xori %v4, %v33 : i1
  scf.if %v34 {
  %v35 = llvm.mlir.addressof @".str125" : !llvm.ptr
  llvm.store %v35, %v36 : !llvm.ptr, !llvm.ptr
  } else {
  %v37 = llvm.load %v13 : !llvm.ptr -> i64
  %v38 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  %v40 = arith.cmpi eq, %v37, %v39 : i64
  scf.if %v40 {
  %v41 = llvm.mlir.addressof @".str126" : !llvm.ptr
  llvm.store %v41, %v42 : !llvm.ptr, !llvm.ptr
  } else {
  %v43 = llvm.mlir.addressof @".str127" : !llvm.ptr
  llvm.store %v43, %v42 : !llvm.ptr, !llvm.ptr
  }
  %v44 = llvm.load %v42 : !llvm.ptr -> !llvm.ptr
  llvm.store %v44, %v36 : !llvm.ptr, !llvm.ptr
  }
  %v45 = llvm.load %v36 : !llvm.ptr -> !llvm.ptr
  %v46 = llvm.load %v7 : !llvm.ptr -> i64
  %v47 = llvm.load %v10 : !llvm.ptr -> i64
  %v48 = func.call @"slarp.emit-binary"(%v32, %v45, %v3, %v46, %v47) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.return %v48 : i64
}
func.func private @"slarp.gen-convert"(%v1: i64, %v2: i64, %v3: i64, %v4: i64, %v5: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = arith.constant 1 : i64
  func.call @"slarp.arity"(%v1, %v6) : (i64, i64) -> ()
  %v7 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v8 = func.call @"slarp.gen-as"(%v2, %v3, %v7) : (i64, i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"slarp.fresh"(%v4) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  %v12 = llvm.load %v9 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v12) : (i64) -> ()
  %v13 = llvm.mlir.addressof @".str128" : !llvm.ptr
  func.call @"slarp.emit"(%v13) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v3) : (i64) -> ()
  %v14 = llvm.mlir.addressof @".str129" : !llvm.ptr
  func.call @"slarp.emit"(%v14) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v4) : (i64) -> ()
  %v15 = arith.constant 10 : i8
  func.call @"slarp.put"(%v15) : (i8) -> ()
  %v16 = llvm.load %v11 : !llvm.ptr -> i64
  func.return %v16 : i64
}
func.func private @"slarp.gen-offset"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v6 = func.call @"slarp.gen"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = func.call @"slarp.type-of"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.ty-kind"(%v11) : (i64) -> i64
  %v13 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi ne, %v12, %v14 : i64
  scf.if %v15 {
  %v16 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v17 = llvm.mlir.addressof @".str130" : !llvm.ptr
  %v18 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v16, %v17, %v18) : (i64, !llvm.ptr, i64) -> ()
  }
  %v19 = llvm.load %v7 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v19, %v21, %v22) : (i64, i64, i64) -> ()
  %v23 = llvm.load %v4 : !llvm.ptr -> i64
  %v24 = llvm.load %v7 : !llvm.ptr -> i64
  %v25 = llvm.load %v10 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.ty-arg"(%v25) : (i64) -> i64
  %v27 = llvm.load %v10 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.emit-element"(%v23, %v24, %v26, %v27) : (i64, i64, i64, i64) -> i64
  func.return %v28 : i64
}
func.func private @"slarp.check-raw"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.managed"(%v2) : (i64) -> i1
  scf.if %v3 {
  %v4 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v5 = llvm.mlir.addressof @".str131" : !llvm.ptr
  func.call @"slarp.die-type"(%v4, %v5, %v2) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.gen-pointer-get"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen-offset"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v5) : (i64) -> i64
  %v7 = func.call @"slarp.ty-arg"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-raw"(%v1, %v9) : (i64, i64) -> ()
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = llvm.load %v8 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.emit-load"(%v10, %v11) : (i64, i64) -> i64
  func.return %v12 : i64
}
func.func private @"slarp.gen-pointer-set"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen-offset"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v5) : (i64) -> i64
  %v7 = func.call @"slarp.ty-arg"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-raw"(%v1, %v9) : (i64, i64) -> ()
  %v10 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v11 = func.call @"slarp.next"(%v10) : (i64) -> i64
  %v12 = llvm.load %v8 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v14 = func.call @"slarp.gen-as"(%v11, %v12, %v13) : (i64, i64, i64) -> i64
  %v15 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v14, %v15) : (i64, i64) -> ()
  %v16 = arith.constant 0 : i64
  func.return %v16 : i64
}
func.func private @"slarp.gen-array"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v50 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v63 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v72 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v78 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  llvm.store %v2, %v6 : i64, !llvm.ptr
  %v7 = func.call @"slarp.chain-len"(%v2) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = arith.constant 0 : i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  scf.while : () -> () {
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  %v12 = arith.constant 0 : i64
  %v13 = arith.cmpi ne, %v11, %v12 : i64
  scf.condition(%v13)
  } do {
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.gen"(%v14) : (i64) -> i64
  %v16 = func.call @"slarp.push-arg"(%v15) : (i64) -> i64
  %v17 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.constant 1 : i64
  %v21 = arith.subi %v19, %v20 : i64
  %v22 = llvm.getelementptr %v17[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v25 = llvm.load %v5 : !llvm.ptr -> i64
  %v26 = llvm.getelementptr %v24[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.type-of"(%v27) : (i64) -> i64
  %v29 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v23, %v28, %v29) : (i64, i64, i64) -> ()
  %v30 = llvm.load %v6 : !llvm.ptr -> i64
  %v31 = func.call @"slarp.next"(%v30) : (i64) -> i64
  llvm.store %v31, %v6 : i64, !llvm.ptr
  scf.yield
  }
  %v32 = llvm.load %v5 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  %v36 = arith.constant 0 : i64
  %v37 = arith.cmpi eq, %v35, %v36 : i64
  scf.if %v37 {
  %v38 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v39 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  llvm.store %v38, %v39 : i64, !llvm.ptr
  }
  %v40 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v41 = llvm.load %v5 : !llvm.ptr -> i64
  %v42 = llvm.getelementptr %v40[%v41] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.type-of"(%v43) : (i64) -> i64
  llvm.store %v44, %v45 : i64, !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  %v49 = arith.cmpi eq, %v46, %v48 : i64
  llvm.store %v49, %v50 : i1, !llvm.ptr
  %v51 = arith.constant 1 : i1
  %v52 = arith.xori %v49, %v51 : i1
  scf.if %v52 {
  %v53 = llvm.load %v45 : !llvm.ptr -> i64
  %v54 = func.call @"slarp.is-ref"(%v53) : (i64) -> i1
  llvm.store %v54, %v50 : i1, !llvm.ptr
  }
  %v55 = llvm.load %v50 : !llvm.ptr -> i1
  scf.if %v55 {
  %v56 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v57 = llvm.mlir.addressof @".str132" : !llvm.ptr
  %v58 = llvm.load %v45 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v56, %v57, %v58) : (i64, !llvm.ptr, i64) -> ()
  }
  %v59 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v60 = llvm.load %v59 : !llvm.ptr -> i64
  %v61 = llvm.load %v8 : !llvm.ptr -> i64
  %v62 = func.call @"slarp.emit-const"(%v60, %v61) : (i64, i64) -> i64
  llvm.store %v62, %v63 : i64, !llvm.ptr
  %v64 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v65 = llvm.load %v64 : !llvm.ptr -> i64
  %v66 = llvm.mlir.addressof @".str133" : !llvm.ptr
  %v67 = llvm.mlir.addressof @".str134" : !llvm.ptr
  %v68 = llvm.load %v63 : !llvm.ptr -> i64
  %v69 = llvm.load %v45 : !llvm.ptr -> i64
  %v70 = func.call @"slarp.emit-size"(%v69) : (i64) -> i64
  %v71 = func.call @"slarp.emit-binary"(%v65, %v66, %v67, %v68, %v70) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  llvm.store %v71, %v72 : i64, !llvm.ptr
  %v73 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v74 = llvm.load %v73 : !llvm.ptr -> i64
  %v75 = llvm.load %v45 : !llvm.ptr -> i64
  %v76 = func.call @"slarp.make-type"(%v74, %v75) : (i64, i64) -> i64
  %v77 = func.call @"slarp.fresh"(%v76) : (i64) -> i64
  llvm.store %v77, %v78 : i64, !llvm.ptr
  %v79 = llvm.mlir.addressof @".str135" : !llvm.ptr
  func.call @"slarp.emit"(%v79) : (!llvm.ptr) -> ()
  %v80 = llvm.load %v72 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v80) : (i64) -> ()
  %v81 = llvm.mlir.addressof @".str136" : !llvm.ptr
  func.call @"slarp.emit"(%v81) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v82 = llvm.load %v10 : !llvm.ptr -> i64
  %v83 = llvm.load %v8 : !llvm.ptr -> i64
  %v84 = arith.cmpi slt, %v82, %v83 : i64
  scf.condition(%v84)
  } do {
  %v85 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v86 = llvm.load %v5 : !llvm.ptr -> i64
  %v87 = llvm.load %v10 : !llvm.ptr -> i64
  %v88 = arith.addi %v86, %v87 : i64
  %v89 = llvm.getelementptr %v85[%v88] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v90 = llvm.load %v89 : !llvm.ptr -> i64
  %v91 = llvm.load %v78 : !llvm.ptr -> i64
  %v92 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v93 = llvm.load %v92 : !llvm.ptr -> i64
  %v94 = llvm.load %v10 : !llvm.ptr -> i64
  %v95 = func.call @"slarp.emit-const"(%v93, %v94) : (i64, i64) -> i64
  %v96 = llvm.load %v45 : !llvm.ptr -> i64
  %v97 = llvm.load %v78 : !llvm.ptr -> i64
  %v98 = func.call @"slarp.type-of"(%v97) : (i64) -> i64
  %v99 = func.call @"slarp.emit-element"(%v91, %v95, %v96, %v98) : (i64, i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v90, %v99) : (i64, i64) -> ()
  %v100 = llvm.load %v10 : !llvm.ptr -> i64
  %v101 = arith.constant 1 : i64
  %v102 = arith.addi %v100, %v101 : i64
  llvm.store %v102, %v10 : i64, !llvm.ptr
  scf.yield
  }
  %v103 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v104 = llvm.load %v103 : !llvm.ptr -> i64
  %v105 = llvm.load %v45 : !llvm.ptr -> i64
  %v106 = func.call @"slarp.make-type"(%v104, %v105) : (i64, i64) -> i64
  %v107 = func.call @"slarp.emit-zero"(%v106) : (i64) -> i64
  %v108 = llvm.load %v78 : !llvm.ptr -> i64
  %v109 = arith.constant 0 : i64
  %v110 = func.call @"slarp.emit-insert"(%v107, %v108, %v109) : (i64, i64, i64) -> i64
  %v111 = llvm.load %v63 : !llvm.ptr -> i64
  %v112 = arith.constant 1 : i64
  %v113 = func.call @"slarp.emit-insert"(%v110, %v111, %v112) : (i64, i64, i64) -> i64
  %v114 = llvm.load %v63 : !llvm.ptr -> i64
  %v115 = arith.constant 2 : i64
  %v116 = func.call @"slarp.emit-insert"(%v113, %v114, %v115) : (i64, i64, i64) -> i64
  func.return %v116 : i64
}
func.func private @"slarp.check-array"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.ty-kind"(%v2) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi ne, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v8 = llvm.mlir.addressof @".str137" : !llvm.ptr
  func.call @"slarp.die-type"(%v7, %v8, %v2) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.gen-array-ref"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = func.call @"slarp.is-ref"(%v8) : (i64) -> i1
  %v10 = arith.constant 1 : i1
  %v11 = arith.xori %v9, %v10 : i1
  scf.if %v11 {
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v13 = llvm.mlir.addressof @".str138" : !llvm.ptr
  %v14 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v12, %v13, %v14) : (i64, !llvm.ptr, i64) -> ()
  }
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.ty-arg"(%v15) : (i64) -> i64
  func.call @"slarp.check-array"(%v1, %v16) : (i64, i64) -> ()
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v17 : i64
}
func.func private @"slarp.emit-nth"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.emit-size"(%v3) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.make-type"(%v7, %v3) : (i64, i64) -> i64
  %v9 = func.call @"slarp.fresh"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @".str139" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v12 = llvm.mlir.addressof @".str140" : !llvm.ptr
  func.call @"slarp.emit"(%v12) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v2) : (i64) -> ()
  %v13 = llvm.mlir.addressof @".str141" : !llvm.ptr
  func.call @"slarp.emit"(%v13) : (!llvm.ptr) -> ()
  %v14 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v14) : (i64) -> ()
  %v15 = llvm.mlir.addressof @".str142" : !llvm.ptr
  func.call @"slarp.emit"(%v15) : (!llvm.ptr) -> ()
  %v16 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v16 : i64
}
func.func private @"slarp.gen-length"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen-array-ref"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.load %v4 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.type-of"(%v6) : (i64) -> i64
  %v8 = func.call @"slarp.ty-arg"(%v7) : (i64) -> i64
  %v9 = arith.constant 1 : i64
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.type-of"(%v10) : (i64) -> i64
  %v12 = func.call @"slarp.emit-member"(%v5, %v8, %v9, %v11) : (i64, i64, i64, i64) -> i64
  %v13 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.emit-load"(%v12, %v14) : (i64, i64) -> i64
  func.return %v15 : i64
}
func.func private @"slarp.gen-raw"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen-array-ref"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v5) : (i64) -> i64
  %v7 = func.call @"slarp.ty-arg"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v4 : !llvm.ptr -> i64
  %v10 = llvm.load %v8 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.type-of"(%v12) : (i64) -> i64
  %v14 = func.call @"slarp.emit-member"(%v9, %v10, %v11, %v13) : (i64, i64, i64, i64) -> i64
  %v15 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.load %v8 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.ty-arg"(%v17) : (i64) -> i64
  %v19 = func.call @"slarp.make-type"(%v16, %v18) : (i64, i64) -> i64
  %v20 = func.call @"slarp.emit-load"(%v14, %v19) : (i64, i64) -> i64
  func.return %v20 : i64
}
func.func private @"slarp.gen-nth"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = func.call @"slarp.gen-array-ref"(%v1, %v2) : (i64, i64) -> i64
  %v7 = func.call @"slarp.push-arg"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v10 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v13 = func.call @"slarp.gen-as"(%v9, %v11, %v12) : (i64, i64, i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.load %v8 : !llvm.ptr -> i64
  %v16 = llvm.load %v14 : !llvm.ptr -> i64
  %v17 = llvm.load %v8 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.type-of"(%v17) : (i64) -> i64
  %v19 = func.call @"slarp.ty-arg"(%v18) : (i64) -> i64
  %v20 = func.call @"slarp.ty-arg"(%v19) : (i64) -> i64
  %v21 = func.call @"slarp.emit-nth"(%v15, %v16, %v20) : (i64, i64, i64) -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = llvm.load %v5 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v22 : !llvm.ptr -> i64
  %v26 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.borrow-from"(%v25, %v26) : (i64, i64) -> ()
  %v27 = llvm.load %v22 : !llvm.ptr -> i64
  func.return %v27 : i64
}
func.func private @"slarp.gen-push-back"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.check-array"(%v1, %v8) : (i64, i64) -> ()
  %v9 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v10 = llvm.load %v7 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.ty-arg"(%v10) : (i64) -> i64
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v13 = func.call @"slarp.gen-as"(%v9, %v11, %v12) : (i64, i64, i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.ty-arg"(%v15) : (i64) -> i64
  %v17 = func.call @"slarp.emit-size"(%v16) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v7 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.fresh"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.mlir.addressof @".str143" : !llvm.ptr
  func.call @"slarp.emit"(%v22) : (!llvm.ptr) -> ()
  %v23 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v23) : (i64) -> ()
  %v24 = llvm.mlir.addressof @".str144" : !llvm.ptr
  func.call @"slarp.emit"(%v24) : (!llvm.ptr) -> ()
  %v25 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v25) : (i64) -> ()
  %v26 = llvm.mlir.addressof @".str145" : !llvm.ptr
  func.call @"slarp.emit"(%v26) : (!llvm.ptr) -> ()
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v27) : (i64) -> ()
  %v28 = llvm.mlir.addressof @".str146" : !llvm.ptr
  func.call @"slarp.emit"(%v28) : (!llvm.ptr) -> ()
  %v29 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v29) : (i64) -> ()
  %v30 = arith.constant 10 : i8
  func.call @"slarp.put"(%v30) : (i8) -> ()
  %v31 = llvm.load %v21 : !llvm.ptr -> i64
  %v32 = arith.constant 0 : i64
  %v33 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = llvm.load %v7 : !llvm.ptr -> i64
  %v36 = func.call @"slarp.ty-arg"(%v35) : (i64) -> i64
  %v37 = func.call @"slarp.make-type"(%v34, %v36) : (i64, i64) -> i64
  %v38 = func.call @"slarp.emit-extract"(%v31, %v32, %v37) : (i64, i64, i64) -> i64
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = llvm.load %v21 : !llvm.ptr -> i64
  %v41 = arith.constant 1 : i64
  %v42 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.emit-extract"(%v40, %v41, %v43) : (i64, i64, i64) -> i64
  llvm.store %v44, %v45 : i64, !llvm.ptr
  %v46 = llvm.load %v14 : !llvm.ptr -> i64
  %v47 = llvm.load %v39 : !llvm.ptr -> i64
  %v48 = llvm.load %v45 : !llvm.ptr -> i64
  %v49 = llvm.load %v7 : !llvm.ptr -> i64
  %v50 = func.call @"slarp.ty-arg"(%v49) : (i64) -> i64
  %v51 = llvm.load %v39 : !llvm.ptr -> i64
  %v52 = func.call @"slarp.type-of"(%v51) : (i64) -> i64
  %v53 = func.call @"slarp.emit-element"(%v47, %v48, %v50, %v52) : (i64, i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v46, %v53) : (i64, i64) -> ()
  %v54 = llvm.load %v21 : !llvm.ptr -> i64
  %v55 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v56 = llvm.load %v55 : !llvm.ptr -> i64
  %v57 = llvm.mlir.addressof @".str147" : !llvm.ptr
  %v58 = llvm.mlir.addressof @".str148" : !llvm.ptr
  %v59 = llvm.load %v45 : !llvm.ptr -> i64
  %v60 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v61 = llvm.load %v60 : !llvm.ptr -> i64
  %v62 = arith.constant 1 : i64
  %v63 = func.call @"slarp.emit-const"(%v61, %v62) : (i64, i64) -> i64
  %v64 = func.call @"slarp.emit-binary"(%v56, %v57, %v58, %v59, %v63) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  %v65 = arith.constant 1 : i64
  %v66 = func.call @"slarp.emit-insert"(%v54, %v64, %v65) : (i64, i64, i64) -> i64
  func.return %v66 : i64
}
func.func private @"slarp.gen-aset"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.type-of"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.check-array"(%v1, %v8) : (i64, i64) -> ()
  %v9 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v10 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v13 = func.call @"slarp.gen-as"(%v9, %v11, %v12) : (i64, i64, i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v16 = func.call @"slarp.next"(%v15) : (i64) -> i64
  %v17 = llvm.load %v7 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.ty-arg"(%v17) : (i64) -> i64
  %v19 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v20 = func.call @"slarp.gen-as"(%v16, %v18, %v19) : (i64, i64, i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v4 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.spill"(%v22) : (i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = llvm.load %v14 : !llvm.ptr -> i64
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.ty-arg"(%v27) : (i64) -> i64
  %v29 = func.call @"slarp.emit-nth"(%v25, %v26, %v28) : (i64, i64, i64) -> i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = llvm.load %v7 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.ty-arg"(%v32) : (i64) -> i64
  func.call @"slarp.emit-drop"(%v31, %v33) : (i64, i64) -> ()
  %v34 = llvm.load %v21 : !llvm.ptr -> i64
  %v35 = llvm.load %v30 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v34, %v35) : (i64, i64) -> ()
  %v36 = llvm.load %v24 : !llvm.ptr -> i64
  %v37 = llvm.load %v7 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.emit-load"(%v36, %v37) : (i64, i64) -> i64
  func.return %v38 : i64
}
func.func private @"slarp.check-in-place"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.check-raw"(%v1, %v2) : (i64, i64) -> ()
  %v3 = func.call @"slarp.overlaps"(%v2) : (i64) -> i1
  scf.if %v3 {
  %v4 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v5 = llvm.mlir.addressof @".str149" : !llvm.ptr
  func.call @"slarp.die-type"(%v4, %v5, %v2) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.gen-aset-ref"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = func.call @"slarp.gen-array-ref"(%v1, %v2) : (i64, i64) -> i64
  %v7 = func.call @"slarp.push-arg"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.type-of"(%v9) : (i64) -> i64
  %v11 = func.call @"slarp.ty-arg"(%v10) : (i64) -> i64
  %v12 = func.call @"slarp.ty-arg"(%v11) : (i64) -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  func.call @"slarp.check-in-place"(%v1, %v14) : (i64, i64) -> ()
  %v15 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v16 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v19 = func.call @"slarp.gen-as"(%v15, %v17, %v18) : (i64, i64, i64) -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v22 = func.call @"slarp.next"(%v21) : (i64) -> i64
  %v23 = llvm.load %v13 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v25 = func.call @"slarp.gen-as"(%v22, %v23, %v24) : (i64, i64, i64) -> i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.load %v8 : !llvm.ptr -> i64
  %v29 = llvm.load %v20 : !llvm.ptr -> i64
  %v30 = llvm.load %v13 : !llvm.ptr -> i64
  %v31 = func.call @"slarp.emit-nth"(%v28, %v29, %v30) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v27, %v31) : (i64, i64) -> ()
  %v32 = llvm.load %v5 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = arith.constant 0 : i64
  func.return %v34 : i64
}
func.func private @"slarp.size-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi eq, %v1, %v3 : i64
  llvm.store %v4, %v5 : i1, !llvm.ptr
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v4, %v6 : i1
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi eq, %v1, %v9 : i64
  llvm.store %v10, %v5 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v5 : !llvm.ptr -> i1
  scf.if %v11 {
  %v12 = arith.constant 1 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = func.call @"slarp.is-data"(%v1) : (i64) -> i1
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"slarp.type-size" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  %v19 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v20 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.cmpi eq, %v19, %v21 : i64
  scf.if %v22 {
  %v23 = arith.constant 24 : i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  } else {
  %v25 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v26 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.cmpi eq, %v25, %v27 : i64
  scf.if %v28 {
  %v29 = arith.constant 16 : i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  } else {
  %v31 = arith.constant 8 : i64
  llvm.store %v31, %v30 : i64, !llvm.ptr
  }
  %v32 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v32, %v24 : i64, !llvm.ptr
  }
  %v33 = llvm.load %v24 : !llvm.ptr -> i64
  llvm.store %v33, %v18 : i64, !llvm.ptr
  }
  %v34 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v34, %v13 : i64, !llvm.ptr
  }
  %v35 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v35 : i64
}
func.func private @"slarp.align-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi eq, %v1, %v3 : i64
  llvm.store %v4, %v5 : i1, !llvm.ptr
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v4, %v6 : i1
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi eq, %v1, %v9 : i64
  llvm.store %v10, %v5 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v5 : !llvm.ptr -> i1
  scf.if %v11 {
  %v12 = arith.constant 1 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = func.call @"slarp.is-data"(%v1) : (i64) -> i1
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"slarp.type-align" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  %v19 = arith.constant 8 : i64
  llvm.store %v19, %v18 : i64, !llvm.ptr
  }
  %v20 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v20, %v13 : i64, !llvm.ptr
  }
  %v21 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v21 : i64
}
func.func private @"slarp.round-up"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = arith.constant 1 : i64
  %v4 = arith.subi %v2, %v3 : i64
  %v5 = arith.addi %v1, %v4 : i64
  %v6 = arith.divsi %v5, %v2 : i64
  %v7 = arith.muli %v6, %v2 : i64
  func.return %v7 : i64
}
func.func private @"slarp.tag-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.type-variants" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 256 : i64
  %v6 = arith.cmpi sgt, %v4, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  llvm.store %v11, %v9 : i64, !llvm.ptr
  }
  %v12 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v12 : i64
}
func.func private @"slarp.layout-variant"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.addi %v8, %v11 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  llvm.store %v3, %v14 : i64, !llvm.ptr
  scf.while : () -> () {
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  %v16 = llvm.load %v13 : !llvm.ptr -> i64
  %v17 = arith.cmpi slt, %v15, %v16 : i64
  scf.condition(%v17)
  } do {
  %v18 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v19 = llvm.load %v7 : !llvm.ptr -> i64
  %v20 = llvm.getelementptr %v18[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.align-of"(%v23) : (i64) -> i64
  %v25 = llvm.mlir.addressof @"slarp.type-align" : !llvm.ptr
  %v26 = llvm.getelementptr %v25[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.cmpi sgt, %v24, %v27 : i64
  scf.if %v28 {
  %v29 = llvm.mlir.addressof @"slarp.type-align" : !llvm.ptr
  %v30 = llvm.getelementptr %v29[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v31 = llvm.load %v22 : !llvm.ptr -> i64
  %v32 = func.call @"slarp.align-of"(%v31) : (i64) -> i64
  llvm.store %v32, %v30 : i64, !llvm.ptr
  }
  %v33 = llvm.load %v14 : !llvm.ptr -> i64
  %v34 = llvm.load %v22 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.align-of"(%v34) : (i64) -> i64
  %v36 = func.call @"slarp.round-up"(%v33, %v35) : (i64, i64) -> i64
  %v37 = llvm.load %v22 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.size-of"(%v37) : (i64) -> i64
  %v39 = arith.addi %v36, %v38 : i64
  llvm.store %v39, %v14 : i64, !llvm.ptr
  %v40 = llvm.load %v7 : !llvm.ptr -> i64
  %v41 = arith.constant 1 : i64
  %v42 = arith.addi %v40, %v41 : i64
  llvm.store %v42, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v43 = llvm.load %v14 : !llvm.ptr -> i64
  func.return %v43 : i64
}
func.func private @"slarp.layout-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.type-variants" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.addi %v6, %v9 : i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v13 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi eq, %v12, %v14 : i64
  scf.if %v15 {
  %v16 = func.call @"slarp.tag-type"(%v1) : (i64) -> i64
  %v17 = func.call @"slarp.size-of"(%v16) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  %v19 = arith.constant 0 : i64
  llvm.store %v19, %v18 : i64, !llvm.ptr
  }
  %v20 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.mlir.addressof @"slarp.type-align" : !llvm.ptr
  %v25 = llvm.getelementptr %v24[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v21 : !llvm.ptr -> i64
  %v27 = arith.constant 0 : i64
  %v28 = arith.cmpi eq, %v26, %v27 : i64
  scf.if %v28 {
  %v29 = arith.constant 1 : i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  } else {
  %v31 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v31, %v30 : i64, !llvm.ptr
  }
  %v32 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v32, %v25 : i64, !llvm.ptr
  scf.while : () -> () {
  %v33 = llvm.load %v5 : !llvm.ptr -> i64
  %v34 = llvm.load %v11 : !llvm.ptr -> i64
  %v35 = arith.cmpi slt, %v33, %v34 : i64
  scf.condition(%v35)
  } do {
  %v36 = llvm.load %v5 : !llvm.ptr -> i64
  %v37 = llvm.load %v21 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.layout-variant"(%v1, %v36, %v37) : (i64, i64, i64) -> i64
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  %v41 = llvm.load %v23 : !llvm.ptr -> i64
  %v42 = arith.cmpi sgt, %v40, %v41 : i64
  scf.if %v42 {
  %v43 = llvm.load %v39 : !llvm.ptr -> i64
  llvm.store %v43, %v23 : i64, !llvm.ptr
  }
  %v44 = llvm.load %v5 : !llvm.ptr -> i64
  %v45 = arith.constant 1 : i64
  %v46 = arith.addi %v44, %v45 : i64
  llvm.store %v46, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v47 = llvm.mlir.addressof @"slarp.type-size" : !llvm.ptr
  %v48 = llvm.getelementptr %v47[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v49 = llvm.load %v23 : !llvm.ptr -> i64
  %v50 = llvm.mlir.addressof @"slarp.type-align" : !llvm.ptr
  %v51 = llvm.getelementptr %v50[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.round-up"(%v49, %v52) : (i64, i64) -> i64
  llvm.store %v53, %v48 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.emit-sum-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.type-align" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str150" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.mlir.addressof @"slarp.type-size" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  %v11 = arith.divsi %v9, %v10 : i64
  func.call @"slarp.emit-int"(%v11) : (i64) -> ()
  %v12 = llvm.mlir.addressof @".str151" : !llvm.ptr
  func.call @"slarp.emit"(%v12) : (!llvm.ptr) -> ()
  %v13 = llvm.load %v5 : !llvm.ptr -> i64
  %v14 = arith.constant 8 : i64
  %v15 = arith.muli %v13, %v14 : i64
  func.call @"slarp.emit-int"(%v15) : (i64) -> ()
  %v16 = llvm.mlir.addressof @".str152" : !llvm.ptr
  func.call @"slarp.emit"(%v16) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-view-type"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v9 = llvm.getelementptr %v8[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.addi %v7, %v10 : i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.ty-struct" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  scf.if %v16 {
  func.call @"slarp.emit-data-type"(%v1) : (i64) -> ()
  } else {
  %v17 = llvm.mlir.addressof @".str153" : !llvm.ptr
  func.call @"slarp.emit"(%v17) : (!llvm.ptr) -> ()
  %v18 = func.call @"slarp.tag-type"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type"(%v18) : (i64) -> ()
  scf.while : () -> () {
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  %v20 = llvm.load %v12 : !llvm.ptr -> i64
  %v21 = arith.cmpi slt, %v19, %v20 : i64
  scf.condition(%v21)
  } do {
  %v22 = llvm.mlir.addressof @".str154" : !llvm.ptr
  func.call @"slarp.emit"(%v22) : (!llvm.ptr) -> ()
  %v23 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v24 = llvm.load %v6 : !llvm.ptr -> i64
  %v25 = llvm.getelementptr %v23[%v24] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v26) : (i64) -> ()
  %v27 = llvm.load %v6 : !llvm.ptr -> i64
  %v28 = arith.constant 1 : i64
  %v29 = arith.addi %v27, %v28 : i64
  llvm.store %v29, %v6 : i64, !llvm.ptr
  scf.yield
  }
  %v30 = llvm.mlir.addressof @".str155" : !llvm.ptr
  func.call @"slarp.emit"(%v30) : (!llvm.ptr) -> ()
  }
  func.return
}
func.func private @"slarp.emit-field"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v4] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.make-type"(%v6, %v9) : (i64, i64) -> i64
  %v11 = func.call @"slarp.fresh"(%v10) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v14 = llvm.getelementptr %v13[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.subi %v4, %v15 : i64
  %v17 = func.call @"slarp.ty-kind"(%v2) : (i64) -> i64
  %v18 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.cmpi eq, %v17, %v19 : i64
  scf.if %v20 {
  %v21 = arith.constant 1 : i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  } else {
  %v23 = arith.constant 0 : i64
  llvm.store %v23, %v22 : i64, !llvm.ptr
  }
  %v24 = llvm.load %v22 : !llvm.ptr -> i64
  %v25 = arith.addi %v16, %v24 : i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = llvm.mlir.addressof @".str156" : !llvm.ptr
  func.call @"slarp.emit"(%v27) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v28 = llvm.mlir.addressof @".str157" : !llvm.ptr
  func.call @"slarp.emit"(%v28) : (!llvm.ptr) -> ()
  %v29 = llvm.load %v26 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v29) : (i64) -> ()
  %v30 = llvm.mlir.addressof @".str158" : !llvm.ptr
  func.call @"slarp.emit"(%v30) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-view-type"(%v2, %v3) : (i64, i64) -> ()
  %v31 = arith.constant 10 : i8
  func.call @"slarp.put"(%v31) : (i8) -> ()
  %v32 = llvm.load %v12 : !llvm.ptr -> i64
  func.return %v32 : i64
}
func.func private @"slarp.fill-sum"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = arith.constant 0 : i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = func.call @"slarp.emit-zero"(%v2) : (i64) -> i64
  func.call @"slarp.emit-store"(%v11, %v1) : (i64, i64) -> ()
  %v12 = func.call @"slarp.tag-type"(%v2) : (i64) -> i64
  %v13 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v14 = llvm.getelementptr %v13[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.subi %v3, %v15 : i64
  %v17 = func.call @"slarp.emit-const"(%v12, %v16) : (i64, i64) -> i64
  func.call @"slarp.emit-store"(%v17, %v1) : (i64, i64) -> ()
  scf.while : () -> () {
  %v18 = llvm.load %v10 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v20 = llvm.getelementptr %v19[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.cmpi slt, %v18, %v21 : i64
  scf.condition(%v22)
  } do {
  %v23 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v24 = llvm.load %v10 : !llvm.ptr -> i64
  %v25 = arith.addi %v4, %v24 : i64
  %v26 = llvm.getelementptr %v23[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.load %v8 : !llvm.ptr -> i64
  %v29 = llvm.load %v10 : !llvm.ptr -> i64
  %v30 = arith.addi %v28, %v29 : i64
  %v31 = func.call @"slarp.emit-field"(%v1, %v2, %v3, %v30) : (i64, i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v27, %v31) : (i64, i64) -> ()
  %v32 = llvm.load %v10 : !llvm.ptr -> i64
  %v33 = arith.constant 1 : i64
  %v34 = arith.addi %v32, %v33 : i64
  llvm.store %v34, %v10 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.emit-sum"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.new-slot"(%v1) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.fill-sum"(%v6, %v1, %v2, %v3) : (i64, i64, i64, i64) -> ()
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.emit-load"(%v7, %v1) : (i64, i64) -> i64
  func.return %v8 : i64
}
func.func private @"slarp.emit-if-variant"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @".str159" : !llvm.ptr
  %v7 = llvm.mlir.addressof @".str160" : !llvm.ptr
  %v8 = func.call @"slarp.tag-type"(%v2) : (i64) -> i64
  %v9 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.subi %v3, %v11 : i64
  %v13 = func.call @"slarp.emit-const"(%v8, %v12) : (i64, i64) -> i64
  %v14 = func.call @"slarp.emit-binary"(%v5, %v6, %v7, %v1, %v13) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.call @"slarp.emit-if"(%v14) : (i64) -> ()
  func.return
}
func.func private @"slarp.variant-managed"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.addi %v6, %v9 : i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  scf.while : () -> () {
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  %v14 = arith.cmpi slt, %v12, %v13 : i64
  llvm.store %v14, %v15 : i1, !llvm.ptr
  scf.if %v14 {
  %v16 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v17 = llvm.load %v5 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v16[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.managed"(%v19) : (i64) -> i1
  %v21 = arith.constant 1 : i1
  %v22 = arith.xori %v20, %v21 : i1
  llvm.store %v22, %v15 : i1, !llvm.ptr
  }
  %v23 = llvm.load %v15 : !llvm.ptr -> i1
  scf.condition(%v23)
  } do {
  %v24 = llvm.load %v5 : !llvm.ptr -> i64
  %v25 = arith.constant 1 : i64
  %v26 = arith.addi %v24, %v25 : i64
  llvm.store %v26, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v27 = llvm.load %v5 : !llvm.ptr -> i64
  %v28 = llvm.load %v11 : !llvm.ptr -> i64
  %v29 = arith.cmpi slt, %v27, %v28 : i64
  func.return %v29 : i1
}
func.func private @"slarp.emit-drop-or-copy-variant"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v11 = llvm.getelementptr %v10[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.addi %v9, %v12 : i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  scf.while : () -> () {
  %v15 = llvm.load %v8 : !llvm.ptr -> i64
  %v16 = llvm.load %v14 : !llvm.ptr -> i64
  %v17 = arith.cmpi slt, %v15, %v16 : i64
  scf.condition(%v17)
  } do {
  %v18 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v19 = llvm.load %v8 : !llvm.ptr -> i64
  %v20 = llvm.getelementptr %v18[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.managed"(%v23) : (i64) -> i1
  scf.if %v24 {
  %v25 = arith.constant 0 : i64
  %v26 = arith.cmpi eq, %v4, %v25 : i64
  scf.if %v26 {
  %v27 = llvm.load %v8 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.emit-field"(%v1, %v2, %v3, %v27) : (i64, i64, i64, i64) -> i64
  %v29 = llvm.load %v22 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop"(%v28, %v29) : (i64, i64) -> ()
  } else {
  %v30 = llvm.load %v8 : !llvm.ptr -> i64
  %v31 = func.call @"slarp.emit-field"(%v1, %v2, %v3, %v30) : (i64, i64, i64, i64) -> i64
  %v32 = llvm.load %v22 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.emit-copy"(%v31, %v32) : (i64, i64) -> i64
  %v34 = llvm.load %v8 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.emit-field"(%v4, %v2, %v3, %v34) : (i64, i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v33, %v35) : (i64, i64) -> ()
  }
  }
  %v36 = llvm.load %v8 : !llvm.ptr -> i64
  %v37 = arith.constant 1 : i64
  %v38 = arith.addi %v36, %v37 : i64
  llvm.store %v38, %v8 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.emit-drop-or-copy-data"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.type-variants" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.addi %v8, %v11 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = func.call @"slarp.ty-kind"(%v2) : (i64) -> i64
  %v15 = llvm.mlir.addressof @"slarp.ty-struct" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi eq, %v14, %v16 : i64
  scf.if %v17 {
  %v18 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop-or-copy-variant"(%v1, %v2, %v18, %v3) : (i64, i64, i64, i64) -> ()
  } else {
  %v19 = func.call @"slarp.tag-type"(%v2) : (i64) -> i64
  %v20 = func.call @"slarp.emit-load"(%v1, %v19) : (i64, i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  scf.while : () -> () {
  %v22 = llvm.load %v7 : !llvm.ptr -> i64
  %v23 = llvm.load %v13 : !llvm.ptr -> i64
  %v24 = arith.cmpi slt, %v22, %v23 : i64
  scf.condition(%v24)
  } do {
  %v25 = llvm.load %v7 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.variant-managed"(%v25) : (i64) -> i1
  scf.if %v26 {
  %v27 = llvm.load %v21 : !llvm.ptr -> i64
  %v28 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-if-variant"(%v27, %v2, %v28) : (i64, i64, i64) -> ()
  %v29 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop-or-copy-variant"(%v1, %v2, %v29, %v3) : (i64, i64, i64, i64) -> ()
  %v30 = llvm.mlir.addressof @".str161" : !llvm.ptr
  func.call @"slarp.emit"(%v30) : (!llvm.ptr) -> ()
  }
  %v31 = llvm.load %v7 : !llvm.ptr -> i64
  %v32 = arith.constant 1 : i64
  %v33 = arith.addi %v31, %v32 : i64
  llvm.store %v33, %v7 : i64, !llvm.ptr
  scf.yield
  }
  }
  func.return
}
func.func private @"slarp.emit-drop-data"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = arith.constant 0 : i64
  func.call @"slarp.emit-drop-or-copy-data"(%v1, %v2, %v3) : (i64, i64, i64) -> ()
  func.return
}
func.func private @"slarp.emit-copy-data"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 1 : i64
  %v6 = func.call @"slarp.emit-const"(%v4, %v5) : (i64, i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = func.call @"slarp.type-of"(%v1) : (i64) -> i64
  %v9 = func.call @"slarp.fresh"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @".str162" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  %v12 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v12) : (i64) -> ()
  %v13 = llvm.mlir.addressof @".str163" : !llvm.ptr
  func.call @"slarp.emit"(%v13) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v2) : (i64) -> ()
  %v14 = llvm.mlir.addressof @".str164" : !llvm.ptr
  func.call @"slarp.emit"(%v14) : (!llvm.ptr) -> ()
  %v15 = func.call @"slarp.emit-load"(%v1, %v2) : (i64, i64) -> i64
  %v16 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v15, %v16) : (i64, i64) -> ()
  %v17 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop-or-copy-data"(%v1, %v2, %v17) : (i64, i64, i64) -> ()
  %v18 = llvm.load %v10 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.emit-load"(%v18, %v2) : (i64, i64) -> i64
  func.return %v19 : i64
}
func.func private @"slarp.last-dot"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 1 : i64
  %v6 = arith.subi %v4, %v5 : i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  scf.while : () -> () {
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi sge, %v8, %v9 : i64
  llvm.store %v10, %v11 : i1, !llvm.ptr
  scf.if %v10 {
  %v12 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v14 = llvm.getelementptr %v13[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = llvm.load %v7 : !llvm.ptr -> i64
  %v17 = arith.addi %v15, %v16 : i64
  %v18 = llvm.getelementptr %v12[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v19 = llvm.load %v18 : !llvm.ptr -> i8
  %v20 = arith.constant 46 : i8
  %v21 = arith.cmpi ne, %v19, %v20 : i8
  llvm.store %v21, %v11 : i1, !llvm.ptr
  }
  %v22 = llvm.load %v11 : !llvm.ptr -> i1
  scf.condition(%v22)
  } do {
  %v23 = llvm.load %v7 : !llvm.ptr -> i64
  %v24 = arith.constant 1 : i64
  %v25 = arith.subi %v23, %v24 : i64
  llvm.store %v25, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v26 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v26 : i64
}
func.func private @"slarp.member-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.last-dot"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = arith.constant 4 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = arith.constant 0 : i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  scf.while : () -> () {
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi eq, %v8, %v9 : i64
  llvm.store %v10, %v11 : i1, !llvm.ptr
  scf.if %v10 {
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v12, %v14 : i64
  llvm.store %v15, %v11 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v11 : !llvm.ptr -> i1
  scf.condition(%v16)
  } do {
  %v17 = llvm.load %v5 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.is-data"(%v17) : (i64) -> i1
  llvm.store %v18, %v19 : i1, !llvm.ptr
  scf.if %v18 {
  %v20 = llvm.load %v3 : !llvm.ptr -> i64
  %v21 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v22 = llvm.load %v5 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.ty-arg"(%v22) : (i64) -> i64
  %v24 = llvm.getelementptr %v21[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = arith.cmpi eq, %v20, %v25 : i64
  llvm.store %v26, %v27 : i1, !llvm.ptr
  scf.if %v26 {
  %v28 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v29 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v30 = llvm.getelementptr %v29[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v28[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v33 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v34 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v35 = llvm.load %v5 : !llvm.ptr -> i64
  %v36 = func.call @"slarp.ty-arg"(%v35) : (i64) -> i64
  %v37 = llvm.getelementptr %v34[%v36] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = llvm.getelementptr %v33[%v38] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v40 = llvm.load %v3 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.same-bytes"(%v32, %v39, %v40) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v41, %v27 : i1, !llvm.ptr
  }
  %v42 = llvm.load %v27 : !llvm.ptr -> i1
  llvm.store %v42, %v19 : i1, !llvm.ptr
  }
  %v43 = llvm.load %v19 : !llvm.ptr -> i1
  scf.if %v43 {
  %v44 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v44, %v7 : i64, !llvm.ptr
  }
  %v45 = llvm.load %v5 : !llvm.ptr -> i64
  %v46 = arith.constant 1 : i64
  %v47 = arith.addi %v45, %v46 : i64
  llvm.store %v47, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v48 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v48 : i64
}
func.func private @"slarp.source-is-sym"(%v1: i64, %v2: i64, %v3: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v2, %v6 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v13 = llvm.getelementptr %v12[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = llvm.getelementptr %v11[%v14] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v16 = func.call @"slarp.same-bytes"(%v10, %v15, %v2) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v16, %v8 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v8 : !llvm.ptr -> i1
  func.return %v17 : i1
}
func.func private @"slarp.find-variant"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.type-variants" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.addi %v8, %v11 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v15 = llvm.mlir.addressof @"slarp.ty-struct" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi eq, %v14, %v16 : i64
  scf.if %v17 {
  %v18 = llvm.mlir.addressof @".str165" : !llvm.ptr
  %v19 = func.call @"slarp.source-is"(%v2, %v3, %v18) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v19 {
  %v20 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = arith.constant -1 : i64
  llvm.store %v22, %v21 : i64, !llvm.ptr
  }
  %v23 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  } else {
  scf.while : () -> () {
  %v25 = llvm.load %v7 : !llvm.ptr -> i64
  %v26 = llvm.load %v13 : !llvm.ptr -> i64
  %v27 = arith.cmpi slt, %v25, %v26 : i64
  llvm.store %v27, %v28 : i1, !llvm.ptr
  scf.if %v27 {
  %v29 = llvm.mlir.addressof @"slarp.variant-sym" : !llvm.ptr
  %v30 = llvm.load %v7 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.source-is-sym"(%v2, %v3, %v32) : (i64, i64, i64) -> i1
  %v34 = arith.constant 1 : i1
  %v35 = arith.xori %v33, %v34 : i1
  llvm.store %v35, %v28 : i1, !llvm.ptr
  }
  %v36 = llvm.load %v28 : !llvm.ptr -> i1
  scf.condition(%v36)
  } do {
  %v37 = llvm.load %v7 : !llvm.ptr -> i64
  %v38 = arith.constant 1 : i64
  %v39 = arith.addi %v37, %v38 : i64
  llvm.store %v39, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v40 = llvm.load %v7 : !llvm.ptr -> i64
  %v41 = llvm.load %v13 : !llvm.ptr -> i64
  %v42 = arith.cmpi slt, %v40, %v41 : i64
  scf.if %v42 {
  %v43 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v43, %v44 : i64, !llvm.ptr
  } else {
  %v45 = arith.constant -1 : i64
  llvm.store %v45, %v44 : i64, !llvm.ptr
  }
  %v46 = llvm.load %v44 : !llvm.ptr -> i64
  llvm.store %v46, %v24 : i64, !llvm.ptr
  }
  %v47 = llvm.load %v24 : !llvm.ptr -> i64
  func.return %v47 : i64
}
func.func private @"slarp.find-field"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.type-field" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.type-fields" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.addi %v8, %v11 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v15 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi eq, %v14, %v16 : i64
  scf.if %v17 {
  %v18 = arith.constant -1 : i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  } else {
  scf.while : () -> () {
  %v20 = llvm.load %v7 : !llvm.ptr -> i64
  %v21 = llvm.load %v13 : !llvm.ptr -> i64
  %v22 = arith.cmpi slt, %v20, %v21 : i64
  llvm.store %v22, %v23 : i1, !llvm.ptr
  scf.if %v22 {
  %v24 = llvm.mlir.addressof @"slarp.field-sym" : !llvm.ptr
  %v25 = llvm.load %v7 : !llvm.ptr -> i64
  %v26 = llvm.getelementptr %v24[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.source-is-sym"(%v2, %v3, %v27) : (i64, i64, i64) -> i1
  %v29 = arith.constant 1 : i1
  %v30 = arith.xori %v28, %v29 : i1
  llvm.store %v30, %v23 : i1, !llvm.ptr
  }
  %v31 = llvm.load %v23 : !llvm.ptr -> i1
  scf.condition(%v31)
  } do {
  %v32 = llvm.load %v7 : !llvm.ptr -> i64
  %v33 = arith.constant 1 : i64
  %v34 = arith.addi %v32, %v33 : i64
  llvm.store %v34, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v35 = llvm.load %v7 : !llvm.ptr -> i64
  %v36 = llvm.load %v13 : !llvm.ptr -> i64
  %v37 = arith.cmpi slt, %v35, %v36 : i64
  scf.if %v37 {
  %v38 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v38, %v39 : i64, !llvm.ptr
  } else {
  %v40 = arith.constant -1 : i64
  llvm.store %v40, %v39 : i64, !llvm.ptr
  }
  %v41 = llvm.load %v39 : !llvm.ptr -> i64
  llvm.store %v41, %v19 : i64, !llvm.ptr
  }
  %v42 = llvm.load %v19 : !llvm.ptr -> i64
  func.return %v42 : i64
}
func.func private @"slarp.field-index"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.type-field" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.subi %v2, %v5 : i64
  func.return %v6 : i64
}
func.func private @"slarp.gen-construct"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v48 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  llvm.store %v4, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = arith.constant 0 : i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.arity"(%v1, %v19) : (i64, i64) -> ()
  scf.while : () -> () {
  %v20 = llvm.load %v8 : !llvm.ptr -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi ne, %v20, %v21 : i64
  scf.condition(%v22)
  } do {
  %v23 = llvm.load %v8 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v25 = llvm.load %v12 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.load %v7 : !llvm.ptr -> i64
  %v29 = arith.subi %v27, %v28 : i64
  %v30 = arith.addi %v25, %v29 : i64
  %v31 = llvm.getelementptr %v24[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v34 = func.call @"slarp.gen-as"(%v23, %v32, %v33) : (i64, i64, i64) -> i64
  %v35 = func.call @"slarp.push-arg"(%v34) : (i64) -> i64
  %v36 = llvm.load %v8 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.next"(%v36) : (i64) -> i64
  llvm.store %v37, %v8 : i64, !llvm.ptr
  scf.yield
  }
  %v38 = llvm.load %v7 : !llvm.ptr -> i64
  %v39 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = func.call @"slarp.ty-kind"(%v2) : (i64) -> i64
  %v41 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v42 = llvm.load %v41 : !llvm.ptr -> i64
  %v43 = arith.cmpi eq, %v40, %v42 : i64
  scf.if %v43 {
  %v44 = llvm.load %v7 : !llvm.ptr -> i64
  %v45 = func.call @"slarp.emit-sum"(%v2, %v3, %v44) : (i64, i64, i64) -> i64
  llvm.store %v45, %v46 : i64, !llvm.ptr
  } else {
  %v47 = func.call @"slarp.emit-zero"(%v2) : (i64) -> i64
  llvm.store %v47, %v48 : i64, !llvm.ptr
  scf.while : () -> () {
  %v49 = llvm.load %v14 : !llvm.ptr -> i64
  %v50 = llvm.load %v18 : !llvm.ptr -> i64
  %v51 = arith.cmpi slt, %v49, %v50 : i64
  scf.condition(%v51)
  } do {
  %v52 = llvm.load %v48 : !llvm.ptr -> i64
  %v53 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v54 = llvm.load %v7 : !llvm.ptr -> i64
  %v55 = llvm.load %v14 : !llvm.ptr -> i64
  %v56 = arith.addi %v54, %v55 : i64
  %v57 = llvm.getelementptr %v53[%v56] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v58 = llvm.load %v57 : !llvm.ptr -> i64
  %v59 = llvm.load %v12 : !llvm.ptr -> i64
  %v60 = llvm.load %v14 : !llvm.ptr -> i64
  %v61 = arith.addi %v59, %v60 : i64
  %v62 = func.call @"slarp.field-index"(%v2, %v61) : (i64, i64) -> i64
  %v63 = func.call @"slarp.emit-insert"(%v52, %v58, %v62) : (i64, i64, i64) -> i64
  llvm.store %v63, %v48 : i64, !llvm.ptr
  %v64 = llvm.load %v14 : !llvm.ptr -> i64
  %v65 = arith.constant 1 : i64
  %v66 = arith.addi %v64, %v65 : i64
  llvm.store %v66, %v14 : i64, !llvm.ptr
  scf.yield
  }
  %v67 = llvm.load %v48 : !llvm.ptr -> i64
  llvm.store %v67, %v46 : i64, !llvm.ptr
  }
  %v68 = llvm.load %v46 : !llvm.ptr -> i64
  func.return %v68 : i64
}
func.func private @"slarp.gen-field"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = arith.constant 1 : i64
  func.call @"slarp.arity"(%v1, %v5) : (i64, i64) -> ()
  %v6 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.make-type"(%v7, %v2) : (i64, i64) -> i64
  %v9 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v10 = func.call @"slarp.gen-as"(%v4, %v8, %v9) : (i64, i64, i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.field-index"(%v2, %v3) : (i64, i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v17 = llvm.getelementptr %v16[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.make-type"(%v15, %v18) : (i64, i64) -> i64
  %v20 = func.call @"slarp.emit-member"(%v12, %v2, %v13, %v19) : (i64, i64, i64, i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.borrow-from"(%v22, %v23) : (i64, i64) -> ()
  %v24 = llvm.load %v21 : !llvm.ptr -> i64
  func.return %v24 : i64
}
func.func private @"slarp.gen-set-field"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v5) : (i64, i64) -> ()
  %v6 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v11 = func.call @"slarp.gen-as"(%v4, %v2, %v10) : (i64, i64, i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = func.call @"slarp.next"(%v4) : (i64) -> i64
  %v14 = llvm.load %v9 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v16 = func.call @"slarp.gen-as"(%v13, %v14, %v15) : (i64, i64, i64) -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = llvm.load %v12 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.spill"(%v18) : (i64) -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = func.call @"slarp.field-index"(%v2, %v3) : (i64, i64) -> i64
  %v23 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = llvm.load %v9 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.make-type"(%v24, %v25) : (i64, i64) -> i64
  %v27 = func.call @"slarp.emit-member"(%v21, %v2, %v22, %v26) : (i64, i64, i64, i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = llvm.load %v9 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop"(%v29, %v30) : (i64, i64) -> ()
  %v31 = llvm.load %v17 : !llvm.ptr -> i64
  %v32 = llvm.load %v28 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v31, %v32) : (i64, i64) -> ()
  %v33 = llvm.load %v20 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.emit-load"(%v33, %v2) : (i64, i64) -> i64
  func.return %v34 : i64
}
func.func private @"slarp.gen-set-field-ref"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v5) : (i64, i64) -> ()
  %v6 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.check-in-place"(%v1, %v8) : (i64, i64) -> ()
  %v9 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.make-type"(%v13, %v2) : (i64, i64) -> i64
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v16 = func.call @"slarp.gen-as"(%v4, %v14, %v15) : (i64, i64, i64) -> i64
  %v17 = func.call @"slarp.push-arg"(%v16) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = func.call @"slarp.next"(%v4) : (i64) -> i64
  %v20 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v21 = llvm.getelementptr %v20[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v24 = func.call @"slarp.gen-as"(%v19, %v22, %v23) : (i64, i64, i64) -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = llvm.load %v18 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.field-index"(%v2, %v3) : (i64, i64) -> i64
  %v29 = llvm.load %v18 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.type-of"(%v29) : (i64) -> i64
  %v31 = func.call @"slarp.emit-member"(%v27, %v2, %v28, %v30) : (i64, i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v26, %v31) : (i64, i64) -> ()
  %v32 = llvm.load %v11 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = arith.constant 0 : i64
  func.return %v34 : i64
}
func.func private @"slarp.gen-member"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v52 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v73 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v76 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v82 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v88 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v94 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v100 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.last-dot"(%v2) : (i64) -> i64
  %v6 = arith.constant 1 : i64
  %v7 = arith.addi %v5, %v6 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = llvm.load %v8 : !llvm.ptr -> i64
  %v13 = arith.addi %v11, %v12 : i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = llvm.load %v8 : !llvm.ptr -> i64
  %v19 = arith.subi %v17, %v18 : i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v14 : !llvm.ptr -> i64
  %v22 = llvm.load %v20 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.find-variant"(%v3, %v21, %v22) : (i64, i64, i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v14 : !llvm.ptr -> i64
  %v26 = llvm.load %v20 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.find-field"(%v3, %v25, %v26) : (i64, i64, i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v20 : !llvm.ptr -> i64
  %v30 = arith.constant 4 : i64
  %v31 = arith.cmpi sgt, %v29, %v30 : i64
  llvm.store %v31, %v32 : i1, !llvm.ptr
  scf.if %v31 {
  %v33 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v34 = llvm.load %v14 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v36 = llvm.mlir.addressof @".str166" : !llvm.ptr
  %v37 = arith.constant 4 : i64
  %v38 = func.call @"slarp.same-bytes"(%v35, %v36, %v37) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v38, %v32 : i1, !llvm.ptr
  }
  %v39 = llvm.load %v32 : !llvm.ptr -> i1
  llvm.store %v39, %v40 : i1, !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i1
  scf.if %v41 {
  %v42 = llvm.load %v14 : !llvm.ptr -> i64
  %v43 = arith.constant 4 : i64
  %v44 = arith.addi %v42, %v43 : i64
  %v45 = llvm.load %v20 : !llvm.ptr -> i64
  %v46 = arith.constant 4 : i64
  %v47 = arith.subi %v45, %v46 : i64
  %v48 = func.call @"slarp.find-field"(%v3, %v44, %v47) : (i64, i64, i64) -> i64
  llvm.store %v48, %v49 : i64, !llvm.ptr
  } else {
  %v50 = arith.constant -1 : i64
  llvm.store %v50, %v49 : i64, !llvm.ptr
  }
  %v51 = llvm.load %v49 : !llvm.ptr -> i64
  llvm.store %v51, %v52 : i64, !llvm.ptr
  %v53 = llvm.load %v40 : !llvm.ptr -> i1
  llvm.store %v53, %v54 : i1, !llvm.ptr
  scf.if %v53 {
  %v55 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v56 = llvm.load %v14 : !llvm.ptr -> i64
  %v57 = llvm.load %v20 : !llvm.ptr -> i64
  %v58 = arith.constant 1 : i64
  %v59 = arith.subi %v57, %v58 : i64
  %v60 = arith.addi %v56, %v59 : i64
  %v61 = llvm.getelementptr %v55[%v60] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v62 = llvm.load %v61 : !llvm.ptr -> i8
  %v63 = arith.constant 33 : i8
  %v64 = arith.cmpi eq, %v62, %v63 : i8
  llvm.store %v64, %v54 : i1, !llvm.ptr
  }
  %v65 = llvm.load %v54 : !llvm.ptr -> i1
  scf.if %v65 {
  %v66 = llvm.load %v14 : !llvm.ptr -> i64
  %v67 = arith.constant 4 : i64
  %v68 = arith.addi %v66, %v67 : i64
  %v69 = llvm.load %v20 : !llvm.ptr -> i64
  %v70 = arith.constant 5 : i64
  %v71 = arith.subi %v69, %v70 : i64
  %v72 = func.call @"slarp.find-field"(%v3, %v68, %v71) : (i64, i64, i64) -> i64
  llvm.store %v72, %v73 : i64, !llvm.ptr
  } else {
  %v74 = arith.constant -1 : i64
  llvm.store %v74, %v73 : i64, !llvm.ptr
  }
  %v75 = llvm.load %v73 : !llvm.ptr -> i64
  llvm.store %v75, %v76 : i64, !llvm.ptr
  %v77 = llvm.load %v24 : !llvm.ptr -> i64
  %v78 = arith.constant 0 : i64
  %v79 = arith.cmpi sge, %v77, %v78 : i64
  scf.if %v79 {
  %v80 = llvm.load %v24 : !llvm.ptr -> i64
  %v81 = func.call @"slarp.gen-construct"(%v1, %v3, %v80, %v4) : (i64, i64, i64, i64) -> i64
  llvm.store %v81, %v82 : i64, !llvm.ptr
  } else {
  %v83 = llvm.load %v28 : !llvm.ptr -> i64
  %v84 = arith.constant 0 : i64
  %v85 = arith.cmpi sge, %v83, %v84 : i64
  scf.if %v85 {
  %v86 = llvm.load %v28 : !llvm.ptr -> i64
  %v87 = func.call @"slarp.gen-field"(%v1, %v3, %v86, %v4) : (i64, i64, i64, i64) -> i64
  llvm.store %v87, %v88 : i64, !llvm.ptr
  } else {
  %v89 = llvm.load %v52 : !llvm.ptr -> i64
  %v90 = arith.constant 0 : i64
  %v91 = arith.cmpi sge, %v89, %v90 : i64
  scf.if %v91 {
  %v92 = llvm.load %v52 : !llvm.ptr -> i64
  %v93 = func.call @"slarp.gen-set-field"(%v1, %v3, %v92, %v4) : (i64, i64, i64, i64) -> i64
  llvm.store %v93, %v94 : i64, !llvm.ptr
  } else {
  %v95 = llvm.load %v76 : !llvm.ptr -> i64
  %v96 = arith.constant 0 : i64
  %v97 = arith.cmpi sge, %v95, %v96 : i64
  scf.if %v97 {
  %v98 = llvm.load %v76 : !llvm.ptr -> i64
  %v99 = func.call @"slarp.gen-set-field-ref"(%v1, %v3, %v98, %v4) : (i64, i64, i64, i64) -> i64
  llvm.store %v99, %v100 : i64, !llvm.ptr
  } else {
  %v101 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v102 = llvm.mlir.addressof @".str167" : !llvm.ptr
  func.call @"slarp.die-sym"(%v101, %v102, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v103 = arith.constant 0 : i64
  llvm.store %v103, %v100 : i64, !llvm.ptr
  }
  %v104 = llvm.load %v100 : !llvm.ptr -> i64
  llvm.store %v104, %v94 : i64, !llvm.ptr
  }
  %v105 = llvm.load %v94 : !llvm.ptr -> i64
  llvm.store %v105, %v88 : i64, !llvm.ptr
  }
  %v106 = llvm.load %v88 : !llvm.ptr -> i64
  llvm.store %v106, %v82 : i64, !llvm.ptr
  }
  %v107 = llvm.load %v82 : !llvm.ptr -> i64
  func.return %v107 : i64
}
func.func private @"slarp.pattern-variant"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant -1 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v6 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi eq, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v11 = func.call @"slarp.kind"(%v10) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v11, %v13 : i64
  llvm.store %v14, %v9 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v9 : !llvm.ptr -> i1
  scf.if %v15 {
  %v16 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v17 = func.call @"slarp.value"(%v16) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.last-dot"(%v19) : (i64) -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.addi %v20, %v21 : i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.load %v18 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.member-type"(%v24) : (i64) -> i64
  %v26 = arith.cmpi eq, %v25, %v2 : i64
  scf.if %v26 {
  %v27 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v28 = llvm.load %v18 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v27[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = llvm.load %v23 : !llvm.ptr -> i64
  %v32 = arith.addi %v30, %v31 : i64
  %v33 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v34 = llvm.load %v18 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = llvm.load %v23 : !llvm.ptr -> i64
  %v38 = arith.subi %v36, %v37 : i64
  %v39 = func.call @"slarp.find-variant"(%v2, %v32, %v38) : (i64, i64, i64) -> i64
  llvm.store %v39, %v4 : i64, !llvm.ptr
  }
  }
  %v40 = llvm.load %v4 : !llvm.ptr -> i64
  %v41 = arith.constant 0 : i64
  %v42 = arith.cmpi slt, %v40, %v41 : i64
  scf.if %v42 {
  %v43 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v44 = llvm.mlir.addressof @".str168" : !llvm.ptr
  func.call @"slarp.die-type"(%v43, %v44, %v2) : (i64, !llvm.ptr, i64) -> ()
  }
  %v45 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v46 = llvm.load %v4 : !llvm.ptr -> i64
  %v47 = llvm.getelementptr %v45[%v46] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  func.call @"slarp.arity"(%v1, %v48) : (i64, i64) -> ()
  %v49 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v49 : i64
}
func.func private @"slarp.check-exhaustive"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.type-variants" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.addi %v8, %v11 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = arith.constant 0 : i64
  %v15 = arith.cmpi eq, %v2, %v14 : i64
  llvm.store %v15, %v16 : i1, !llvm.ptr
  %v17 = arith.constant 1 : i1
  %v18 = arith.xori %v15, %v17 : i1
  scf.if %v18 {
  %v19 = func.call @"slarp.chain-len"(%v2) : (i64) -> i64
  %v20 = arith.constant 2 : i64
  %v21 = arith.remsi %v19, %v20 : i64
  %v22 = arith.constant 0 : i64
  %v23 = arith.cmpi ne, %v21, %v22 : i64
  llvm.store %v23, %v16 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v16 : !llvm.ptr -> i1
  scf.if %v24 {
  %v25 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v26 = llvm.mlir.addressof @".str169" : !llvm.ptr
  func.call @"slarp.die"(%v25, %v26) : (i64, !llvm.ptr) -> ()
  }
  scf.while : () -> () {
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  %v28 = llvm.load %v13 : !llvm.ptr -> i64
  %v29 = arith.cmpi slt, %v27, %v28 : i64
  scf.condition(%v29)
  } do {
  llvm.store %v2, %v30 : i64, !llvm.ptr
  %v31 = arith.constant 0 : i1
  llvm.store %v31, %v32 : i1, !llvm.ptr
  scf.while : () -> () {
  %v33 = llvm.load %v30 : !llvm.ptr -> i64
  %v34 = arith.constant 0 : i64
  %v35 = arith.cmpi ne, %v33, %v34 : i64
  scf.condition(%v35)
  } do {
  %v36 = llvm.load %v30 : !llvm.ptr -> i64
  %v37 = llvm.mlir.addressof @".str170" : !llvm.ptr
  %v38 = func.call @"slarp.node-is"(%v36, %v37) : (i64, !llvm.ptr) -> i1
  llvm.store %v38, %v39 : i1, !llvm.ptr
  %v40 = arith.constant 1 : i1
  %v41 = arith.xori %v38, %v40 : i1
  scf.if %v41 {
  %v42 = llvm.load %v7 : !llvm.ptr -> i64
  %v43 = llvm.load %v30 : !llvm.ptr -> i64
  %v44 = llvm.mlir.addressof @".str171" : !llvm.ptr
  %v45 = func.call @"slarp.node-is"(%v43, %v44) : (i64, !llvm.ptr) -> i1
  scf.if %v45 {
  %v46 = arith.constant -1 : i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  } else {
  %v48 = llvm.load %v30 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.pattern-variant"(%v48, %v3) : (i64, i64) -> i64
  llvm.store %v49, %v47 : i64, !llvm.ptr
  }
  %v50 = llvm.load %v47 : !llvm.ptr -> i64
  %v51 = arith.cmpi eq, %v42, %v50 : i64
  llvm.store %v51, %v39 : i1, !llvm.ptr
  }
  %v52 = llvm.load %v39 : !llvm.ptr -> i1
  scf.if %v52 {
  %v53 = arith.constant 1 : i1
  llvm.store %v53, %v32 : i1, !llvm.ptr
  }
  %v54 = llvm.load %v30 : !llvm.ptr -> i64
  %v55 = func.call @"slarp.next"(%v54) : (i64) -> i64
  %v56 = func.call @"slarp.next"(%v55) : (i64) -> i64
  llvm.store %v56, %v30 : i64, !llvm.ptr
  scf.yield
  }
  %v57 = llvm.load %v32 : !llvm.ptr -> i1
  %v58 = arith.constant 1 : i1
  %v59 = arith.xori %v57, %v58 : i1
  scf.if %v59 {
  %v60 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v61 = llvm.mlir.addressof @".str172" : !llvm.ptr
  %v62 = llvm.mlir.addressof @"slarp.variant-sym" : !llvm.ptr
  %v63 = llvm.load %v7 : !llvm.ptr -> i64
  %v64 = llvm.getelementptr %v62[%v63] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v65 = llvm.load %v64 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v60, %v61, %v65) : (i64, !llvm.ptr, i64) -> ()
  }
  %v66 = llvm.load %v7 : !llvm.ptr -> i64
  %v67 = arith.constant 1 : i64
  %v68 = arith.addi %v66, %v67 : i64
  llvm.store %v68, %v7 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.bind-pattern"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @".str173" : !llvm.ptr
  %v6 = func.call @"slarp.node-is"(%v1, %v5) : (i64, !llvm.ptr) -> i1
  %v7 = arith.constant 1 : i1
  %v8 = arith.xori %v6, %v7 : i1
  scf.if %v8 {
  %v9 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v10 = func.call @"slarp.next"(%v9) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = func.call @"slarp.pattern-variant"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v15 = llvm.load %v13 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  scf.while : () -> () {
  %v19 = llvm.load %v11 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi ne, %v19, %v20 : i64
  scf.condition(%v21)
  } do {
  %v22 = llvm.load %v11 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v22, %v23) : (i64, i64) -> ()
  %v24 = llvm.load %v11 : !llvm.ptr -> i64
  %v25 = llvm.mlir.addressof @".str174" : !llvm.ptr
  %v26 = func.call @"slarp.node-is"(%v24, %v25) : (i64, !llvm.ptr) -> i1
  %v27 = arith.constant 1 : i1
  %v28 = arith.xori %v26, %v27 : i1
  scf.if %v28 {
  %v29 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v30 = llvm.load %v18 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = llvm.load %v13 : !llvm.ptr -> i64
  %v35 = llvm.load %v18 : !llvm.ptr -> i64
  %v36 = func.call @"slarp.emit-field"(%v3, %v2, %v34, %v35) : (i64, i64, i64, i64) -> i64
  llvm.store %v36, %v37 : i64, !llvm.ptr
  %v38 = func.call @"slarp.type-of"(%v4) : (i64) -> i64
  %v39 = func.call @"slarp.is-ref"(%v38) : (i64) -> i1
  scf.if %v39 {
  %v40 = llvm.load %v37 : !llvm.ptr -> i64
  func.call @"slarp.borrow-from"(%v40, %v4) : (i64, i64) -> ()
  %v41 = llvm.load %v11 : !llvm.ptr -> i64
  %v42 = func.call @"slarp.value"(%v41) : (i64) -> i64
  %v43 = llvm.load %v37 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v42, %v43) : (i64, i64) -> ()
  } else {
  %v44 = llvm.load %v37 : !llvm.ptr -> i64
  %v45 = llvm.load %v33 : !llvm.ptr -> i64
  %v46 = func.call @"slarp.emit-load"(%v44, %v45) : (i64, i64) -> i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  %v48 = llvm.load %v33 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.managed"(%v48) : (i64) -> i1
  scf.if %v49 {
  %v50 = llvm.load %v33 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.emit-zero"(%v50) : (i64) -> i64
  %v52 = llvm.load %v37 : !llvm.ptr -> i64
  func.call @"slarp.emit-store"(%v51, %v52) : (i64, i64) -> ()
  }
  %v53 = llvm.load %v11 : !llvm.ptr -> i64
  %v54 = func.call @"slarp.value"(%v53) : (i64) -> i64
  %v55 = llvm.load %v47 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v54, %v55) : (i64, i64) -> ()
  }
  }
  %v56 = llvm.load %v11 : !llvm.ptr -> i64
  %v57 = func.call @"slarp.next"(%v56) : (i64) -> i64
  llvm.store %v57, %v11 : i64, !llvm.ptr
  %v58 = llvm.load %v18 : !llvm.ptr -> i64
  %v59 = arith.constant 1 : i64
  %v60 = arith.addi %v58, %v59 : i64
  llvm.store %v60, %v18 : i64, !llvm.ptr
  scf.yield
  }
  }
  func.return
}
func.func private @"slarp.gen-case"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.bind-pattern"(%v1, %v2, %v3, %v4) : (i64, i64, i64, i64) -> ()
  %v5 = func.call @"slarp.next"(%v1) : (i64) -> i64
  %v6 = func.call @"slarp.gen"(%v5) : (i64) -> i64
  func.return %v6 : i64
}
func.func private @"slarp.gen-cases"(%v1: i64, %v2: i64, %v3: i64, %v4: i64, %v5: i64, %v6: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v52 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v11 = func.call @"slarp.next"(%v10) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.constant 0 : i64
  %v15 = arith.cmpi eq, %v13, %v14 : i64
  llvm.store %v15, %v16 : i1, !llvm.ptr
  %v17 = arith.constant 1 : i1
  %v18 = arith.xori %v15, %v17 : i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @".str175" : !llvm.ptr
  %v20 = func.call @"slarp.node-is"(%v2, %v19) : (i64, !llvm.ptr) -> i1
  llvm.store %v20, %v16 : i1, !llvm.ptr
  }
  %v21 = llvm.load %v16 : !llvm.ptr -> i1
  scf.if %v21 {
  %v22 = func.call @"slarp.gen-case"(%v2, %v3, %v4, %v5) : (i64, i64, i64, i64) -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.load %v9 : !llvm.ptr -> i64
  %v25 = llvm.load %v23 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v24, %v25, %v26) : (i64, i64, i64) -> ()
  %v27 = llvm.load %v23 : !llvm.ptr -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  } else {
  %v29 = func.call @"slarp.tag-type"(%v3) : (i64) -> i64
  %v30 = func.call @"slarp.pattern-variant"(%v2, %v3) : (i64, i64) -> i64
  %v31 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v32 = llvm.getelementptr %v31[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = arith.subi %v30, %v33 : i64
  %v35 = func.call @"slarp.emit-const"(%v29, %v34) : (i64, i64) -> i64
  llvm.store %v35, %v36 : i64, !llvm.ptr
  %v37 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = llvm.mlir.addressof @".str176" : !llvm.ptr
  %v40 = llvm.mlir.addressof @".str177" : !llvm.ptr
  %v41 = llvm.load %v36 : !llvm.ptr -> i64
  %v42 = func.call @"slarp.emit-binary"(%v38, %v39, %v40, %v6, %v41) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.call @"slarp.emit-if"(%v42) : (i64) -> ()
  func.call @"slarp.moves-push"() : () -> ()
  %v43 = func.call @"slarp.gen-case"(%v2, %v3, %v4, %v5) : (i64, i64, i64, i64) -> i64
  llvm.store %v43, %v44 : i64, !llvm.ptr
  %v45 = llvm.load %v9 : !llvm.ptr -> i64
  %v46 = llvm.load %v44 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v48 = func.call @"slarp.branch-else"(%v45, %v46, %v47) : (i64, i64, i64) -> i64
  llvm.store %v48, %v49 : i64, !llvm.ptr
  %v50 = llvm.load %v12 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.gen-cases"(%v1, %v50, %v3, %v4, %v5, %v6) : (i64, i64, i64, i64, i64, i64) -> i64
  llvm.store %v51, %v52 : i64, !llvm.ptr
  %v53 = llvm.load %v9 : !llvm.ptr -> i64
  %v54 = llvm.load %v44 : !llvm.ptr -> i64
  %v55 = llvm.load %v52 : !llvm.ptr -> i64
  %v56 = llvm.load %v49 : !llvm.ptr -> i64
  %v57 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v58 = func.call @"slarp.branch-end"(%v53, %v54, %v55, %v56, %v57) : (i64, i64, i64, i64, i64) -> i64
  llvm.store %v58, %v28 : i64, !llvm.ptr
  }
  %v59 = llvm.load %v28 : !llvm.ptr -> i64
  func.return %v59 : i64
}
func.func private @"slarp.gen-match"(%v1: i64, %v2: i64, %v3: i1) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.type-of"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.is-ref"(%v9) : (i64) -> i1
  %v11 = arith.cmpi ne, %v3, %v10 : i1
  scf.if %v11 {
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  scf.if %v3 {
  %v13 = llvm.mlir.addressof @".str178" : !llvm.ptr
  llvm.store %v13, %v14 : !llvm.ptr, !llvm.ptr
  } else {
  %v15 = llvm.mlir.addressof @".str179" : !llvm.ptr
  llvm.store %v15, %v14 : !llvm.ptr, !llvm.ptr
  }
  %v16 = llvm.load %v14 : !llvm.ptr -> !llvm.ptr
  %v17 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v12, %v16, %v17) : (i64, !llvm.ptr, i64) -> ()
  }
  scf.if %v3 {
  %v18 = llvm.load %v8 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.ty-arg"(%v18) : (i64) -> i64
  llvm.store %v19, %v8 : i64, !llvm.ptr
  }
  %v20 = llvm.load %v8 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.ty-kind"(%v20) : (i64) -> i64
  %v22 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.cmpi ne, %v21, %v23 : i64
  scf.if %v24 {
  %v25 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v26 = llvm.mlir.addressof @".str180" : !llvm.ptr
  %v27 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v25, %v26, %v27) : (i64, !llvm.ptr, i64) -> ()
  }
  %v28 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v29 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-exhaustive"(%v1, %v28, %v29) : (i64, i64, i64) -> ()
  %v30 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v31, %v32 : i64, !llvm.ptr
  %v33 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  %v35 = arith.constant 1 : i1
  %v36 = arith.xori %v3, %v35 : i1
  scf.if %v36 {
  %v37 = arith.constant -1 : i64
  %v38 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v37, %v38) : (i64, i64) -> ()
  %v39 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v40 = llvm.load %v32 : !llvm.ptr -> i64
  %v41 = llvm.getelementptr %v39[%v40] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v42 = llvm.load %v41 : !llvm.ptr -> i64
  llvm.store %v42, %v34 : i64, !llvm.ptr
  }
  %v43 = llvm.load %v34 : !llvm.ptr -> i64
  %v44 = llvm.load %v8 : !llvm.ptr -> i64
  %v45 = func.call @"slarp.tag-type"(%v44) : (i64) -> i64
  %v46 = func.call @"slarp.emit-load"(%v43, %v45) : (i64, i64) -> i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  %v48 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v49 = llvm.load %v8 : !llvm.ptr -> i64
  %v50 = llvm.load %v34 : !llvm.ptr -> i64
  %v51 = llvm.load %v5 : !llvm.ptr -> i64
  %v52 = llvm.load %v47 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.gen-cases"(%v1, %v48, %v49, %v50, %v51, %v52) : (i64, i64, i64, i64, i64, i64) -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  %v55 = llvm.load %v32 : !llvm.ptr -> i64
  %v56 = llvm.load %v54 : !llvm.ptr -> i64
  %v57 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v55, %v56, %v57) : (i64, i64, i64) -> ()
  %v58 = llvm.load %v54 : !llvm.ptr -> i64
  func.return %v58 : i64
}
func.func private @"slarp.gen-call"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.cmpi ne, %v6, %v8 : i64
  scf.if %v9 {
  %v10 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v11 = llvm.mlir.addressof @".str181" : !llvm.ptr
  func.call @"slarp.die-sym"(%v10, %v11, %v2) : (i64, !llvm.ptr, i64) -> ()
  }
  %v12 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v13 = func.call @"slarp.fn-type-at"(%v12, %v2) : (i64, i64) -> i64
  %v14 = func.call @"slarp.params-of"(%v13) : (i64) -> i64
  func.call @"slarp.arity"(%v1, %v14) : (i64, i64) -> ()
  %v15 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  llvm.store %v3, %v18 : i64, !llvm.ptr
  %v19 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v20 = func.call @"slarp.fn-type-at"(%v19, %v2) : (i64, i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.ty-arg"(%v22) : (i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = arith.constant 0 : i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  scf.while : () -> () {
  %v27 = llvm.load %v18 : !llvm.ptr -> i64
  %v28 = arith.constant 0 : i64
  %v29 = arith.cmpi ne, %v27, %v28 : i64
  scf.condition(%v29)
  } do {
  %v30 = llvm.load %v18 : !llvm.ptr -> i64
  %v31 = llvm.load %v21 : !llvm.ptr -> i64
  %v32 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = llvm.load %v17 : !llvm.ptr -> i64
  %v35 = arith.subi %v33, %v34 : i64
  %v36 = func.call @"slarp.param-of"(%v31, %v35) : (i64, i64) -> i64
  %v37 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v38 = func.call @"slarp.gen-as"(%v30, %v36, %v37) : (i64, i64, i64) -> i64
  %v39 = func.call @"slarp.push-arg"(%v38) : (i64) -> i64
  %v40 = llvm.load %v18 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.next"(%v40) : (i64) -> i64
  llvm.store %v41, %v18 : i64, !llvm.ptr
  scf.yield
  }
  %v42 = llvm.load %v24 : !llvm.ptr -> i64
  %v43 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = arith.cmpi eq, %v42, %v44 : i64
  scf.if %v45 {
  %v46 = llvm.mlir.addressof @".str182" : !llvm.ptr
  func.call @"slarp.emit"(%v46) : (!llvm.ptr) -> ()
  } else {
  %v47 = llvm.load %v24 : !llvm.ptr -> i64
  %v48 = func.call @"slarp.fresh"(%v47) : (i64) -> i64
  llvm.store %v48, %v26 : i64, !llvm.ptr
  }
  %v49 = llvm.mlir.addressof @".str183" : !llvm.ptr
  func.call @"slarp.emit"(%v49) : (!llvm.ptr) -> ()
  %v50 = llvm.load %v21 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.emit-fn-link"(%v2, %v50, %v51) : (i64, i64, i64) -> ()
  %v52 = arith.constant 40 : i8
  func.call @"slarp.put"(%v52) : (i8) -> ()
  %v53 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  scf.while : () -> () {
  %v55 = llvm.load %v54 : !llvm.ptr -> i64
  %v56 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v57 = llvm.load %v56 : !llvm.ptr -> i64
  %v58 = arith.cmpi slt, %v55, %v57 : i64
  scf.condition(%v58)
  } do {
  %v59 = llvm.load %v54 : !llvm.ptr -> i64
  %v60 = llvm.load %v17 : !llvm.ptr -> i64
  %v61 = arith.cmpi sgt, %v59, %v60 : i64
  scf.if %v61 {
  %v62 = llvm.mlir.addressof @".str184" : !llvm.ptr
  func.call @"slarp.emit"(%v62) : (!llvm.ptr) -> ()
  }
  %v63 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v64 = llvm.load %v54 : !llvm.ptr -> i64
  %v65 = llvm.getelementptr %v63[%v64] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v66 = llvm.load %v65 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v66) : (i64) -> ()
  %v67 = llvm.load %v24 : !llvm.ptr -> i64
  %v68 = func.call @"slarp.is-ref"(%v67) : (i64) -> i1
  scf.if %v68 {
  %v69 = llvm.load %v26 : !llvm.ptr -> i64
  %v70 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v71 = llvm.load %v54 : !llvm.ptr -> i64
  %v72 = llvm.getelementptr %v70[%v71] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v73 = llvm.load %v72 : !llvm.ptr -> i64
  func.call @"slarp.borrow-from"(%v69, %v73) : (i64, i64) -> ()
  }
  %v74 = llvm.load %v54 : !llvm.ptr -> i64
  %v75 = arith.constant 1 : i64
  %v76 = arith.addi %v74, %v75 : i64
  llvm.store %v76, %v54 : i64, !llvm.ptr
  scf.yield
  }
  %v77 = llvm.load %v17 : !llvm.ptr -> i64
  %v78 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v77, %v78 : i64, !llvm.ptr
  %v79 = llvm.mlir.addressof @".str185" : !llvm.ptr
  func.call @"slarp.emit"(%v79) : (!llvm.ptr) -> ()
  %v80 = llvm.load %v21 : !llvm.ptr -> i64
  func.call @"slarp.emit-params"(%v80) : (i64) -> ()
  %v81 = llvm.mlir.addressof @".str186" : !llvm.ptr
  func.call @"slarp.emit"(%v81) : (!llvm.ptr) -> ()
  %v82 = llvm.load %v24 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v82) : (i64) -> ()
  %v83 = arith.constant 10 : i8
  func.call @"slarp.put"(%v83) : (i8) -> ()
  %v84 = llvm.load %v26 : !llvm.ptr -> i64
  func.return %v84 : i64
}
func.func private @"slarp.gen-list"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v41 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v48 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v55 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v62 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v70 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v78 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v89 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v96 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v103 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v110 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v117 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v124 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v132 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v140 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v148 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v156 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v164 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v172 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v183 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v194 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v201 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v208 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v215 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v222 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v228 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v238 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v243 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v253 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v258 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v265 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v272 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v279 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v286 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v293 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v300 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v307 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v315 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v326 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi ne, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v8 = func.call @"slarp.gen-call-value"(%v1, %v7) : (i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v11 = func.call @"slarp.value"(%v10) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v14 = func.call @"slarp.next"(%v13) : (i64) -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = llvm.load %v12 : !llvm.ptr -> i64
  %v17 = llvm.mlir.addressof @".str187" : !llvm.ptr
  %v18 = func.call @"slarp.sym-is"(%v16, %v17) : (i64, !llvm.ptr) -> i1
  scf.if %v18 {
  %v19 = llvm.load %v15 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.gen-do"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.load %v12 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @".str188" : !llvm.ptr
  %v24 = func.call @"slarp.sym-is"(%v22, %v23) : (i64, !llvm.ptr) -> i1
  scf.if %v24 {
  %v25 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v25) : (i64, i64) -> ()
  %v26 = llvm.load %v15 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.gen-let"(%v1, %v26) : (i64, i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  } else {
  %v29 = llvm.load %v12 : !llvm.ptr -> i64
  %v30 = llvm.mlir.addressof @".str189" : !llvm.ptr
  %v31 = func.call @"slarp.sym-is"(%v29, %v30) : (i64, !llvm.ptr) -> i1
  scf.if %v31 {
  %v32 = arith.constant 3 : i64
  func.call @"slarp.arity"(%v1, %v32) : (i64, i64) -> ()
  %v33 = llvm.load %v15 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.gen-cond"(%v1, %v33) : (i64, i64) -> i64
  llvm.store %v34, %v35 : i64, !llvm.ptr
  } else {
  %v36 = llvm.load %v12 : !llvm.ptr -> i64
  %v37 = llvm.mlir.addressof @".str190" : !llvm.ptr
  %v38 = func.call @"slarp.sym-is"(%v36, %v37) : (i64, !llvm.ptr) -> i1
  scf.if %v38 {
  %v39 = llvm.load %v15 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.gen-cond"(%v1, %v39) : (i64, i64) -> i64
  llvm.store %v40, %v41 : i64, !llvm.ptr
  } else {
  %v42 = llvm.load %v12 : !llvm.ptr -> i64
  %v43 = llvm.mlir.addressof @".str191" : !llvm.ptr
  %v44 = func.call @"slarp.sym-is"(%v42, %v43) : (i64, !llvm.ptr) -> i1
  scf.if %v44 {
  %v45 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v45) : (i64, i64) -> ()
  %v46 = llvm.load %v15 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.gen-when"(%v1, %v46) : (i64, i64) -> i64
  llvm.store %v47, %v48 : i64, !llvm.ptr
  } else {
  %v49 = llvm.load %v12 : !llvm.ptr -> i64
  %v50 = llvm.mlir.addressof @".str192" : !llvm.ptr
  %v51 = func.call @"slarp.sym-is"(%v49, %v50) : (i64, !llvm.ptr) -> i1
  scf.if %v51 {
  %v52 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v52) : (i64, i64) -> ()
  %v53 = llvm.load %v15 : !llvm.ptr -> i64
  %v54 = func.call @"slarp.gen-while"(%v1, %v53) : (i64, i64) -> i64
  llvm.store %v54, %v55 : i64, !llvm.ptr
  } else {
  %v56 = llvm.load %v12 : !llvm.ptr -> i64
  %v57 = llvm.mlir.addressof @".str193" : !llvm.ptr
  %v58 = func.call @"slarp.sym-is"(%v56, %v57) : (i64, !llvm.ptr) -> i1
  scf.if %v58 {
  %v59 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v59) : (i64, i64) -> ()
  %v60 = llvm.load %v15 : !llvm.ptr -> i64
  %v61 = func.call @"slarp.gen-set"(%v1, %v60) : (i64, i64) -> i64
  llvm.store %v61, %v62 : i64, !llvm.ptr
  } else {
  %v63 = llvm.load %v12 : !llvm.ptr -> i64
  %v64 = llvm.mlir.addressof @".str194" : !llvm.ptr
  %v65 = func.call @"slarp.sym-is"(%v63, %v64) : (i64, !llvm.ptr) -> i1
  scf.if %v65 {
  %v66 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v66) : (i64, i64) -> ()
  %v67 = llvm.load %v15 : !llvm.ptr -> i64
  %v68 = arith.constant 1 : i1
  %v69 = func.call @"slarp.gen-and-or"(%v1, %v67, %v68) : (i64, i64, i1) -> i64
  llvm.store %v69, %v70 : i64, !llvm.ptr
  } else {
  %v71 = llvm.load %v12 : !llvm.ptr -> i64
  %v72 = llvm.mlir.addressof @".str195" : !llvm.ptr
  %v73 = func.call @"slarp.sym-is"(%v71, %v72) : (i64, !llvm.ptr) -> i1
  scf.if %v73 {
  %v74 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v74) : (i64, i64) -> ()
  %v75 = llvm.load %v15 : !llvm.ptr -> i64
  %v76 = arith.constant 0 : i1
  %v77 = func.call @"slarp.gen-and-or"(%v1, %v75, %v76) : (i64, i64, i1) -> i64
  llvm.store %v77, %v78 : i64, !llvm.ptr
  } else {
  %v79 = llvm.load %v12 : !llvm.ptr -> i64
  %v80 = llvm.mlir.addressof @".str196" : !llvm.ptr
  %v81 = func.call @"slarp.sym-is"(%v79, %v80) : (i64, !llvm.ptr) -> i1
  scf.if %v81 {
  %v82 = arith.constant 1 : i64
  func.call @"slarp.arity"(%v1, %v82) : (i64, i64) -> ()
  %v83 = llvm.load %v15 : !llvm.ptr -> i64
  %v84 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v85 = llvm.load %v84 : !llvm.ptr -> i64
  %v86 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v87 = func.call @"slarp.gen-as"(%v83, %v85, %v86) : (i64, i64, i64) -> i64
  %v88 = func.call @"slarp.emit-not"(%v87) : (i64) -> i64
  llvm.store %v88, %v89 : i64, !llvm.ptr
  } else {
  %v90 = llvm.load %v12 : !llvm.ptr -> i64
  %v91 = llvm.mlir.addressof @".str197" : !llvm.ptr
  %v92 = func.call @"slarp.sym-is"(%v90, %v91) : (i64, !llvm.ptr) -> i1
  scf.if %v92 {
  %v93 = llvm.load %v15 : !llvm.ptr -> i64
  %v94 = llvm.mlir.addressof @".str198" : !llvm.ptr
  %v95 = func.call @"slarp.gen-arith"(%v1, %v93, %v94) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v95, %v96 : i64, !llvm.ptr
  } else {
  %v97 = llvm.load %v12 : !llvm.ptr -> i64
  %v98 = llvm.mlir.addressof @".str199" : !llvm.ptr
  %v99 = func.call @"slarp.sym-is"(%v97, %v98) : (i64, !llvm.ptr) -> i1
  scf.if %v99 {
  %v100 = llvm.load %v15 : !llvm.ptr -> i64
  %v101 = llvm.mlir.addressof @".str200" : !llvm.ptr
  %v102 = func.call @"slarp.gen-arith"(%v1, %v100, %v101) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v102, %v103 : i64, !llvm.ptr
  } else {
  %v104 = llvm.load %v12 : !llvm.ptr -> i64
  %v105 = llvm.mlir.addressof @".str201" : !llvm.ptr
  %v106 = func.call @"slarp.sym-is"(%v104, %v105) : (i64, !llvm.ptr) -> i1
  scf.if %v106 {
  %v107 = llvm.load %v15 : !llvm.ptr -> i64
  %v108 = llvm.mlir.addressof @".str202" : !llvm.ptr
  %v109 = func.call @"slarp.gen-arith"(%v1, %v107, %v108) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v109, %v110 : i64, !llvm.ptr
  } else {
  %v111 = llvm.load %v12 : !llvm.ptr -> i64
  %v112 = llvm.mlir.addressof @".str203" : !llvm.ptr
  %v113 = func.call @"slarp.sym-is"(%v111, %v112) : (i64, !llvm.ptr) -> i1
  scf.if %v113 {
  %v114 = llvm.load %v15 : !llvm.ptr -> i64
  %v115 = llvm.mlir.addressof @".str204" : !llvm.ptr
  %v116 = func.call @"slarp.gen-arith"(%v1, %v114, %v115) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v116, %v117 : i64, !llvm.ptr
  } else {
  %v118 = llvm.load %v12 : !llvm.ptr -> i64
  %v119 = llvm.mlir.addressof @".str205" : !llvm.ptr
  %v120 = func.call @"slarp.sym-is"(%v118, %v119) : (i64, !llvm.ptr) -> i1
  scf.if %v120 {
  %v121 = llvm.load %v15 : !llvm.ptr -> i64
  %v122 = llvm.mlir.addressof @".str206" : !llvm.ptr
  %v123 = func.call @"slarp.gen-arith"(%v1, %v121, %v122) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v123, %v124 : i64, !llvm.ptr
  } else {
  %v125 = llvm.load %v12 : !llvm.ptr -> i64
  %v126 = llvm.mlir.addressof @".str207" : !llvm.ptr
  %v127 = func.call @"slarp.sym-is"(%v125, %v126) : (i64, !llvm.ptr) -> i1
  scf.if %v127 {
  %v128 = llvm.load %v15 : !llvm.ptr -> i64
  %v129 = llvm.mlir.addressof @".str208" : !llvm.ptr
  %v130 = arith.constant 0 : i1
  %v131 = func.call @"slarp.gen-compare"(%v1, %v128, %v129, %v130) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v131, %v132 : i64, !llvm.ptr
  } else {
  %v133 = llvm.load %v12 : !llvm.ptr -> i64
  %v134 = llvm.mlir.addressof @".str209" : !llvm.ptr
  %v135 = func.call @"slarp.sym-is"(%v133, %v134) : (i64, !llvm.ptr) -> i1
  scf.if %v135 {
  %v136 = llvm.load %v15 : !llvm.ptr -> i64
  %v137 = llvm.mlir.addressof @".str210" : !llvm.ptr
  %v138 = arith.constant 0 : i1
  %v139 = func.call @"slarp.gen-compare"(%v1, %v136, %v137, %v138) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v139, %v140 : i64, !llvm.ptr
  } else {
  %v141 = llvm.load %v12 : !llvm.ptr -> i64
  %v142 = llvm.mlir.addressof @".str211" : !llvm.ptr
  %v143 = func.call @"slarp.sym-is"(%v141, %v142) : (i64, !llvm.ptr) -> i1
  scf.if %v143 {
  %v144 = llvm.load %v15 : !llvm.ptr -> i64
  %v145 = llvm.mlir.addressof @".str212" : !llvm.ptr
  %v146 = arith.constant 1 : i1
  %v147 = func.call @"slarp.gen-compare"(%v1, %v144, %v145, %v146) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v147, %v148 : i64, !llvm.ptr
  } else {
  %v149 = llvm.load %v12 : !llvm.ptr -> i64
  %v150 = llvm.mlir.addressof @".str213" : !llvm.ptr
  %v151 = func.call @"slarp.sym-is"(%v149, %v150) : (i64, !llvm.ptr) -> i1
  scf.if %v151 {
  %v152 = llvm.load %v15 : !llvm.ptr -> i64
  %v153 = llvm.mlir.addressof @".str214" : !llvm.ptr
  %v154 = arith.constant 1 : i1
  %v155 = func.call @"slarp.gen-compare"(%v1, %v152, %v153, %v154) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v155, %v156 : i64, !llvm.ptr
  } else {
  %v157 = llvm.load %v12 : !llvm.ptr -> i64
  %v158 = llvm.mlir.addressof @".str215" : !llvm.ptr
  %v159 = func.call @"slarp.sym-is"(%v157, %v158) : (i64, !llvm.ptr) -> i1
  scf.if %v159 {
  %v160 = llvm.load %v15 : !llvm.ptr -> i64
  %v161 = llvm.mlir.addressof @".str216" : !llvm.ptr
  %v162 = arith.constant 1 : i1
  %v163 = func.call @"slarp.gen-compare"(%v1, %v160, %v161, %v162) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v163, %v164 : i64, !llvm.ptr
  } else {
  %v165 = llvm.load %v12 : !llvm.ptr -> i64
  %v166 = llvm.mlir.addressof @".str217" : !llvm.ptr
  %v167 = func.call @"slarp.sym-is"(%v165, %v166) : (i64, !llvm.ptr) -> i1
  scf.if %v167 {
  %v168 = llvm.load %v15 : !llvm.ptr -> i64
  %v169 = llvm.mlir.addressof @".str218" : !llvm.ptr
  %v170 = arith.constant 1 : i1
  %v171 = func.call @"slarp.gen-compare"(%v1, %v168, %v169, %v170) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v171, %v172 : i64, !llvm.ptr
  } else {
  %v173 = llvm.load %v12 : !llvm.ptr -> i64
  %v174 = llvm.mlir.addressof @".str219" : !llvm.ptr
  %v175 = func.call @"slarp.sym-is"(%v173, %v174) : (i64, !llvm.ptr) -> i1
  scf.if %v175 {
  %v176 = llvm.load %v15 : !llvm.ptr -> i64
  %v177 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v178 = llvm.load %v177 : !llvm.ptr -> i64
  %v179 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v180 = llvm.load %v179 : !llvm.ptr -> i64
  %v181 = llvm.mlir.addressof @".str220" : !llvm.ptr
  %v182 = func.call @"slarp.gen-convert"(%v1, %v176, %v178, %v180, %v181) : (i64, i64, i64, i64, !llvm.ptr) -> i64
  llvm.store %v182, %v183 : i64, !llvm.ptr
  } else {
  %v184 = llvm.load %v12 : !llvm.ptr -> i64
  %v185 = llvm.mlir.addressof @".str221" : !llvm.ptr
  %v186 = func.call @"slarp.sym-is"(%v184, %v185) : (i64, !llvm.ptr) -> i1
  scf.if %v186 {
  %v187 = llvm.load %v15 : !llvm.ptr -> i64
  %v188 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v189 = llvm.load %v188 : !llvm.ptr -> i64
  %v190 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v191 = llvm.load %v190 : !llvm.ptr -> i64
  %v192 = llvm.mlir.addressof @".str222" : !llvm.ptr
  %v193 = func.call @"slarp.gen-convert"(%v1, %v187, %v189, %v191, %v192) : (i64, i64, i64, i64, !llvm.ptr) -> i64
  llvm.store %v193, %v194 : i64, !llvm.ptr
  } else {
  %v195 = llvm.load %v12 : !llvm.ptr -> i64
  %v196 = llvm.mlir.addressof @".str223" : !llvm.ptr
  %v197 = func.call @"slarp.sym-is"(%v195, %v196) : (i64, !llvm.ptr) -> i1
  scf.if %v197 {
  %v198 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v198) : (i64, i64) -> ()
  %v199 = llvm.load %v15 : !llvm.ptr -> i64
  %v200 = func.call @"slarp.gen-offset"(%v1, %v199) : (i64, i64) -> i64
  llvm.store %v200, %v201 : i64, !llvm.ptr
  } else {
  %v202 = llvm.load %v12 : !llvm.ptr -> i64
  %v203 = llvm.mlir.addressof @".str224" : !llvm.ptr
  %v204 = func.call @"slarp.sym-is"(%v202, %v203) : (i64, !llvm.ptr) -> i1
  scf.if %v204 {
  %v205 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v205) : (i64, i64) -> ()
  %v206 = llvm.load %v15 : !llvm.ptr -> i64
  %v207 = func.call @"slarp.gen-pointer-get"(%v1, %v206) : (i64, i64) -> i64
  llvm.store %v207, %v208 : i64, !llvm.ptr
  } else {
  %v209 = llvm.load %v12 : !llvm.ptr -> i64
  %v210 = llvm.mlir.addressof @".str225" : !llvm.ptr
  %v211 = func.call @"slarp.sym-is"(%v209, %v210) : (i64, !llvm.ptr) -> i1
  scf.if %v211 {
  %v212 = arith.constant 3 : i64
  func.call @"slarp.arity"(%v1, %v212) : (i64, i64) -> ()
  %v213 = llvm.load %v15 : !llvm.ptr -> i64
  %v214 = func.call @"slarp.gen-pointer-set"(%v1, %v213) : (i64, i64) -> i64
  llvm.store %v214, %v215 : i64, !llvm.ptr
  } else {
  %v216 = llvm.load %v12 : !llvm.ptr -> i64
  %v217 = llvm.mlir.addressof @".str226" : !llvm.ptr
  %v218 = func.call @"slarp.sym-is"(%v216, %v217) : (i64, !llvm.ptr) -> i1
  scf.if %v218 {
  %v219 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v219) : (i64, i64) -> ()
  %v220 = llvm.load %v15 : !llvm.ptr -> i64
  %v221 = func.call @"slarp.gen-the"(%v1, %v220) : (i64, i64) -> i64
  llvm.store %v221, %v222 : i64, !llvm.ptr
  } else {
  %v223 = llvm.load %v12 : !llvm.ptr -> i64
  %v224 = llvm.mlir.addressof @".str227" : !llvm.ptr
  %v225 = func.call @"slarp.sym-is"(%v223, %v224) : (i64, !llvm.ptr) -> i1
  scf.if %v225 {
  %v226 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v226) : (i64, i64) -> ()
  %v227 = func.call @"slarp.gen-fn"(%v1) : (i64) -> i64
  llvm.store %v227, %v228 : i64, !llvm.ptr
  } else {
  %v229 = llvm.load %v12 : !llvm.ptr -> i64
  %v230 = llvm.mlir.addressof @".str228" : !llvm.ptr
  %v231 = func.call @"slarp.sym-is"(%v229, %v230) : (i64, !llvm.ptr) -> i1
  scf.if %v231 {
  %v232 = llvm.load %v15 : !llvm.ptr -> i64
  %v233 = arith.constant 0 : i64
  %v234 = arith.cmpi eq, %v232, %v233 : i64
  scf.if %v234 {
  %v235 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v236 = llvm.mlir.addressof @".str229" : !llvm.ptr
  func.call @"slarp.die"(%v235, %v236) : (i64, !llvm.ptr) -> ()
  %v237 = arith.constant 0 : i64
  llvm.store %v237, %v238 : i64, !llvm.ptr
  } else {
  %v239 = llvm.load %v15 : !llvm.ptr -> i64
  %v240 = arith.constant 0 : i1
  %v241 = func.call @"slarp.gen-match"(%v1, %v239, %v240) : (i64, i64, i1) -> i64
  llvm.store %v241, %v238 : i64, !llvm.ptr
  }
  %v242 = llvm.load %v238 : !llvm.ptr -> i64
  llvm.store %v242, %v243 : i64, !llvm.ptr
  } else {
  %v244 = llvm.load %v12 : !llvm.ptr -> i64
  %v245 = llvm.mlir.addressof @".str230" : !llvm.ptr
  %v246 = func.call @"slarp.sym-is"(%v244, %v245) : (i64, !llvm.ptr) -> i1
  scf.if %v246 {
  %v247 = llvm.load %v15 : !llvm.ptr -> i64
  %v248 = arith.constant 0 : i64
  %v249 = arith.cmpi eq, %v247, %v248 : i64
  scf.if %v249 {
  %v250 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v251 = llvm.mlir.addressof @".str231" : !llvm.ptr
  func.call @"slarp.die"(%v250, %v251) : (i64, !llvm.ptr) -> ()
  %v252 = arith.constant 0 : i64
  llvm.store %v252, %v253 : i64, !llvm.ptr
  } else {
  %v254 = llvm.load %v15 : !llvm.ptr -> i64
  %v255 = arith.constant 1 : i1
  %v256 = func.call @"slarp.gen-match"(%v1, %v254, %v255) : (i64, i64, i1) -> i64
  llvm.store %v256, %v253 : i64, !llvm.ptr
  }
  %v257 = llvm.load %v253 : !llvm.ptr -> i64
  llvm.store %v257, %v258 : i64, !llvm.ptr
  } else {
  %v259 = llvm.load %v12 : !llvm.ptr -> i64
  %v260 = llvm.mlir.addressof @".str232" : !llvm.ptr
  %v261 = func.call @"slarp.sym-is"(%v259, %v260) : (i64, !llvm.ptr) -> i1
  scf.if %v261 {
  %v262 = arith.constant 1 : i64
  func.call @"slarp.arity"(%v1, %v262) : (i64, i64) -> ()
  %v263 = llvm.load %v15 : !llvm.ptr -> i64
  %v264 = func.call @"slarp.gen-length"(%v1, %v263) : (i64, i64) -> i64
  llvm.store %v264, %v265 : i64, !llvm.ptr
  } else {
  %v266 = llvm.load %v12 : !llvm.ptr -> i64
  %v267 = llvm.mlir.addressof @".str233" : !llvm.ptr
  %v268 = func.call @"slarp.sym-is"(%v266, %v267) : (i64, !llvm.ptr) -> i1
  scf.if %v268 {
  %v269 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v269) : (i64, i64) -> ()
  %v270 = llvm.load %v15 : !llvm.ptr -> i64
  %v271 = func.call @"slarp.gen-nth"(%v1, %v270) : (i64, i64) -> i64
  llvm.store %v271, %v272 : i64, !llvm.ptr
  } else {
  %v273 = llvm.load %v12 : !llvm.ptr -> i64
  %v274 = llvm.mlir.addressof @".str234" : !llvm.ptr
  %v275 = func.call @"slarp.sym-is"(%v273, %v274) : (i64, !llvm.ptr) -> i1
  scf.if %v275 {
  %v276 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v276) : (i64, i64) -> ()
  %v277 = llvm.load %v15 : !llvm.ptr -> i64
  %v278 = func.call @"slarp.gen-push-back"(%v1, %v277) : (i64, i64) -> i64
  llvm.store %v278, %v279 : i64, !llvm.ptr
  } else {
  %v280 = llvm.load %v12 : !llvm.ptr -> i64
  %v281 = llvm.mlir.addressof @".str235" : !llvm.ptr
  %v282 = func.call @"slarp.sym-is"(%v280, %v281) : (i64, !llvm.ptr) -> i1
  scf.if %v282 {
  %v283 = arith.constant 3 : i64
  func.call @"slarp.arity"(%v1, %v283) : (i64, i64) -> ()
  %v284 = llvm.load %v15 : !llvm.ptr -> i64
  %v285 = func.call @"slarp.gen-aset"(%v1, %v284) : (i64, i64) -> i64
  llvm.store %v285, %v286 : i64, !llvm.ptr
  } else {
  %v287 = llvm.load %v12 : !llvm.ptr -> i64
  %v288 = llvm.mlir.addressof @".str236" : !llvm.ptr
  %v289 = func.call @"slarp.sym-is"(%v287, %v288) : (i64, !llvm.ptr) -> i1
  scf.if %v289 {
  %v290 = arith.constant 3 : i64
  func.call @"slarp.arity"(%v1, %v290) : (i64, i64) -> ()
  %v291 = llvm.load %v15 : !llvm.ptr -> i64
  %v292 = func.call @"slarp.gen-aset-ref"(%v1, %v291) : (i64, i64) -> i64
  llvm.store %v292, %v293 : i64, !llvm.ptr
  } else {
  %v294 = llvm.load %v12 : !llvm.ptr -> i64
  %v295 = llvm.mlir.addressof @".str237" : !llvm.ptr
  %v296 = func.call @"slarp.sym-is"(%v294, %v295) : (i64, !llvm.ptr) -> i1
  scf.if %v296 {
  %v297 = arith.constant 1 : i64
  func.call @"slarp.arity"(%v1, %v297) : (i64, i64) -> ()
  %v298 = llvm.load %v15 : !llvm.ptr -> i64
  %v299 = func.call @"slarp.gen-raw"(%v1, %v298) : (i64, i64) -> i64
  llvm.store %v299, %v300 : i64, !llvm.ptr
  } else {
  %v301 = llvm.load %v12 : !llvm.ptr -> i64
  %v302 = func.call @"slarp.lookup"(%v301) : (i64) -> i64
  %v303 = arith.constant 0 : i64
  %v304 = arith.cmpi sge, %v302, %v303 : i64
  scf.if %v304 {
  %v305 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v306 = func.call @"slarp.gen-call-value"(%v1, %v305) : (i64, i64) -> i64
  llvm.store %v306, %v307 : i64, !llvm.ptr
  } else {
  %v308 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v309 = llvm.load %v12 : !llvm.ptr -> i64
  %v310 = llvm.getelementptr %v308[%v309] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v311 = llvm.load %v310 : !llvm.ptr -> i64
  %v312 = llvm.mlir.addressof @"slarp.g-none" : !llvm.ptr
  %v313 = llvm.load %v312 : !llvm.ptr -> i64
  %v314 = arith.cmpi eq, %v311, %v313 : i64
  llvm.store %v314, %v315 : i1, !llvm.ptr
  scf.if %v314 {
  %v316 = llvm.load %v12 : !llvm.ptr -> i64
  %v317 = func.call @"slarp.member-type"(%v316) : (i64) -> i64
  %v318 = arith.constant 0 : i64
  %v319 = arith.cmpi ne, %v317, %v318 : i64
  llvm.store %v319, %v315 : i1, !llvm.ptr
  }
  %v320 = llvm.load %v315 : !llvm.ptr -> i1
  scf.if %v320 {
  %v321 = llvm.load %v12 : !llvm.ptr -> i64
  %v322 = llvm.load %v12 : !llvm.ptr -> i64
  %v323 = func.call @"slarp.member-type"(%v322) : (i64) -> i64
  %v324 = llvm.load %v15 : !llvm.ptr -> i64
  %v325 = func.call @"slarp.gen-member"(%v1, %v321, %v323, %v324) : (i64, i64, i64, i64) -> i64
  llvm.store %v325, %v326 : i64, !llvm.ptr
  } else {
  %v327 = llvm.load %v12 : !llvm.ptr -> i64
  %v328 = llvm.load %v15 : !llvm.ptr -> i64
  %v329 = func.call @"slarp.gen-call"(%v1, %v327, %v328) : (i64, i64, i64) -> i64
  llvm.store %v329, %v326 : i64, !llvm.ptr
  }
  %v330 = llvm.load %v326 : !llvm.ptr -> i64
  llvm.store %v330, %v307 : i64, !llvm.ptr
  }
  %v331 = llvm.load %v307 : !llvm.ptr -> i64
  llvm.store %v331, %v300 : i64, !llvm.ptr
  }
  %v332 = llvm.load %v300 : !llvm.ptr -> i64
  llvm.store %v332, %v293 : i64, !llvm.ptr
  }
  %v333 = llvm.load %v293 : !llvm.ptr -> i64
  llvm.store %v333, %v286 : i64, !llvm.ptr
  }
  %v334 = llvm.load %v286 : !llvm.ptr -> i64
  llvm.store %v334, %v279 : i64, !llvm.ptr
  }
  %v335 = llvm.load %v279 : !llvm.ptr -> i64
  llvm.store %v335, %v272 : i64, !llvm.ptr
  }
  %v336 = llvm.load %v272 : !llvm.ptr -> i64
  llvm.store %v336, %v265 : i64, !llvm.ptr
  }
  %v337 = llvm.load %v265 : !llvm.ptr -> i64
  llvm.store %v337, %v258 : i64, !llvm.ptr
  }
  %v338 = llvm.load %v258 : !llvm.ptr -> i64
  llvm.store %v338, %v243 : i64, !llvm.ptr
  }
  %v339 = llvm.load %v243 : !llvm.ptr -> i64
  llvm.store %v339, %v228 : i64, !llvm.ptr
  }
  %v340 = llvm.load %v228 : !llvm.ptr -> i64
  llvm.store %v340, %v222 : i64, !llvm.ptr
  }
  %v341 = llvm.load %v222 : !llvm.ptr -> i64
  llvm.store %v341, %v215 : i64, !llvm.ptr
  }
  %v342 = llvm.load %v215 : !llvm.ptr -> i64
  llvm.store %v342, %v208 : i64, !llvm.ptr
  }
  %v343 = llvm.load %v208 : !llvm.ptr -> i64
  llvm.store %v343, %v201 : i64, !llvm.ptr
  }
  %v344 = llvm.load %v201 : !llvm.ptr -> i64
  llvm.store %v344, %v194 : i64, !llvm.ptr
  }
  %v345 = llvm.load %v194 : !llvm.ptr -> i64
  llvm.store %v345, %v183 : i64, !llvm.ptr
  }
  %v346 = llvm.load %v183 : !llvm.ptr -> i64
  llvm.store %v346, %v172 : i64, !llvm.ptr
  }
  %v347 = llvm.load %v172 : !llvm.ptr -> i64
  llvm.store %v347, %v164 : i64, !llvm.ptr
  }
  %v348 = llvm.load %v164 : !llvm.ptr -> i64
  llvm.store %v348, %v156 : i64, !llvm.ptr
  }
  %v349 = llvm.load %v156 : !llvm.ptr -> i64
  llvm.store %v349, %v148 : i64, !llvm.ptr
  }
  %v350 = llvm.load %v148 : !llvm.ptr -> i64
  llvm.store %v350, %v140 : i64, !llvm.ptr
  }
  %v351 = llvm.load %v140 : !llvm.ptr -> i64
  llvm.store %v351, %v132 : i64, !llvm.ptr
  }
  %v352 = llvm.load %v132 : !llvm.ptr -> i64
  llvm.store %v352, %v124 : i64, !llvm.ptr
  }
  %v353 = llvm.load %v124 : !llvm.ptr -> i64
  llvm.store %v353, %v117 : i64, !llvm.ptr
  }
  %v354 = llvm.load %v117 : !llvm.ptr -> i64
  llvm.store %v354, %v110 : i64, !llvm.ptr
  }
  %v355 = llvm.load %v110 : !llvm.ptr -> i64
  llvm.store %v355, %v103 : i64, !llvm.ptr
  }
  %v356 = llvm.load %v103 : !llvm.ptr -> i64
  llvm.store %v356, %v96 : i64, !llvm.ptr
  }
  %v357 = llvm.load %v96 : !llvm.ptr -> i64
  llvm.store %v357, %v89 : i64, !llvm.ptr
  }
  %v358 = llvm.load %v89 : !llvm.ptr -> i64
  llvm.store %v358, %v78 : i64, !llvm.ptr
  }
  %v359 = llvm.load %v78 : !llvm.ptr -> i64
  llvm.store %v359, %v70 : i64, !llvm.ptr
  }
  %v360 = llvm.load %v70 : !llvm.ptr -> i64
  llvm.store %v360, %v62 : i64, !llvm.ptr
  }
  %v361 = llvm.load %v62 : !llvm.ptr -> i64
  llvm.store %v361, %v55 : i64, !llvm.ptr
  }
  %v362 = llvm.load %v55 : !llvm.ptr -> i64
  llvm.store %v362, %v48 : i64, !llvm.ptr
  }
  %v363 = llvm.load %v48 : !llvm.ptr -> i64
  llvm.store %v363, %v41 : i64, !llvm.ptr
  }
  %v364 = llvm.load %v41 : !llvm.ptr -> i64
  llvm.store %v364, %v35 : i64, !llvm.ptr
  }
  %v365 = llvm.load %v35 : !llvm.ptr -> i64
  llvm.store %v365, %v28 : i64, !llvm.ptr
  }
  %v366 = llvm.load %v28 : !llvm.ptr -> i64
  llvm.store %v366, %v21 : i64, !llvm.ptr
  }
  %v367 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v367, %v9 : i64, !llvm.ptr
  }
  %v368 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v368 : i64
}
func.func private @"slarp.emit-helper"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  scf.if %v5 {
  %v6 = arith.constant 1 : i1
  %v7 = llvm.mlir.addressof @"slarp.fn-values" : !llvm.ptr
  llvm.store %v6, %v7 : i1, !llvm.ptr
  %v8 = llvm.mlir.addressof @".str238" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  } else {
  func.call @"slarp.emit-int"(%v1) : (i64) -> ()
  }
  func.return
}
func.func private @"slarp.check-not-captured"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.capture-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi slt, %v1, %v4 : i64
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @".str239" : !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.env-sym" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v2, %v6, %v9) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.is-form"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.form-of"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.f-call" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi ne, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  scf.if %v5 {
  %v7 = func.call @"slarp.form-of"(%v1) : (i64) -> i64
  %v8 = llvm.mlir.addressof @"slarp.f-member" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi ne, %v7, %v9 : i64
  llvm.store %v10, %v6 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v6 : !llvm.ptr -> i1
  func.return %v11 : i1
}
func.func private @"slarp.is-bound"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi slt, %v4, %v6 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = llvm.mlir.addressof @"slarp.bound-sym" : !llvm.ptr
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v9[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi ne, %v12, %v1 : i64
  llvm.store %v13, %v8 : i1, !llvm.ptr
  }
  %v14 = llvm.load %v8 : !llvm.ptr -> i1
  scf.condition(%v14)
  } do {
  %v15 = llvm.load %v3 : !llvm.ptr -> i64
  %v16 = arith.constant 1 : i64
  %v17 = arith.addi %v15, %v16 : i64
  llvm.store %v17, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v18 = llvm.load %v3 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi slt, %v18, %v20 : i64
  func.return %v21 : i1
}
func.func private @"slarp.bind-name"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.max-env" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v7, %v9) : (i64, i64) -> ()
  %v10 = llvm.mlir.addressof @"slarp.bound-sym" : !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v10[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = func.call @"slarp.value"(%v1) : (i64) -> i64
  llvm.store %v14, %v13 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  %v19 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  llvm.store %v18, %v19 : i64, !llvm.ptr
  }
  func.return
}
func.func private @"slarp.capture"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.is-bound"(%v2) : (i64) -> i1
  %v4 = arith.constant 1 : i1
  %v5 = arith.xori %v3, %v4 : i1
  llvm.store %v5, %v6 : i1, !llvm.ptr
  scf.if %v5 {
  %v7 = func.call @"slarp.lookup"(%v2) : (i64) -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi sge, %v7, %v8 : i64
  llvm.store %v9, %v6 : i1, !llvm.ptr
  }
  %v10 = llvm.load %v6 : !llvm.ptr -> i1
  llvm.store %v10, %v11 : i1, !llvm.ptr
  scf.if %v10 {
  %v12 = llvm.mlir.addressof @".str240" : !llvm.ptr
  %v13 = func.call @"slarp.sym-is"(%v2, %v12) : (i64, !llvm.ptr) -> i1
  llvm.store %v13, %v14 : i1, !llvm.ptr
  %v15 = arith.constant 1 : i1
  %v16 = arith.xori %v13, %v15 : i1
  scf.if %v16 {
  %v17 = llvm.mlir.addressof @".str241" : !llvm.ptr
  %v18 = func.call @"slarp.sym-is"(%v2, %v17) : (i64, !llvm.ptr) -> i1
  llvm.store %v18, %v14 : i1, !llvm.ptr
  }
  %v19 = llvm.load %v14 : !llvm.ptr -> i1
  %v20 = arith.constant 1 : i1
  %v21 = arith.xori %v19, %v20 : i1
  llvm.store %v21, %v11 : i1, !llvm.ptr
  }
  %v22 = llvm.load %v11 : !llvm.ptr -> i1
  scf.if %v22 {
  %v23 = llvm.mlir.addressof @"slarp.scan-base" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  scf.while : () -> () {
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = arith.cmpi slt, %v26, %v28 : i64
  llvm.store %v29, %v30 : i1, !llvm.ptr
  scf.if %v29 {
  %v31 = llvm.mlir.addressof @"slarp.cap-sym" : !llvm.ptr
  %v32 = llvm.load %v25 : !llvm.ptr -> i64
  %v33 = llvm.getelementptr %v31[%v32] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi ne, %v34, %v2 : i64
  llvm.store %v35, %v30 : i1, !llvm.ptr
  }
  %v36 = llvm.load %v30 : !llvm.ptr -> i1
  scf.condition(%v36)
  } do {
  %v37 = llvm.load %v25 : !llvm.ptr -> i64
  %v38 = arith.constant 1 : i64
  %v39 = arith.addi %v37, %v38 : i64
  llvm.store %v39, %v25 : i64, !llvm.ptr
  scf.yield
  }
  %v40 = llvm.load %v25 : !llvm.ptr -> i64
  %v41 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  %v42 = llvm.load %v41 : !llvm.ptr -> i64
  %v43 = arith.cmpi eq, %v40, %v42 : i64
  scf.if %v43 {
  %v44 = llvm.load %v25 : !llvm.ptr -> i64
  %v45 = llvm.mlir.addressof @"slarp.max-caps" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v44, %v46) : (i64, i64) -> ()
  %v47 = llvm.mlir.addressof @"slarp.cap-sym" : !llvm.ptr
  %v48 = llvm.load %v25 : !llvm.ptr -> i64
  %v49 = llvm.getelementptr %v47[%v48] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v49 : i64, !llvm.ptr
  %v50 = llvm.mlir.addressof @"slarp.cap-node" : !llvm.ptr
  %v51 = llvm.load %v25 : !llvm.ptr -> i64
  %v52 = llvm.getelementptr %v50[%v51] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v52 : i64, !llvm.ptr
  %v53 = llvm.load %v25 : !llvm.ptr -> i64
  %v54 = arith.constant 1 : i64
  %v55 = arith.addi %v53, %v54 : i64
  %v56 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  llvm.store %v55, %v56 : i64, !llvm.ptr
  }
  }
  func.return
}
func.func private @"slarp.scan"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = func.call @"slarp.value"(%v1) : (i64) -> i64
  func.call @"slarp.capture"(%v1, %v8) : (i64, i64) -> ()
  } else {
  %v9 = llvm.load %v3 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.k-ref" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi eq, %v9, %v11 : i64
  llvm.store %v12, %v13 : i1, !llvm.ptr
  %v14 = arith.constant 1 : i1
  %v15 = arith.xori %v12, %v14 : i1
  scf.if %v15 {
  %v16 = llvm.load %v3 : !llvm.ptr -> i64
  %v17 = llvm.mlir.addressof @"slarp.k-copy" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.cmpi eq, %v16, %v18 : i64
  llvm.store %v19, %v13 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v13 : !llvm.ptr -> i1
  scf.if %v20 {
  %v21 = func.call @"slarp.value"(%v1) : (i64) -> i64
  func.call @"slarp.scan"(%v21) : (i64) -> ()
  } else {
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.cmpi eq, %v22, %v24 : i64
  scf.if %v25 {
  %v26 = func.call @"slarp.value"(%v1) : (i64) -> i64
  func.call @"slarp.scan-all"(%v26) : (i64) -> ()
  } else {
  %v27 = llvm.load %v3 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = arith.cmpi eq, %v27, %v29 : i64
  llvm.store %v30, %v31 : i1, !llvm.ptr
  scf.if %v30 {
  %v32 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v33 = arith.constant 0 : i64
  %v34 = arith.cmpi ne, %v32, %v33 : i64
  llvm.store %v34, %v31 : i1, !llvm.ptr
  }
  %v35 = llvm.load %v31 : !llvm.ptr -> i1
  scf.if %v35 {
  %v36 = func.call @"slarp.value"(%v1) : (i64) -> i64
  func.call @"slarp.scan-list"(%v36) : (i64) -> ()
  } else {
  }
  }
  }
  }
  func.return
}
func.func private @"slarp.scan-all"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  scf.while : () -> () {
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi ne, %v3, %v4 : i64
  scf.condition(%v5)
  } do {
  %v6 = llvm.load %v2 : !llvm.ptr -> i64
  func.call @"slarp.scan"(%v6) : (i64) -> ()
  %v7 = llvm.load %v2 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.next"(%v7) : (i64) -> i64
  llvm.store %v8, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.scan-let"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  scf.if %v5 {
  %v6 = func.call @"slarp.value"(%v1) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  } else {
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v7 : i64, !llvm.ptr
  }
  %v9 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  scf.while : () -> () {
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 0 : i64
  %v13 = arith.cmpi ne, %v11, %v12 : i64
  scf.condition(%v13)
  } do {
  %v14 = llvm.load %v10 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.next"(%v14) : (i64) -> i64
  func.call @"slarp.scan"(%v15) : (i64) -> ()
  %v16 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.bind-name"(%v16) : (i64) -> ()
  %v17 = llvm.load %v10 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.next"(%v17) : (i64) -> i64
  %v19 = func.call @"slarp.next"(%v18) : (i64) -> i64
  llvm.store %v19, %v10 : i64, !llvm.ptr
  scf.yield
  }
  %v20 = func.call @"slarp.next"(%v1) : (i64) -> i64
  func.call @"slarp.scan-all"(%v20) : (i64) -> ()
  func.return
}
func.func private @"slarp.scan-cases"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  scf.while : () -> () {
  %v6 = llvm.load %v2 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi ne, %v6, %v7 : i64
  scf.condition(%v8)
  } do {
  %v9 = llvm.load %v2 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.kind"(%v9) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi eq, %v10, %v12 : i64
  scf.if %v13 {
  %v14 = llvm.load %v2 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.value"(%v14) : (i64) -> i64
  %v16 = func.call @"slarp.next"(%v15) : (i64) -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  scf.while : () -> () {
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi ne, %v18, %v19 : i64
  scf.condition(%v20)
  } do {
  %v21 = llvm.load %v17 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @".str242" : !llvm.ptr
  %v23 = func.call @"slarp.node-is"(%v21, %v22) : (i64, !llvm.ptr) -> i1
  %v24 = arith.constant 1 : i1
  %v25 = arith.xori %v23, %v24 : i1
  scf.if %v25 {
  %v26 = llvm.load %v17 : !llvm.ptr -> i64
  func.call @"slarp.bind-name"(%v26) : (i64) -> ()
  }
  %v27 = llvm.load %v17 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.next"(%v27) : (i64) -> i64
  llvm.store %v28, %v17 : i64, !llvm.ptr
  scf.yield
  }
  }
  %v29 = llvm.load %v2 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.next"(%v29) : (i64) -> i64
  func.call @"slarp.scan"(%v30) : (i64) -> ()
  %v31 = llvm.load %v5 : !llvm.ptr -> i64
  %v32 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  llvm.store %v31, %v32 : i64, !llvm.ptr
  %v33 = llvm.load %v2 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.next"(%v33) : (i64) -> i64
  %v35 = func.call @"slarp.next"(%v34) : (i64) -> i64
  llvm.store %v35, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.scan-list"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.next"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @".str243" : !llvm.ptr
  %v8 = func.call @"slarp.node-is"(%v1, %v7) : (i64, !llvm.ptr) -> i1
  scf.if %v8 {
  %v9 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.scan-let"(%v9) : (i64) -> ()
  } else {
  %v10 = llvm.mlir.addressof @".str244" : !llvm.ptr
  %v11 = func.call @"slarp.node-is"(%v1, %v10) : (i64, !llvm.ptr) -> i1
  scf.if %v11 {
  %v12 = llvm.load %v3 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.kind"(%v12) : (i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  scf.if %v16 {
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.value"(%v17) : (i64) -> i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  scf.while : () -> () {
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi ne, %v20, %v21 : i64
  scf.condition(%v22)
  } do {
  %v23 = llvm.load %v19 : !llvm.ptr -> i64
  func.call @"slarp.bind-name"(%v23) : (i64) -> ()
  %v24 = llvm.load %v19 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.next"(%v24) : (i64) -> i64
  llvm.store %v25, %v19 : i64, !llvm.ptr
  scf.yield
  }
  }
  %v26 = llvm.load %v3 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.next"(%v26) : (i64) -> i64
  func.call @"slarp.scan-all"(%v27) : (i64) -> ()
  } else {
  %v28 = llvm.mlir.addressof @".str245" : !llvm.ptr
  %v29 = func.call @"slarp.node-is"(%v1, %v28) : (i64, !llvm.ptr) -> i1
  llvm.store %v29, %v30 : i1, !llvm.ptr
  %v31 = arith.constant 1 : i1
  %v32 = arith.xori %v29, %v31 : i1
  scf.if %v32 {
  %v33 = llvm.mlir.addressof @".str246" : !llvm.ptr
  %v34 = func.call @"slarp.node-is"(%v1, %v33) : (i64, !llvm.ptr) -> i1
  llvm.store %v34, %v30 : i1, !llvm.ptr
  }
  %v35 = llvm.load %v30 : !llvm.ptr -> i1
  scf.if %v35 {
  %v36 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.scan"(%v36) : (i64) -> ()
  %v37 = llvm.load %v3 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.next"(%v37) : (i64) -> i64
  func.call @"slarp.scan-cases"(%v38) : (i64) -> ()
  } else {
  %v39 = llvm.mlir.addressof @".str247" : !llvm.ptr
  %v40 = func.call @"slarp.node-is"(%v1, %v39) : (i64, !llvm.ptr) -> i1
  scf.if %v40 {
  %v41 = llvm.load %v3 : !llvm.ptr -> i64
  %v42 = func.call @"slarp.next"(%v41) : (i64) -> i64
  func.call @"slarp.scan-all"(%v42) : (i64) -> ()
  } else {
  %v43 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v44 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v45 = llvm.load %v44 : !llvm.ptr -> i64
  %v46 = arith.cmpi ne, %v43, %v45 : i64
  llvm.store %v46, %v47 : i1, !llvm.ptr
  %v48 = arith.constant 1 : i1
  %v49 = arith.xori %v46, %v48 : i1
  scf.if %v49 {
  %v50 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v51 = func.call @"slarp.is-form"(%v50) : (i64) -> i1
  %v52 = arith.constant 1 : i1
  %v53 = arith.xori %v51, %v52 : i1
  llvm.store %v53, %v47 : i1, !llvm.ptr
  }
  %v54 = llvm.load %v47 : !llvm.ptr -> i1
  scf.if %v54 {
  func.call @"slarp.scan"(%v1) : (i64) -> ()
  }
  %v55 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.scan-all"(%v55) : (i64) -> ()
  }
  }
  }
  }
  %v56 = llvm.load %v6 : !llvm.ptr -> i64
  %v57 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  llvm.store %v56, %v57 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.emit-code-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @".str248" : !llvm.ptr
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  %v3 = func.call @"slarp.params-of"(%v1) : (i64) -> i64
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi sgt, %v3, %v4 : i64
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @".str249" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  }
  func.call @"slarp.emit-params"(%v1) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str250" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  %v8 = func.call @"slarp.ty-arg"(%v1) : (i64) -> i64
  func.call @"slarp.emit-type"(%v8) : (i64) -> ()
  func.return
}
func.func private @"slarp.emit-fn-pointer"(%v1: !llvm.ptr, %v2: i64, %v3: !llvm.ptr, %v4: !llvm.ptr, %v5: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.make-type"(%v7, %v9) : (i64, i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.fresh"(%v12) : (i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @".str251" : !llvm.ptr
  func.call @"slarp.emit"(%v15) : (!llvm.ptr) -> ()
  func.call @"slarp.emit"(%v1) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v2) : (i64) -> ()
  func.call @"slarp.emit"(%v3) : (!llvm.ptr) -> ()
  %v16 = llvm.mlir.addressof @".str252" : !llvm.ptr
  func.call @"slarp.emit"(%v16) : (!llvm.ptr) -> ()
  %v17 = arith.constant 0 : i64
  %v18 = llvm.getelementptr %v4[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v19 = llvm.load %v18 : !llvm.ptr -> i8
  %v20 = arith.constant 0 : i64
  %v21 = arith.trunci %v20 : i64 to i8
  %v22 = arith.cmpi eq, %v19, %v21 : i8
  scf.if %v22 {
  func.call @"slarp.emit-code-type"(%v5) : (i64) -> ()
  } else {
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  }
  %v23 = arith.constant 10 : i8
  func.call @"slarp.put"(%v23) : (i8) -> ()
  %v24 = llvm.load %v11 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.fresh"(%v24) : (i64) -> i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = llvm.mlir.addressof @".str253" : !llvm.ptr
  func.call @"slarp.emit"(%v27) : (!llvm.ptr) -> ()
  %v28 = llvm.load %v14 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v28) : (i64) -> ()
  %v29 = llvm.mlir.addressof @".str254" : !llvm.ptr
  func.call @"slarp.emit"(%v29) : (!llvm.ptr) -> ()
  %v30 = arith.constant 0 : i64
  %v31 = llvm.getelementptr %v4[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v32 = llvm.load %v31 : !llvm.ptr -> i8
  %v33 = arith.constant 0 : i64
  %v34 = arith.trunci %v33 : i64 to i8
  %v35 = arith.cmpi eq, %v32, %v34 : i8
  scf.if %v35 {
  func.call @"slarp.emit-code-type"(%v5) : (i64) -> ()
  } else {
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  }
  %v36 = llvm.mlir.addressof @".str255" : !llvm.ptr
  func.call @"slarp.emit"(%v36) : (!llvm.ptr) -> ()
  %v37 = llvm.load %v26 : !llvm.ptr -> i64
  func.return %v37 : i64
}
func.func private @"slarp.gen-fn-value"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v48 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.fn-type-at"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.sym-fn" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v10 = llvm.load %v8 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v9[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v12 = llvm.load %v11 : !llvm.ptr -> i1
  scf.if %v12 {
  %v13 = llvm.load %v8 : !llvm.ptr -> i64
  %v14 = llvm.load %v4 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v16 = func.call @"slarp.instance"(%v13, %v14, %v15) : (i64, i64, i64) -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = arith.constant 0 : i64
  llvm.store %v18, %v17 : i64, !llvm.ptr
  }
  %v19 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.constant 0 : i64
  %v23 = arith.cmpi eq, %v21, %v22 : i64
  scf.if %v23 {
  %v24 = llvm.mlir.addressof @"slarp.sym-thunk" : !llvm.ptr
  llvm.store %v24, %v25 : !llvm.ptr, !llvm.ptr
  } else {
  %v26 = llvm.mlir.addressof @"slarp.inst-thunk" : !llvm.ptr
  llvm.store %v26, %v25 : !llvm.ptr, !llvm.ptr
  }
  %v27 = llvm.load %v25 : !llvm.ptr -> !llvm.ptr
  %v28 = llvm.load %v20 : !llvm.ptr -> i64
  %v29 = arith.constant 0 : i64
  %v30 = arith.cmpi eq, %v28, %v29 : i64
  scf.if %v30 {
  llvm.store %v2, %v31 : i64, !llvm.ptr
  } else {
  %v32 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v32, %v31 : i64, !llvm.ptr
  }
  %v33 = llvm.load %v31 : !llvm.ptr -> i64
  %v34 = llvm.getelementptr %v27[%v33] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v35 = arith.constant 1 : i1
  llvm.store %v35, %v34 : i1, !llvm.ptr
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.emit-zero"(%v36) : (i64) -> i64
  %v38 = llvm.load %v20 : !llvm.ptr -> i64
  %v39 = arith.constant 0 : i64
  %v40 = arith.cmpi eq, %v38, %v39 : i64
  scf.if %v40 {
  %v41 = llvm.mlir.addressof @".str256" : !llvm.ptr
  llvm.store %v41, %v42 : !llvm.ptr, !llvm.ptr
  } else {
  %v43 = llvm.mlir.addressof @".str257" : !llvm.ptr
  llvm.store %v43, %v42 : !llvm.ptr, !llvm.ptr
  }
  %v44 = llvm.load %v42 : !llvm.ptr -> !llvm.ptr
  %v45 = llvm.load %v20 : !llvm.ptr -> i64
  %v46 = arith.constant 0 : i64
  %v47 = arith.cmpi eq, %v45, %v46 : i64
  scf.if %v47 {
  llvm.store %v2, %v48 : i64, !llvm.ptr
  } else {
  %v49 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v49, %v48 : i64, !llvm.ptr
  }
  %v50 = llvm.load %v48 : !llvm.ptr -> i64
  %v51 = llvm.mlir.addressof @".str258" : !llvm.ptr
  %v52 = llvm.mlir.addressof @".str259" : !llvm.ptr
  %v53 = llvm.load %v4 : !llvm.ptr -> i64
  %v54 = func.call @"slarp.emit-fn-pointer"(%v44, %v50, %v51, %v52, %v53) : (!llvm.ptr, i64, !llvm.ptr, !llvm.ptr, i64) -> i64
  %v55 = arith.constant 0 : i64
  %v56 = func.call @"slarp.emit-insert"(%v37, %v54, %v55) : (i64, i64, i64) -> i64
  func.return %v56 : i64
}
func.func private @"slarp.emit-env-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.lambda-cap" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.addi %v6, %v9 : i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @".str260" : !llvm.ptr
  func.call @"slarp.emit"(%v12) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v13 = llvm.load %v5 : !llvm.ptr -> i64
  %v14 = llvm.load %v11 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v13, %v14 : i64
  scf.condition(%v15)
  } do {
  %v16 = llvm.mlir.addressof @".str261" : !llvm.ptr
  func.call @"slarp.emit"(%v16) : (!llvm.ptr) -> ()
  %v17 = llvm.mlir.addressof @"slarp.cap-type" : !llvm.ptr
  %v18 = llvm.load %v5 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v20) : (i64) -> ()
  %v21 = llvm.load %v5 : !llvm.ptr -> i64
  %v22 = arith.constant 1 : i64
  %v23 = arith.addi %v21, %v22 : i64
  llvm.store %v23, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v24 = llvm.mlir.addressof @".str262" : !llvm.ptr
  func.call @"slarp.emit"(%v24) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-env-member"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.make-type"(%v5, %v7) : (i64, i64) -> i64
  %v9 = func.call @"slarp.fresh"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @".str263" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v12 = llvm.mlir.addressof @".str264" : !llvm.ptr
  func.call @"slarp.emit"(%v12) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v3) : (i64) -> ()
  %v13 = llvm.mlir.addressof @".str265" : !llvm.ptr
  func.call @"slarp.emit"(%v13) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-env-type"(%v2) : (i64) -> ()
  %v14 = arith.constant 10 : i8
  func.call @"slarp.put"(%v14) : (i8) -> ()
  %v15 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v15 : i64
}
func.func private @"slarp.env-size"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.lambda-cap" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.addi %v6, %v9 : i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = arith.constant 16 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  scf.while : () -> () {
  %v14 = llvm.load %v5 : !llvm.ptr -> i64
  %v15 = llvm.load %v11 : !llvm.ptr -> i64
  %v16 = arith.cmpi slt, %v14, %v15 : i64
  scf.condition(%v16)
  } do {
  %v17 = llvm.mlir.addressof @"slarp.cap-type" : !llvm.ptr
  %v18 = llvm.load %v5 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v13 : !llvm.ptr -> i64
  %v23 = llvm.load %v21 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.align-of"(%v23) : (i64) -> i64
  %v25 = func.call @"slarp.round-up"(%v22, %v24) : (i64, i64) -> i64
  %v26 = llvm.load %v21 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.size-of"(%v26) : (i64) -> i64
  %v28 = arith.addi %v25, %v27 : i64
  llvm.store %v28, %v13 : i64, !llvm.ptr
  %v29 = llvm.load %v5 : !llvm.ptr -> i64
  %v30 = arith.constant 1 : i64
  %v31 = arith.addi %v29, %v30 : i64
  llvm.store %v31, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v32 = llvm.load %v13 : !llvm.ptr -> i64
  %v33 = arith.constant 8 : i64
  %v34 = func.call @"slarp.round-up"(%v32, %v33) : (i64, i64) -> i64
  func.return %v34 : i64
}
func.func private @"slarp.emit-env-new"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.lambda-name" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.env-size"(%v1) : (i64) -> i64
  %v9 = func.call @"slarp.emit-const"(%v7, %v8) : (i64, i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.make-type"(%v12, %v14) : (i64, i64) -> i64
  %v16 = func.call @"slarp.fresh"(%v15) : (i64) -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @".str266" : !llvm.ptr
  func.call @"slarp.emit"(%v18) : (!llvm.ptr) -> ()
  %v19 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v19) : (i64) -> ()
  %v20 = llvm.mlir.addressof @".str267" : !llvm.ptr
  func.call @"slarp.emit"(%v20) : (!llvm.ptr) -> ()
  %v21 = llvm.mlir.addressof @".str268" : !llvm.ptr
  %v22 = llvm.load %v5 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @".str269" : !llvm.ptr
  %v24 = llvm.mlir.addressof @".str270" : !llvm.ptr
  %v25 = arith.constant 0 : i64
  %v26 = func.call @"slarp.emit-fn-pointer"(%v21, %v22, %v23, %v24, %v25) : (!llvm.ptr, i64, !llvm.ptr, !llvm.ptr, i64) -> i64
  %v27 = llvm.load %v17 : !llvm.ptr -> i64
  %v28 = arith.constant 0 : i64
  %v29 = func.call @"slarp.emit-env-member"(%v27, %v1, %v28) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v26, %v29) : (i64, i64) -> ()
  %v30 = llvm.mlir.addressof @".str271" : !llvm.ptr
  %v31 = llvm.load %v5 : !llvm.ptr -> i64
  %v32 = llvm.mlir.addressof @".str272" : !llvm.ptr
  %v33 = llvm.mlir.addressof @".str273" : !llvm.ptr
  %v34 = arith.constant 0 : i64
  %v35 = func.call @"slarp.emit-fn-pointer"(%v30, %v31, %v32, %v33, %v34) : (!llvm.ptr, i64, !llvm.ptr, !llvm.ptr, i64) -> i64
  %v36 = llvm.load %v17 : !llvm.ptr -> i64
  %v37 = arith.constant 1 : i64
  %v38 = func.call @"slarp.emit-env-member"(%v36, %v1, %v37) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v35, %v38) : (i64, i64) -> ()
  %v39 = llvm.load %v17 : !llvm.ptr -> i64
  func.return %v39 : i64
}
func.func private @"slarp.gen-captures"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v68 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v72 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v80 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.lambda-cap" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = arith.constant 0 : i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = arith.constant 0 : i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  scf.while : () -> () {
  %v15 = llvm.load %v12 : !llvm.ptr -> i64
  %v16 = llvm.load %v10 : !llvm.ptr -> i64
  %v17 = arith.cmpi slt, %v15, %v16 : i64
  scf.condition(%v17)
  } do {
  %v18 = llvm.mlir.addressof @"slarp.cap-node" : !llvm.ptr
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  %v20 = llvm.load %v12 : !llvm.ptr -> i64
  %v21 = arith.addi %v19, %v20 : i64
  %v22 = llvm.getelementptr %v18[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.value"(%v25) : (i64) -> i64
  %v27 = func.call @"slarp.lookup"(%v26) : (i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v30 = llvm.load %v28 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.is-ref"(%v32) : (i64) -> i1
  scf.if %v33 {
  %v34 = llvm.load %v24 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.line-of"(%v34) : (i64) -> i64
  %v36 = llvm.mlir.addressof @".str274" : !llvm.ptr
  %v37 = llvm.load %v24 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.value"(%v37) : (i64) -> i64
  func.call @"slarp.die-sym"(%v35, %v36, %v38) : (i64, !llvm.ptr, i64) -> ()
  }
  %v39 = llvm.mlir.addressof @"slarp.cap-type" : !llvm.ptr
  %v40 = llvm.load %v6 : !llvm.ptr -> i64
  %v41 = llvm.load %v12 : !llvm.ptr -> i64
  %v42 = arith.addi %v40, %v41 : i64
  %v43 = llvm.getelementptr %v39[%v42] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v44 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v45 = llvm.load %v28 : !llvm.ptr -> i64
  %v46 = llvm.getelementptr %v44[%v45] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v47, %v43 : i64, !llvm.ptr
  %v48 = llvm.load %v12 : !llvm.ptr -> i64
  %v49 = arith.constant 1 : i64
  %v50 = arith.addi %v48, %v49 : i64
  llvm.store %v50, %v12 : i64, !llvm.ptr
  scf.yield
  }
  %v51 = llvm.mlir.addressof @"slarp.first-capture-line" : !llvm.ptr
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  %v53 = arith.constant 0 : i64
  %v54 = arith.cmpi eq, %v52, %v53 : i64
  scf.if %v54 {
  %v55 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v56 = llvm.mlir.addressof @"slarp.first-capture-line" : !llvm.ptr
  llvm.store %v55, %v56 : i64, !llvm.ptr
  }
  %v57 = func.call @"slarp.emit-env-new"(%v2) : (i64) -> i64
  llvm.store %v57, %v14 : i64, !llvm.ptr
  %v58 = arith.constant 0 : i64
  llvm.store %v58, %v12 : i64, !llvm.ptr
  scf.while : () -> () {
  %v59 = llvm.load %v12 : !llvm.ptr -> i64
  %v60 = llvm.load %v10 : !llvm.ptr -> i64
  %v61 = arith.cmpi slt, %v59, %v60 : i64
  scf.condition(%v61)
  } do {
  %v62 = llvm.mlir.addressof @"slarp.cap-node" : !llvm.ptr
  %v63 = llvm.load %v6 : !llvm.ptr -> i64
  %v64 = llvm.load %v12 : !llvm.ptr -> i64
  %v65 = arith.addi %v63, %v64 : i64
  %v66 = llvm.getelementptr %v62[%v65] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v67 = llvm.load %v66 : !llvm.ptr -> i64
  llvm.store %v67, %v68 : i64, !llvm.ptr
  %v69 = llvm.load %v68 : !llvm.ptr -> i64
  %v70 = func.call @"slarp.value"(%v69) : (i64) -> i64
  %v71 = func.call @"slarp.lookup"(%v70) : (i64) -> i64
  llvm.store %v71, %v72 : i64, !llvm.ptr
  %v73 = llvm.mlir.addressof @"slarp.env-slot" : !llvm.ptr
  %v74 = llvm.load %v72 : !llvm.ptr -> i64
  %v75 = llvm.getelementptr %v73[%v74] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v76 = llvm.load %v75 : !llvm.ptr -> i1
  scf.if %v76 {
  %v77 = llvm.load %v68 : !llvm.ptr -> i64
  %v78 = llvm.load %v72 : !llvm.ptr -> i64
  %v79 = func.call @"slarp.gen-local"(%v77, %v78) : (i64, i64) -> i64
  llvm.store %v79, %v80 : i64, !llvm.ptr
  } else {
  %v81 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v82 = llvm.load %v72 : !llvm.ptr -> i64
  %v83 = llvm.getelementptr %v81[%v82] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v84 = llvm.load %v83 : !llvm.ptr -> i64
  llvm.store %v84, %v80 : i64, !llvm.ptr
  }
  %v85 = llvm.load %v80 : !llvm.ptr -> i64
  %v86 = llvm.load %v14 : !llvm.ptr -> i64
  %v87 = llvm.load %v12 : !llvm.ptr -> i64
  %v88 = arith.constant 2 : i64
  %v89 = arith.addi %v87, %v88 : i64
  %v90 = func.call @"slarp.emit-env-member"(%v86, %v2, %v89) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v85, %v90) : (i64, i64) -> ()
  %v91 = llvm.load %v12 : !llvm.ptr -> i64
  %v92 = arith.constant 1 : i64
  %v93 = arith.addi %v91, %v92 : i64
  llvm.store %v93, %v12 : i64, !llvm.ptr
  scf.yield
  }
  %v94 = llvm.load %v14 : !llvm.ptr -> i64
  func.return %v94 : i64
}
func.func private @"slarp.gen-fn"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v88 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v95 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.node-type-of"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v5 = func.call @"slarp.next"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.lambda-count" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.kind"(%v10) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi ne, %v11, %v13 : i64
  scf.if %v14 {
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v16 = llvm.mlir.addressof @".str275" : !llvm.ptr
  func.call @"slarp.die"(%v15, %v16) : (i64, !llvm.ptr) -> ()
  }
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.ty-kind"(%v17) : (i64) -> i64
  %v19 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi ne, %v18, %v20 : i64
  scf.if %v21 {
  %v22 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v23 = llvm.mlir.addressof @".str276" : !llvm.ptr
  func.call @"slarp.die"(%v22, %v23) : (i64, !llvm.ptr) -> ()
  }
  %v24 = llvm.load %v6 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.value"(%v24) : (i64) -> i64
  %v26 = func.call @"slarp.chain-len"(%v25) : (i64) -> i64
  %v27 = llvm.load %v3 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.params-of"(%v27) : (i64) -> i64
  %v29 = arith.cmpi ne, %v26, %v28 : i64
  scf.if %v29 {
  %v30 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v31 = llvm.mlir.addressof @".str277" : !llvm.ptr
  %v32 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v30, %v31, %v32) : (i64, !llvm.ptr, i64) -> ()
  }
  %v33 = llvm.load %v9 : !llvm.ptr -> i64
  %v34 = llvm.mlir.addressof @"slarp.max-lambdas" : !llvm.ptr
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v33, %v35) : (i64, i64) -> ()
  %v36 = llvm.load %v9 : !llvm.ptr -> i64
  %v37 = arith.constant 1 : i64
  %v38 = arith.addi %v36, %v37 : i64
  %v39 = llvm.mlir.addressof @"slarp.lambda-count" : !llvm.ptr
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = llvm.mlir.addressof @"slarp.lambda-node" : !llvm.ptr
  %v41 = llvm.load %v9 : !llvm.ptr -> i64
  %v42 = llvm.getelementptr %v40[%v41] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v42 : i64, !llvm.ptr
  %v43 = llvm.mlir.addressof @"slarp.lambda-type" : !llvm.ptr
  %v44 = llvm.load %v9 : !llvm.ptr -> i64
  %v45 = llvm.getelementptr %v43[%v44] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v46 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v46, %v45 : i64, !llvm.ptr
  %v47 = llvm.mlir.addressof @"slarp.lambda-name" : !llvm.ptr
  %v48 = llvm.load %v9 : !llvm.ptr -> i64
  %v49 = llvm.getelementptr %v47[%v48] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v50 = llvm.mlir.addressof @"slarp.lambda-names" : !llvm.ptr
  %v51 = llvm.load %v50 : !llvm.ptr -> i64
  llvm.store %v51, %v49 : i64, !llvm.ptr
  %v52 = llvm.mlir.addressof @"slarp.lambda-names" : !llvm.ptr
  %v53 = llvm.load %v52 : !llvm.ptr -> i64
  %v54 = arith.constant 1 : i64
  %v55 = arith.addi %v53, %v54 : i64
  %v56 = llvm.mlir.addressof @"slarp.lambda-names" : !llvm.ptr
  llvm.store %v55, %v56 : i64, !llvm.ptr
  %v57 = llvm.mlir.addressof @"slarp.lambda-cap" : !llvm.ptr
  %v58 = llvm.load %v9 : !llvm.ptr -> i64
  %v59 = llvm.getelementptr %v57[%v58] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v60 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  %v61 = llvm.load %v60 : !llvm.ptr -> i64
  llvm.store %v61, %v59 : i64, !llvm.ptr
  %v62 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  %v63 = llvm.load %v62 : !llvm.ptr -> i64
  %v64 = llvm.mlir.addressof @"slarp.scan-base" : !llvm.ptr
  llvm.store %v63, %v64 : i64, !llvm.ptr
  %v65 = arith.constant 0 : i64
  %v66 = llvm.mlir.addressof @"slarp.bound-count" : !llvm.ptr
  llvm.store %v65, %v66 : i64, !llvm.ptr
  func.call @"slarp.scan"(%v1) : (i64) -> ()
  %v67 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v68 = llvm.load %v9 : !llvm.ptr -> i64
  %v69 = llvm.getelementptr %v67[%v68] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v70 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  %v71 = llvm.load %v70 : !llvm.ptr -> i64
  %v72 = llvm.mlir.addressof @"slarp.scan-base" : !llvm.ptr
  %v73 = llvm.load %v72 : !llvm.ptr -> i64
  %v74 = arith.subi %v71, %v73 : i64
  llvm.store %v74, %v69 : i64, !llvm.ptr
  %v75 = llvm.load %v3 : !llvm.ptr -> i64
  %v76 = func.call @"slarp.emit-zero"(%v75) : (i64) -> i64
  %v77 = llvm.mlir.addressof @".str278" : !llvm.ptr
  %v78 = llvm.mlir.addressof @"slarp.lambda-name" : !llvm.ptr
  %v79 = llvm.load %v9 : !llvm.ptr -> i64
  %v80 = llvm.getelementptr %v78[%v79] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v81 = llvm.load %v80 : !llvm.ptr -> i64
  %v82 = llvm.mlir.addressof @".str279" : !llvm.ptr
  %v83 = llvm.mlir.addressof @".str280" : !llvm.ptr
  %v84 = llvm.load %v3 : !llvm.ptr -> i64
  %v85 = func.call @"slarp.emit-fn-pointer"(%v77, %v81, %v82, %v83, %v84) : (!llvm.ptr, i64, !llvm.ptr, !llvm.ptr, i64) -> i64
  %v86 = arith.constant 0 : i64
  %v87 = func.call @"slarp.emit-insert"(%v76, %v85, %v86) : (i64, i64, i64) -> i64
  llvm.store %v87, %v88 : i64, !llvm.ptr
  %v89 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  %v90 = llvm.load %v89 : !llvm.ptr -> i64
  %v91 = llvm.mlir.addressof @"slarp.scan-base" : !llvm.ptr
  %v92 = llvm.load %v91 : !llvm.ptr -> i64
  %v93 = arith.cmpi eq, %v90, %v92 : i64
  scf.if %v93 {
  %v94 = llvm.load %v88 : !llvm.ptr -> i64
  llvm.store %v94, %v95 : i64, !llvm.ptr
  } else {
  %v96 = llvm.load %v88 : !llvm.ptr -> i64
  %v97 = llvm.load %v9 : !llvm.ptr -> i64
  %v98 = func.call @"slarp.gen-captures"(%v1, %v97) : (i64, i64) -> i64
  %v99 = arith.constant 1 : i64
  %v100 = func.call @"slarp.emit-insert"(%v96, %v98, %v99) : (i64, i64, i64) -> i64
  llvm.store %v100, %v95 : i64, !llvm.ptr
  }
  %v101 = llvm.load %v95 : !llvm.ptr -> i64
  func.return %v101 : i64
}
func.func private @"slarp.gen-callee"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v66 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi eq, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = func.call @"slarp.value"(%v2) : (i64) -> i64
  %v8 = func.call @"slarp.lookup"(%v7) : (i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = arith.constant -1 : i64
  llvm.store %v10, %v9 : i64, !llvm.ptr
  }
  %v11 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.constant 0 : i64
  %v15 = arith.cmpi sge, %v13, %v14 : i64
  llvm.store %v15, %v16 : i1, !llvm.ptr
  scf.if %v15 {
  %v17 = llvm.mlir.addressof @"slarp.env-type" : !llvm.ptr
  %v18 = llvm.load %v12 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.ty-kind"(%v20) : (i64) -> i64
  %v22 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.cmpi eq, %v21, %v23 : i64
  llvm.store %v24, %v16 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v16 : !llvm.ptr -> i1
  scf.if %v25 {
  %v26 = func.call @"slarp.gen-ref"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = func.call @"slarp.gen"(%v2) : (i64) -> i64
  llvm.store %v28, %v27 : i64, !llvm.ptr
  }
  %v29 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = func.call @"slarp.type-of"(%v31) : (i64) -> i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.is-ref"(%v34) : (i64) -> i1
  llvm.store %v35, %v36 : i1, !llvm.ptr
  scf.if %v35 {
  %v37 = llvm.load %v33 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.ty-arg"(%v37) : (i64) -> i64
  %v39 = func.call @"slarp.ty-kind"(%v38) : (i64) -> i64
  %v40 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  %v42 = arith.cmpi eq, %v39, %v41 : i64
  llvm.store %v42, %v36 : i1, !llvm.ptr
  }
  %v43 = llvm.load %v36 : !llvm.ptr -> i1
  scf.if %v43 {
  %v44 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v44, %v45 : i64, !llvm.ptr
  } else {
  %v46 = llvm.load %v33 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.ty-kind"(%v46) : (i64) -> i64
  %v48 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v49 = llvm.load %v48 : !llvm.ptr -> i64
  %v50 = arith.cmpi eq, %v47, %v49 : i64
  scf.if %v50 {
  %v51 = arith.constant -1 : i64
  %v52 = llvm.load %v30 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v51, %v52) : (i64, i64) -> ()
  %v53 = llvm.mlir.addressof @"slarp.env-val" : !llvm.ptr
  %v54 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v55 = llvm.load %v54 : !llvm.ptr -> i64
  %v56 = arith.constant 1 : i64
  %v57 = arith.subi %v55, %v56 : i64
  %v58 = llvm.getelementptr %v53[%v57] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v59 = llvm.load %v58 : !llvm.ptr -> i64
  %v60 = llvm.load %v33 : !llvm.ptr -> i64
  %v61 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v62 = llvm.load %v61 : !llvm.ptr -> i64
  %v63 = arith.constant 1 : i64
  %v64 = arith.subi %v62, %v63 : i64
  %v65 = func.call @"slarp.emit-ref"(%v1, %v59, %v60, %v64) : (i64, i64, i64, i64) -> i64
  llvm.store %v65, %v66 : i64, !llvm.ptr
  } else {
  %v67 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v68 = llvm.mlir.addressof @".str281" : !llvm.ptr
  %v69 = llvm.load %v33 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v67, %v68, %v69) : (i64, !llvm.ptr, i64) -> ()
  %v70 = arith.constant 0 : i64
  llvm.store %v70, %v66 : i64, !llvm.ptr
  }
  %v71 = llvm.load %v66 : !llvm.ptr -> i64
  llvm.store %v71, %v45 : i64, !llvm.ptr
  }
  %v72 = llvm.load %v45 : !llvm.ptr -> i64
  func.return %v72 : i64
}
func.func private @"slarp.gen-call-value"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v60 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v65 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v70 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v74 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v104 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = func.call @"slarp.gen-callee"(%v1, %v2) : (i64, i64) -> i64
  %v7 = func.call @"slarp.push-arg"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.type-of"(%v9) : (i64) -> i64
  %v11 = func.call @"slarp.ty-arg"(%v10) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.ty-arg"(%v13) : (i64) -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = arith.constant 0 : i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.make-type"(%v21, %v23) : (i64, i64) -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = llvm.load %v17 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.chain-len"(%v26) : (i64) -> i64
  %v28 = llvm.load %v12 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.params-of"(%v28) : (i64) -> i64
  %v30 = arith.cmpi ne, %v27, %v29 : i64
  scf.if %v30 {
  %v31 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v32 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = arith.cmpi eq, %v31, %v33 : i64
  scf.if %v34 {
  %v35 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v36 = llvm.mlir.addressof @".str282" : !llvm.ptr
  %v37 = func.call @"slarp.value"(%v2) : (i64) -> i64
  func.call @"slarp.die-sym"(%v35, %v36, %v37) : (i64, !llvm.ptr, i64) -> ()
  } else {
  %v38 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v39 = llvm.mlir.addressof @".str283" : !llvm.ptr
  func.call @"slarp.die"(%v38, %v39) : (i64, !llvm.ptr) -> ()
  }
  }
  scf.while : () -> () {
  %v40 = llvm.load %v17 : !llvm.ptr -> i64
  %v41 = arith.constant 0 : i64
  %v42 = arith.cmpi ne, %v40, %v41 : i64
  scf.condition(%v42)
  } do {
  %v43 = llvm.load %v17 : !llvm.ptr -> i64
  %v44 = llvm.load %v12 : !llvm.ptr -> i64
  %v45 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = llvm.load %v5 : !llvm.ptr -> i64
  %v48 = arith.subi %v46, %v47 : i64
  %v49 = arith.constant 1 : i64
  %v50 = arith.subi %v48, %v49 : i64
  %v51 = func.call @"slarp.param-of"(%v44, %v50) : (i64, i64) -> i64
  %v52 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v53 = func.call @"slarp.gen-as"(%v43, %v51, %v52) : (i64, i64, i64) -> i64
  %v54 = func.call @"slarp.push-arg"(%v53) : (i64) -> i64
  %v55 = llvm.load %v17 : !llvm.ptr -> i64
  %v56 = func.call @"slarp.next"(%v55) : (i64) -> i64
  llvm.store %v56, %v17 : i64, !llvm.ptr
  scf.yield
  }
  %v57 = llvm.load %v8 : !llvm.ptr -> i64
  %v58 = llvm.load %v12 : !llvm.ptr -> i64
  %v59 = func.call @"slarp.emit-load"(%v57, %v58) : (i64, i64) -> i64
  llvm.store %v59, %v60 : i64, !llvm.ptr
  %v61 = llvm.load %v60 : !llvm.ptr -> i64
  %v62 = arith.constant 0 : i64
  %v63 = llvm.load %v25 : !llvm.ptr -> i64
  %v64 = func.call @"slarp.emit-extract"(%v61, %v62, %v63) : (i64, i64, i64) -> i64
  llvm.store %v64, %v65 : i64, !llvm.ptr
  %v66 = llvm.load %v60 : !llvm.ptr -> i64
  %v67 = arith.constant 1 : i64
  %v68 = llvm.load %v25 : !llvm.ptr -> i64
  %v69 = func.call @"slarp.emit-extract"(%v66, %v67, %v68) : (i64, i64, i64) -> i64
  llvm.store %v69, %v70 : i64, !llvm.ptr
  %v71 = llvm.load %v5 : !llvm.ptr -> i64
  %v72 = arith.constant 1 : i64
  %v73 = arith.addi %v71, %v72 : i64
  llvm.store %v73, %v74 : i64, !llvm.ptr
  %v75 = llvm.load %v15 : !llvm.ptr -> i64
  %v76 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v77 = llvm.load %v76 : !llvm.ptr -> i64
  %v78 = arith.cmpi eq, %v75, %v77 : i64
  scf.if %v78 {
  %v79 = llvm.mlir.addressof @".str284" : !llvm.ptr
  func.call @"slarp.emit"(%v79) : (!llvm.ptr) -> ()
  } else {
  %v80 = llvm.load %v15 : !llvm.ptr -> i64
  %v81 = func.call @"slarp.fresh"(%v80) : (i64) -> i64
  llvm.store %v81, %v19 : i64, !llvm.ptr
  }
  %v82 = llvm.mlir.addressof @".str285" : !llvm.ptr
  func.call @"slarp.emit"(%v82) : (!llvm.ptr) -> ()
  %v83 = llvm.load %v65 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v83) : (i64) -> ()
  %v84 = arith.constant 40 : i8
  func.call @"slarp.put"(%v84) : (i8) -> ()
  %v85 = llvm.load %v70 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v85) : (i64) -> ()
  scf.while : () -> () {
  %v86 = llvm.load %v74 : !llvm.ptr -> i64
  %v87 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v88 = llvm.load %v87 : !llvm.ptr -> i64
  %v89 = arith.cmpi slt, %v86, %v88 : i64
  scf.condition(%v89)
  } do {
  %v90 = llvm.mlir.addressof @".str286" : !llvm.ptr
  func.call @"slarp.emit"(%v90) : (!llvm.ptr) -> ()
  %v91 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v92 = llvm.load %v74 : !llvm.ptr -> i64
  %v93 = llvm.getelementptr %v91[%v92] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v94 = llvm.load %v93 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v94) : (i64) -> ()
  %v95 = llvm.load %v74 : !llvm.ptr -> i64
  %v96 = arith.constant 1 : i64
  %v97 = arith.addi %v95, %v96 : i64
  llvm.store %v97, %v74 : i64, !llvm.ptr
  scf.yield
  }
  %v98 = llvm.mlir.addressof @".str287" : !llvm.ptr
  func.call @"slarp.emit"(%v98) : (!llvm.ptr) -> ()
  %v99 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-code-type"(%v99) : (i64) -> ()
  %v100 = arith.constant 10 : i8
  func.call @"slarp.put"(%v100) : (i8) -> ()
  %v101 = llvm.load %v15 : !llvm.ptr -> i64
  %v102 = func.call @"slarp.is-ref"(%v101) : (i64) -> i1
  scf.if %v102 {
  %v103 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v103, %v104 : i64, !llvm.ptr
  scf.while : () -> () {
  %v105 = llvm.load %v104 : !llvm.ptr -> i64
  %v106 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  %v107 = llvm.load %v106 : !llvm.ptr -> i64
  %v108 = arith.cmpi slt, %v105, %v107 : i64
  scf.condition(%v108)
  } do {
  %v109 = llvm.load %v19 : !llvm.ptr -> i64
  %v110 = llvm.mlir.addressof @"slarp.arg-val" : !llvm.ptr
  %v111 = llvm.load %v104 : !llvm.ptr -> i64
  %v112 = llvm.getelementptr %v110[%v111] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v113 = llvm.load %v112 : !llvm.ptr -> i64
  func.call @"slarp.borrow-from"(%v109, %v113) : (i64, i64) -> ()
  %v114 = llvm.load %v104 : !llvm.ptr -> i64
  %v115 = arith.constant 1 : i64
  %v116 = arith.addi %v114, %v115 : i64
  llvm.store %v116, %v104 : i64, !llvm.ptr
  scf.yield
  }
  }
  %v117 = llvm.load %v5 : !llvm.ptr -> i64
  %v118 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v117, %v118 : i64, !llvm.ptr
  %v119 = llvm.load %v19 : !llvm.ptr -> i64
  func.return %v119 : i64
}
func.func private @"slarp.emit-env-drop"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.begin-helper"() : () -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.lambda-cap" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @".str288" : !llvm.ptr
  func.call @"slarp.emit"(%v10) : (!llvm.ptr) -> ()
  %v11 = llvm.mlir.addressof @"slarp.lambda-name" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v13) : (i64) -> ()
  %v14 = llvm.mlir.addressof @".str289" : !llvm.ptr
  func.call @"slarp.emit"(%v14) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  scf.while : () -> () {
  %v15 = llvm.load %v9 : !llvm.ptr -> i64
  %v16 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v17 = llvm.getelementptr %v16[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.cmpi slt, %v15, %v18 : i64
  scf.condition(%v19)
  } do {
  %v20 = llvm.mlir.addressof @"slarp.cap-type" : !llvm.ptr
  %v21 = llvm.load %v7 : !llvm.ptr -> i64
  %v22 = llvm.load %v9 : !llvm.ptr -> i64
  %v23 = arith.addi %v21, %v22 : i64
  %v24 = llvm.getelementptr %v20[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.managed"(%v27) : (i64) -> i1
  scf.if %v28 {
  %v29 = llvm.load %v3 : !llvm.ptr -> i64
  %v30 = llvm.load %v9 : !llvm.ptr -> i64
  %v31 = arith.constant 2 : i64
  %v32 = arith.addi %v30, %v31 : i64
  %v33 = func.call @"slarp.emit-env-member"(%v29, %v1, %v32) : (i64, i64, i64) -> i64
  %v34 = llvm.load %v26 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop"(%v33, %v34) : (i64, i64) -> ()
  }
  %v35 = llvm.load %v9 : !llvm.ptr -> i64
  %v36 = arith.constant 1 : i64
  %v37 = arith.addi %v35, %v36 : i64
  llvm.store %v37, %v9 : i64, !llvm.ptr
  scf.yield
  }
  %v38 = llvm.mlir.addressof @".str290" : !llvm.ptr
  func.call @"slarp.emit"(%v38) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-env-copy"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.begin-helper"() : () -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.lambda-cap" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @".str291" : !llvm.ptr
  func.call @"slarp.emit"(%v10) : (!llvm.ptr) -> ()
  %v11 = llvm.mlir.addressof @"slarp.lambda-name" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v13) : (i64) -> ()
  %v14 = llvm.mlir.addressof @".str292" : !llvm.ptr
  func.call @"slarp.emit"(%v14) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v15 = func.call @"slarp.emit-env-new"(%v1) : (i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  scf.while : () -> () {
  %v17 = llvm.load %v9 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v19 = llvm.getelementptr %v18[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi slt, %v17, %v20 : i64
  scf.condition(%v21)
  } do {
  %v22 = llvm.mlir.addressof @"slarp.cap-type" : !llvm.ptr
  %v23 = llvm.load %v7 : !llvm.ptr -> i64
  %v24 = llvm.load %v9 : !llvm.ptr -> i64
  %v25 = arith.addi %v23, %v24 : i64
  %v26 = llvm.getelementptr %v22[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v3 : !llvm.ptr -> i64
  %v30 = llvm.load %v9 : !llvm.ptr -> i64
  %v31 = arith.constant 2 : i64
  %v32 = arith.addi %v30, %v31 : i64
  %v33 = func.call @"slarp.emit-env-member"(%v29, %v1, %v32) : (i64, i64, i64) -> i64
  %v34 = llvm.load %v28 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.emit-copy"(%v33, %v34) : (i64, i64) -> i64
  %v36 = llvm.load %v16 : !llvm.ptr -> i64
  %v37 = llvm.load %v9 : !llvm.ptr -> i64
  %v38 = arith.constant 2 : i64
  %v39 = arith.addi %v37, %v38 : i64
  %v40 = func.call @"slarp.emit-env-member"(%v36, %v1, %v39) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v35, %v40) : (i64, i64) -> ()
  %v41 = llvm.load %v9 : !llvm.ptr -> i64
  %v42 = arith.constant 1 : i64
  %v43 = arith.addi %v41, %v42 : i64
  llvm.store %v43, %v9 : i64, !llvm.ptr
  scf.yield
  }
  %v44 = llvm.mlir.addressof @".str293" : !llvm.ptr
  func.call @"slarp.emit"(%v44) : (!llvm.ptr) -> ()
  %v45 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v45) : (i64) -> ()
  %v46 = llvm.mlir.addressof @".str294" : !llvm.ptr
  func.call @"slarp.emit"(%v46) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-lambda"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v58 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v105 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v107 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v113 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v116 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v146 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v177 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.lambda-node" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.lambda-type" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.ty-arg"(%v10) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v5 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.value"(%v13) : (i64) -> i64
  %v15 = func.call @"slarp.next"(%v14) : (i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.mlir.addressof @"slarp.lambda-cap" : !llvm.ptr
  %v18 = llvm.getelementptr %v17[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = arith.constant 0 : i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = arith.constant 0 : i64
  %v24 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = arith.constant 0 : i64
  %v26 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = arith.constant 1 : i64
  %v28 = llvm.mlir.addressof @"slarp.val-count" : !llvm.ptr
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = arith.constant 0 : i64
  %v30 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  llvm.store %v29, %v30 : i64, !llvm.ptr
  %v31 = llvm.mlir.addressof @".str295" : !llvm.ptr
  func.call @"slarp.emit"(%v31) : (!llvm.ptr) -> ()
  %v32 = llvm.mlir.addressof @"slarp.lambda-name" : !llvm.ptr
  %v33 = llvm.getelementptr %v32[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v34) : (i64) -> ()
  %v35 = llvm.mlir.addressof @".str296" : !llvm.ptr
  func.call @"slarp.emit"(%v35) : (!llvm.ptr) -> ()
  %v36 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.make-type"(%v37, %v39) : (i64, i64) -> i64
  %v41 = func.call @"slarp.new-val"(%v40) : (i64) -> i64
  func.call @"slarp.emit-val"(%v41) : (i64) -> ()
  %v42 = llvm.mlir.addressof @".str297" : !llvm.ptr
  func.call @"slarp.emit"(%v42) : (!llvm.ptr) -> ()
  %v43 = llvm.load %v16 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.value"(%v43) : (i64) -> i64
  llvm.store %v44, %v45 : i64, !llvm.ptr
  %v46 = arith.constant 0 : i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  scf.while : () -> () {
  %v48 = llvm.load %v45 : !llvm.ptr -> i64
  %v49 = arith.constant 0 : i64
  %v50 = arith.cmpi ne, %v48, %v49 : i64
  scf.condition(%v50)
  } do {
  %v51 = llvm.load %v45 : !llvm.ptr -> i64
  %v52 = llvm.load %v5 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.line-of"(%v52) : (i64) -> i64
  func.call @"slarp.expect-name"(%v51, %v53) : (i64, i64) -> ()
  %v54 = llvm.load %v9 : !llvm.ptr -> i64
  %v55 = llvm.load %v47 : !llvm.ptr -> i64
  %v56 = func.call @"slarp.param-of"(%v54, %v55) : (i64, i64) -> i64
  %v57 = func.call @"slarp.new-val"(%v56) : (i64) -> i64
  llvm.store %v57, %v58 : i64, !llvm.ptr
  %v59 = llvm.mlir.addressof @".str298" : !llvm.ptr
  func.call @"slarp.emit"(%v59) : (!llvm.ptr) -> ()
  %v60 = llvm.load %v58 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v60) : (i64) -> ()
  %v61 = llvm.mlir.addressof @".str299" : !llvm.ptr
  func.call @"slarp.emit"(%v61) : (!llvm.ptr) -> ()
  %v62 = llvm.load %v58 : !llvm.ptr -> i64
  %v63 = func.call @"slarp.type-of"(%v62) : (i64) -> i64
  func.call @"slarp.emit-type"(%v63) : (i64) -> ()
  %v64 = llvm.load %v45 : !llvm.ptr -> i64
  %v65 = func.call @"slarp.next"(%v64) : (i64) -> i64
  llvm.store %v65, %v45 : i64, !llvm.ptr
  %v66 = llvm.load %v47 : !llvm.ptr -> i64
  %v67 = arith.constant 1 : i64
  %v68 = arith.addi %v66, %v67 : i64
  llvm.store %v68, %v47 : i64, !llvm.ptr
  scf.yield
  }
  %v69 = llvm.mlir.addressof @".str300" : !llvm.ptr
  func.call @"slarp.emit"(%v69) : (!llvm.ptr) -> ()
  %v70 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v70) : (i64) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v71 = llvm.mlir.addressof @".str301" : !llvm.ptr
  func.call @"slarp.emit"(%v71) : (!llvm.ptr) -> ()
  %v72 = arith.constant 1 : i1
  %v73 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v72, %v73 : i1, !llvm.ptr
  scf.while : () -> () {
  %v74 = llvm.load %v22 : !llvm.ptr -> i64
  %v75 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v76 = llvm.getelementptr %v75[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v77 = llvm.load %v76 : !llvm.ptr -> i64
  %v78 = arith.cmpi slt, %v74, %v77 : i64
  scf.condition(%v78)
  } do {
  %v79 = llvm.mlir.addressof @"slarp.cap-sym" : !llvm.ptr
  %v80 = llvm.load %v20 : !llvm.ptr -> i64
  %v81 = llvm.load %v22 : !llvm.ptr -> i64
  %v82 = arith.addi %v80, %v81 : i64
  %v83 = llvm.getelementptr %v79[%v82] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v84 = llvm.load %v83 : !llvm.ptr -> i64
  %v85 = arith.constant 1 : i64
  %v86 = llvm.load %v22 : !llvm.ptr -> i64
  %v87 = arith.constant 2 : i64
  %v88 = arith.addi %v86, %v87 : i64
  %v89 = func.call @"slarp.emit-env-member"(%v85, %v1, %v88) : (i64, i64, i64) -> i64
  %v90 = llvm.mlir.addressof @"slarp.cap-type" : !llvm.ptr
  %v91 = llvm.load %v20 : !llvm.ptr -> i64
  %v92 = llvm.load %v22 : !llvm.ptr -> i64
  %v93 = arith.addi %v91, %v92 : i64
  %v94 = llvm.getelementptr %v90[%v93] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v95 = llvm.load %v94 : !llvm.ptr -> i64
  %v96 = arith.constant 1 : i1
  %v97 = arith.constant 0 : i1
  func.call @"slarp.push-env"(%v84, %v89, %v95, %v96, %v97) : (i64, i64, i64, i1, i1) -> ()
  %v98 = llvm.load %v22 : !llvm.ptr -> i64
  %v99 = arith.constant 1 : i64
  %v100 = arith.addi %v98, %v99 : i64
  llvm.store %v100, %v22 : i64, !llvm.ptr
  scf.yield
  }
  %v101 = llvm.load %v22 : !llvm.ptr -> i64
  %v102 = llvm.mlir.addressof @"slarp.capture-count" : !llvm.ptr
  llvm.store %v101, %v102 : i64, !llvm.ptr
  %v103 = llvm.load %v16 : !llvm.ptr -> i64
  %v104 = func.call @"slarp.value"(%v103) : (i64) -> i64
  llvm.store %v104, %v105 : i64, !llvm.ptr
  %v106 = arith.constant 2 : i64
  llvm.store %v106, %v107 : i64, !llvm.ptr
  scf.while : () -> () {
  %v108 = llvm.load %v105 : !llvm.ptr -> i64
  %v109 = arith.constant 0 : i64
  %v110 = arith.cmpi ne, %v108, %v109 : i64
  scf.condition(%v110)
  } do {
  %v111 = llvm.load %v107 : !llvm.ptr -> i64
  %v112 = func.call @"slarp.type-of"(%v111) : (i64) -> i64
  llvm.store %v112, %v113 : i64, !llvm.ptr
  %v114 = llvm.load %v113 : !llvm.ptr -> i64
  %v115 = func.call @"slarp.managed"(%v114) : (i64) -> i1
  llvm.store %v115, %v116 : i1, !llvm.ptr
  %v117 = arith.constant 1 : i1
  %v118 = arith.xori %v115, %v117 : i1
  scf.if %v118 {
  %v119 = llvm.load %v113 : !llvm.ptr -> i64
  %v120 = func.call @"slarp.is-data"(%v119) : (i64) -> i1
  llvm.store %v120, %v116 : i1, !llvm.ptr
  }
  %v121 = llvm.load %v116 : !llvm.ptr -> i1
  scf.if %v121 {
  %v122 = llvm.load %v105 : !llvm.ptr -> i64
  %v123 = func.call @"slarp.value"(%v122) : (i64) -> i64
  %v124 = llvm.load %v107 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v123, %v124) : (i64, i64) -> ()
  %v125 = llvm.mlir.addressof @"slarp.env-mut" : !llvm.ptr
  %v126 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v127 = llvm.load %v126 : !llvm.ptr -> i64
  %v128 = arith.constant 1 : i64
  %v129 = arith.subi %v127, %v128 : i64
  %v130 = llvm.getelementptr %v125[%v129] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v131 = arith.constant 0 : i1
  llvm.store %v131, %v130 : i1, !llvm.ptr
  } else {
  %v132 = llvm.load %v105 : !llvm.ptr -> i64
  %v133 = func.call @"slarp.value"(%v132) : (i64) -> i64
  %v134 = llvm.load %v107 : !llvm.ptr -> i64
  %v135 = llvm.load %v113 : !llvm.ptr -> i64
  %v136 = arith.constant 0 : i1
  %v137 = arith.constant 0 : i1
  func.call @"slarp.push-env"(%v133, %v134, %v135, %v136, %v137) : (i64, i64, i64, i1, i1) -> ()
  }
  %v138 = llvm.load %v105 : !llvm.ptr -> i64
  %v139 = func.call @"slarp.next"(%v138) : (i64) -> i64
  llvm.store %v139, %v105 : i64, !llvm.ptr
  %v140 = llvm.load %v107 : !llvm.ptr -> i64
  %v141 = arith.constant 1 : i64
  %v142 = arith.addi %v140, %v141 : i64
  llvm.store %v142, %v107 : i64, !llvm.ptr
  scf.yield
  }
  %v143 = llvm.load %v16 : !llvm.ptr -> i64
  %v144 = func.call @"slarp.next"(%v143) : (i64) -> i64
  %v145 = func.call @"slarp.gen"(%v144) : (i64) -> i64
  llvm.store %v145, %v146 : i64, !llvm.ptr
  %v147 = llvm.load %v12 : !llvm.ptr -> i64
  %v148 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v149 = llvm.load %v148 : !llvm.ptr -> i64
  %v150 = arith.cmpi eq, %v147, %v149 : i64
  scf.if %v150 {
  %v151 = llvm.load %v146 : !llvm.ptr -> i64
  func.call @"slarp.drop-value"(%v151) : (i64) -> ()
  %v152 = llvm.mlir.addressof @"slarp.capture-count" : !llvm.ptr
  %v153 = llvm.load %v152 : !llvm.ptr -> i64
  %v154 = arith.constant 0 : i64
  %v155 = llvm.load %v5 : !llvm.ptr -> i64
  %v156 = func.call @"slarp.line-of"(%v155) : (i64) -> i64
  func.call @"slarp.scope-end"(%v153, %v154, %v156) : (i64, i64, i64) -> ()
  %v157 = llvm.mlir.addressof @".str302" : !llvm.ptr
  func.call @"slarp.emit"(%v157) : (!llvm.ptr) -> ()
  } else {
  %v158 = llvm.load %v146 : !llvm.ptr -> i64
  %v159 = llvm.load %v12 : !llvm.ptr -> i64
  %v160 = llvm.load %v5 : !llvm.ptr -> i64
  %v161 = func.call @"slarp.line-of"(%v160) : (i64) -> i64
  func.call @"slarp.expect"(%v158, %v159, %v161) : (i64, i64, i64) -> ()
  %v162 = llvm.mlir.addressof @"slarp.capture-count" : !llvm.ptr
  %v163 = llvm.load %v162 : !llvm.ptr -> i64
  %v164 = llvm.load %v146 : !llvm.ptr -> i64
  %v165 = llvm.load %v5 : !llvm.ptr -> i64
  %v166 = func.call @"slarp.line-of"(%v165) : (i64) -> i64
  func.call @"slarp.scope-end"(%v163, %v164, %v166) : (i64, i64, i64) -> ()
  %v167 = llvm.mlir.addressof @".str303" : !llvm.ptr
  func.call @"slarp.emit"(%v167) : (!llvm.ptr) -> ()
  %v168 = llvm.load %v146 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v168) : (i64) -> ()
  %v169 = llvm.mlir.addressof @".str304" : !llvm.ptr
  func.call @"slarp.emit"(%v169) : (!llvm.ptr) -> ()
  %v170 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v170) : (i64) -> ()
  %v171 = llvm.mlir.addressof @".str305" : !llvm.ptr
  func.call @"slarp.emit"(%v171) : (!llvm.ptr) -> ()
  }
  %v172 = arith.constant 0 : i1
  %v173 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v172, %v173 : i1, !llvm.ptr
  %v174 = arith.constant 0 : i64
  %v175 = llvm.mlir.addressof @"slarp.capture-count" : !llvm.ptr
  llvm.store %v174, %v175 : i64, !llvm.ptr
  %v176 = arith.constant 0 : i64
  llvm.store %v176, %v177 : i64, !llvm.ptr
  scf.while : () -> () {
  %v178 = llvm.load %v177 : !llvm.ptr -> i64
  %v179 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v180 = llvm.load %v179 : !llvm.ptr -> i64
  %v181 = arith.cmpi slt, %v178, %v180 : i64
  scf.condition(%v181)
  } do {
  %v182 = llvm.mlir.addressof @"slarp.body" : !llvm.ptr
  %v183 = llvm.load %v177 : !llvm.ptr -> i64
  %v184 = llvm.getelementptr %v182[%v183] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v185 = llvm.load %v184 : !llvm.ptr -> i8
  func.call @"slarp.put"(%v185) : (i8) -> ()
  %v186 = llvm.load %v177 : !llvm.ptr -> i64
  %v187 = arith.constant 1 : i64
  %v188 = arith.addi %v186, %v187 : i64
  llvm.store %v188, %v177 : i64, !llvm.ptr
  scf.yield
  }
  %v189 = llvm.mlir.addressof @"slarp.lambda-caps" : !llvm.ptr
  %v190 = llvm.getelementptr %v189[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v191 = llvm.load %v190 : !llvm.ptr -> i64
  %v192 = arith.constant 0 : i64
  %v193 = arith.cmpi sgt, %v191, %v192 : i64
  scf.if %v193 {
  func.call @"slarp.emit-env-drop"(%v1) : (i64) -> ()
  func.call @"slarp.emit-env-copy"(%v1) : (i64) -> ()
  }
  func.return
}
func.func private @"slarp.emit-lambdas"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = arith.constant 0 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  scf.while : () -> () {
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"slarp.lambda-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v3, %v5 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.load %v2 : !llvm.ptr -> i64
  func.call @"slarp.emit-lambda"(%v7) : (i64) -> ()
  %v8 = llvm.load %v2 : !llvm.ptr -> i64
  %v9 = arith.constant 1 : i64
  %v10 = arith.addi %v8, %v9 : i64
  llvm.store %v10, %v2 : i64, !llvm.ptr
  scf.yield
  }
  %v11 = arith.constant 0 : i64
  %v12 = llvm.mlir.addressof @"slarp.lambda-count" : !llvm.ptr
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = arith.constant 0 : i64
  %v14 = llvm.mlir.addressof @"slarp.cap-count" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.emit-thunk"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.ty-arg"(%v3) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = arith.constant 0 : i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.mlir.addressof @".str306" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi eq, %v2, %v9 : i64
  scf.if %v10 {
  %v11 = llvm.mlir.addressof @".str307" : !llvm.ptr
  llvm.store %v11, %v12 : !llvm.ptr, !llvm.ptr
  } else {
  %v13 = llvm.mlir.addressof @".str308" : !llvm.ptr
  llvm.store %v13, %v12 : !llvm.ptr, !llvm.ptr
  }
  %v14 = llvm.load %v12 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.emit"(%v14) : (!llvm.ptr) -> ()
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi eq, %v2, %v15 : i64
  scf.if %v16 {
  llvm.store %v1, %v17 : i64, !llvm.ptr
  } else {
  llvm.store %v2, %v17 : i64, !llvm.ptr
  }
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v18) : (i64) -> ()
  %v19 = llvm.mlir.addressof @".str309" : !llvm.ptr
  func.call @"slarp.emit"(%v19) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v20 = llvm.load %v7 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.params-of"(%v3) : (i64) -> i64
  %v22 = arith.cmpi slt, %v20, %v21 : i64
  scf.condition(%v22)
  } do {
  %v23 = llvm.mlir.addressof @".str310" : !llvm.ptr
  func.call @"slarp.emit"(%v23) : (!llvm.ptr) -> ()
  %v24 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v24) : (i64) -> ()
  %v25 = llvm.mlir.addressof @".str311" : !llvm.ptr
  func.call @"slarp.emit"(%v25) : (!llvm.ptr) -> ()
  %v26 = llvm.load %v7 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.param-of"(%v3, %v26) : (i64, i64) -> i64
  func.call @"slarp.emit-type"(%v27) : (i64) -> ()
  %v28 = llvm.load %v7 : !llvm.ptr -> i64
  %v29 = arith.constant 1 : i64
  %v30 = arith.addi %v28, %v29 : i64
  llvm.store %v30, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v31 = llvm.mlir.addressof @".str312" : !llvm.ptr
  func.call @"slarp.emit"(%v31) : (!llvm.ptr) -> ()
  %v32 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v32) : (i64) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v33 = llvm.load %v5 : !llvm.ptr -> i64
  %v34 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  %v36 = arith.cmpi eq, %v33, %v35 : i64
  scf.if %v36 {
  %v37 = llvm.mlir.addressof @".str313" : !llvm.ptr
  llvm.store %v37, %v38 : !llvm.ptr, !llvm.ptr
  } else {
  %v39 = llvm.mlir.addressof @".str314" : !llvm.ptr
  llvm.store %v39, %v38 : !llvm.ptr, !llvm.ptr
  }
  %v40 = llvm.load %v38 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.emit"(%v40) : (!llvm.ptr) -> ()
  %v41 = llvm.mlir.addressof @".str315" : !llvm.ptr
  func.call @"slarp.emit"(%v41) : (!llvm.ptr) -> ()
  %v42 = arith.constant 0 : i64
  %v43 = arith.cmpi eq, %v2, %v42 : i64
  scf.if %v43 {
  func.call @"slarp.emit-link"(%v1) : (i64) -> ()
  } else {
  func.call @"slarp.emit-instance-link"(%v2) : (i64) -> ()
  }
  %v44 = arith.constant 40 : i8
  func.call @"slarp.put"(%v44) : (i8) -> ()
  %v45 = arith.constant 0 : i64
  llvm.store %v45, %v7 : i64, !llvm.ptr
  scf.while : () -> () {
  %v46 = llvm.load %v7 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.params-of"(%v3) : (i64) -> i64
  %v48 = arith.cmpi slt, %v46, %v47 : i64
  scf.condition(%v48)
  } do {
  %v49 = llvm.load %v7 : !llvm.ptr -> i64
  %v50 = arith.constant 0 : i64
  %v51 = arith.cmpi sgt, %v49, %v50 : i64
  scf.if %v51 {
  %v52 = llvm.mlir.addressof @".str316" : !llvm.ptr
  func.call @"slarp.emit"(%v52) : (!llvm.ptr) -> ()
  }
  %v53 = llvm.mlir.addressof @".str317" : !llvm.ptr
  func.call @"slarp.emit"(%v53) : (!llvm.ptr) -> ()
  %v54 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-int"(%v54) : (i64) -> ()
  %v55 = llvm.load %v7 : !llvm.ptr -> i64
  %v56 = arith.constant 1 : i64
  %v57 = arith.addi %v55, %v56 : i64
  llvm.store %v57, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v58 = llvm.mlir.addressof @".str318" : !llvm.ptr
  func.call @"slarp.emit"(%v58) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-params"(%v3) : (i64) -> ()
  %v59 = llvm.mlir.addressof @".str319" : !llvm.ptr
  func.call @"slarp.emit"(%v59) : (!llvm.ptr) -> ()
  %v60 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v60) : (i64) -> ()
  %v61 = llvm.load %v5 : !llvm.ptr -> i64
  %v62 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v63 = llvm.load %v62 : !llvm.ptr -> i64
  %v64 = arith.cmpi eq, %v61, %v63 : i64
  scf.if %v64 {
  %v65 = llvm.mlir.addressof @".str320" : !llvm.ptr
  func.call @"slarp.emit"(%v65) : (!llvm.ptr) -> ()
  } else {
  %v66 = llvm.mlir.addressof @".str321" : !llvm.ptr
  func.call @"slarp.emit"(%v66) : (!llvm.ptr) -> ()
  %v67 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v67) : (i64) -> ()
  %v68 = llvm.mlir.addressof @".str322" : !llvm.ptr
  func.call @"slarp.emit"(%v68) : (!llvm.ptr) -> ()
  }
  func.return
}
func.func private @"slarp.emit-fn-support"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.make-type"(%v2, %v4) : (i64, i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 0 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.first-capture-line" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi ne, %v10, %v11 : i64
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.constant 0 : i64
  %v17 = arith.cmpi eq, %v15, %v16 : i64
  llvm.store %v17, %v13 : i1, !llvm.ptr
  }
  %v18 = llvm.load %v13 : !llvm.ptr -> i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @".str323" : !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = llvm.load %v6 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.find-hook"(%v19, %v21, %v22) : (!llvm.ptr, i64, i64) -> i64
  %v24 = arith.constant 0 : i64
  %v25 = arith.cmpi slt, %v23, %v24 : i64
  llvm.store %v25, %v26 : i1, !llvm.ptr
  %v27 = arith.constant 1 : i1
  %v28 = arith.xori %v25, %v27 : i1
  scf.if %v28 {
  %v29 = llvm.mlir.addressof @".str324" : !llvm.ptr
  %v30 = llvm.load %v6 : !llvm.ptr -> i64
  %v31 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.find-hook"(%v29, %v30, %v32) : (!llvm.ptr, i64, i64) -> i64
  %v34 = arith.constant 0 : i64
  %v35 = arith.cmpi slt, %v33, %v34 : i64
  llvm.store %v35, %v26 : i1, !llvm.ptr
  }
  %v36 = llvm.load %v26 : !llvm.ptr -> i1
  scf.if %v36 {
  %v37 = llvm.mlir.addressof @"slarp.first-capture-line" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = llvm.mlir.addressof @".str325" : !llvm.ptr
  func.call @"slarp.die"(%v38, %v39) : (i64, !llvm.ptr) -> ()
  }
  func.call @"slarp.emit-array-support"() : () -> ()
  }
  %v40 = llvm.mlir.addressof @"slarp.fn-values" : !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i1
  scf.if %v41 {
  %v42 = llvm.mlir.addressof @".str326" : !llvm.ptr
  func.call @"slarp.emit"(%v42) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v43 = llvm.mlir.addressof @".str327" : !llvm.ptr
  func.call @"slarp.emit"(%v43) : (!llvm.ptr) -> ()
  %v44 = llvm.mlir.addressof @".str328" : !llvm.ptr
  func.call @"slarp.emit"(%v44) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v45 = llvm.mlir.addressof @".str329" : !llvm.ptr
  func.call @"slarp.emit"(%v45) : (!llvm.ptr) -> ()
  }
  scf.while : () -> () {
  %v46 = llvm.load %v8 : !llvm.ptr -> i64
  %v47 = llvm.mlir.addressof @"slarp.global-count" : !llvm.ptr
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  %v49 = arith.cmpi slt, %v46, %v48 : i64
  scf.condition(%v49)
  } do {
  %v50 = llvm.mlir.addressof @"slarp.global-sym" : !llvm.ptr
  %v51 = llvm.load %v8 : !llvm.ptr -> i64
  %v52 = llvm.getelementptr %v50[%v51] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v53 = llvm.load %v52 : !llvm.ptr -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  %v55 = llvm.mlir.addressof @"slarp.sym-thunk" : !llvm.ptr
  %v56 = llvm.load %v54 : !llvm.ptr -> i64
  %v57 = llvm.getelementptr %v55[%v56] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v58 = llvm.load %v57 : !llvm.ptr -> i1
  scf.if %v58 {
  %v59 = llvm.load %v54 : !llvm.ptr -> i64
  %v60 = arith.constant 0 : i64
  %v61 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v62 = llvm.load %v54 : !llvm.ptr -> i64
  %v63 = llvm.getelementptr %v61[%v62] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v64 = llvm.load %v63 : !llvm.ptr -> i64
  func.call @"slarp.emit-thunk"(%v59, %v60, %v64) : (i64, i64, i64) -> ()
  }
  %v65 = llvm.load %v8 : !llvm.ptr -> i64
  %v66 = arith.constant 1 : i64
  %v67 = arith.addi %v65, %v66 : i64
  llvm.store %v67, %v8 : i64, !llvm.ptr
  scf.yield
  }
  %v68 = arith.constant 1 : i64
  llvm.store %v68, %v8 : i64, !llvm.ptr
  scf.while : () -> () {
  %v69 = llvm.load %v8 : !llvm.ptr -> i64
  %v70 = llvm.mlir.addressof @"slarp.inst-count" : !llvm.ptr
  %v71 = llvm.load %v70 : !llvm.ptr -> i64
  %v72 = arith.cmpi slt, %v69, %v71 : i64
  scf.condition(%v72)
  } do {
  %v73 = llvm.mlir.addressof @"slarp.inst-thunk" : !llvm.ptr
  %v74 = llvm.load %v8 : !llvm.ptr -> i64
  %v75 = llvm.getelementptr %v73[%v74] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v76 = llvm.load %v75 : !llvm.ptr -> i1
  scf.if %v76 {
  %v77 = arith.constant 0 : i64
  %v78 = llvm.load %v8 : !llvm.ptr -> i64
  %v79 = llvm.mlir.addressof @"slarp.inst-type" : !llvm.ptr
  %v80 = llvm.load %v8 : !llvm.ptr -> i64
  %v81 = llvm.getelementptr %v79[%v80] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v82 = llvm.load %v81 : !llvm.ptr -> i64
  func.call @"slarp.emit-thunk"(%v77, %v78, %v82) : (i64, i64, i64) -> ()
  }
  %v83 = llvm.load %v8 : !llvm.ptr -> i64
  %v84 = arith.constant 1 : i64
  %v85 = arith.addi %v83, %v84 : i64
  llvm.store %v85, %v8 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.new-term"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi slt, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  llvm.store %v9, %v10 : i64, !llvm.ptr
  }
  %v11 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.max-terms" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v14, %v16) : (i64, i64) -> ()
  %v17 = llvm.load %v13 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = arith.addi %v17, %v18 : i64
  %v20 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.mlir.addressof @"slarp.tm-kind" : !llvm.ptr
  %v22 = llvm.load %v13 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v23 : i64, !llvm.ptr
  %v24 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v25 = llvm.load %v13 : !llvm.ptr -> i64
  %v26 = llvm.getelementptr %v24[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v26 : i64, !llvm.ptr
  %v27 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v27 : i64
}
func.func private @"slarp.new-var"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = arith.constant -1 : i64
  %v4 = func.call @"slarp.new-term"(%v2, %v3) : (i64, i64) -> i64
  func.return %v4 : i64
}
func.func private @"slarp.is-var"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi sge, %v1, %v3 : i64
  llvm.store %v4, %v5 : i1, !llvm.ptr
  scf.if %v4 {
  %v6 = llvm.mlir.addressof @"slarp.tm-kind" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi eq, %v8, %v10 : i64
  llvm.store %v11, %v5 : i1, !llvm.ptr
  }
  %v12 = llvm.load %v5 : !llvm.ptr -> i1
  func.return %v12 : i1
}
func.func private @"slarp.tm-find"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  llvm.store %v1, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v2 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.is-var"(%v4) : (i64) -> i1
  llvm.store %v5, %v6 : i1, !llvm.ptr
  scf.if %v5 {
  %v7 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v8 = llvm.load %v2 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi sge, %v10, %v11 : i64
  llvm.store %v12, %v6 : i1, !llvm.ptr
  }
  %v13 = llvm.load %v6 : !llvm.ptr -> i1
  scf.condition(%v13)
  } do {
  %v14 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v15 = llvm.load %v2 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v2 : i64, !llvm.ptr
  scf.yield
  }
  scf.while : () -> () {
  %v18 = llvm.load %v3 : !llvm.ptr -> i64
  %v19 = llvm.load %v2 : !llvm.ptr -> i64
  %v20 = arith.cmpi ne, %v18, %v19 : i64
  scf.condition(%v20)
  } do {
  %v21 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v27 = llvm.load %v3 : !llvm.ptr -> i64
  %v28 = llvm.getelementptr %v26[%v27] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v29 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v29, %v28 : i64, !llvm.ptr
  %v30 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v30, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v31 = llvm.load %v2 : !llvm.ptr -> i64
  func.return %v31 : i64
}
func.func private @"slarp.tm-kind-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi slt, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = llvm.mlir.addressof @"slarp.tm-kind" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v6 : i64, !llvm.ptr
  }
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v10 : i64
}
func.func private @"slarp.tm-arg"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi slt, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = func.call @"slarp.ty-arg"(%v1) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v6 : i64, !llvm.ptr
  }
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v10 : i64
}
func.func private @"slarp.tm-params"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi slt, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = func.call @"slarp.params-of"(%v1) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = llvm.mlir.addressof @"slarp.tm-n" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v6 : i64, !llvm.ptr
  }
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v10 : i64
}
func.func private @"slarp.tm-param"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi slt, %v1, %v4 : i64
  scf.if %v5 {
  %v6 = func.call @"slarp.param-of"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  } else {
  %v8 = llvm.mlir.addressof @"slarp.tp" : !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.tm-b" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.addi %v11, %v2 : i64
  %v13 = llvm.getelementptr %v8[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  llvm.store %v14, %v7 : i64, !llvm.ptr
  }
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v15 : i64
}
func.func private @"slarp.ts-push"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"slarp.max-scratch" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v3, %v5) : (i64, i64) -> ()
  %v6 = llvm.mlir.addressof @"slarp.ts" : !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v6[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 1 : i64
  %v13 = arith.addi %v11, %v12 : i64
  %v14 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.tm-make"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.tm-find"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi ne, %v10, %v12 : i64
  llvm.store %v13, %v14 : i1, !llvm.ptr
  scf.if %v13 {
  %v15 = llvm.load %v4 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.is-ref"(%v15) : (i64) -> i1
  %v17 = arith.constant 1 : i1
  %v18 = arith.xori %v16, %v17 : i1
  llvm.store %v18, %v14 : i1, !llvm.ptr
  }
  %v19 = llvm.load %v14 : !llvm.ptr -> i1
  llvm.store %v19, %v9 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v9 : !llvm.ptr -> i1
  scf.if %v20 {
  %v21 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = arith.cmpi eq, %v1, %v22 : i64
  llvm.store %v23, %v24 : i1, !llvm.ptr
  scf.if %v23 {
  %v25 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 0 : i64
  %v28 = arith.cmpi eq, %v26, %v27 : i64
  llvm.store %v28, %v24 : i1, !llvm.ptr
  }
  %v29 = llvm.load %v24 : !llvm.ptr -> i1
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  llvm.store %v31, %v32 : i64, !llvm.ptr
  }
  %v33 = llvm.load %v4 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.make-type"(%v1, %v33) : (i64, i64) -> i64
  llvm.store %v34, %v35 : i64, !llvm.ptr
  } else {
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.new-term"(%v1, %v36) : (i64, i64) -> i64
  llvm.store %v37, %v35 : i64, !llvm.ptr
  }
  %v38 = llvm.load %v35 : !llvm.ptr -> i64
  func.return %v38 : i64
}
func.func private @"slarp.tm-make-fn"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v1, %v3 : i64, !llvm.ptr
  %v4 = func.call @"slarp.tm-find"(%v2) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.cmpi slt, %v6, %v8 : i64
  llvm.store %v9, %v10 : i1, !llvm.ptr
  scf.while : () -> () {
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  %v12 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi slt, %v11, %v13 : i64
  scf.condition(%v14)
  } do {
  %v15 = llvm.mlir.addressof @"slarp.ts" : !llvm.ptr
  %v16 = llvm.load %v3 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v15[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.tm-find"(%v18) : (i64) -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.mlir.addressof @"slarp.ts" : !llvm.ptr
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v24, %v23 : i64, !llvm.ptr
  %v25 = llvm.load %v20 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.cmpi sge, %v25, %v27 : i64
  llvm.store %v28, %v29 : i1, !llvm.ptr
  %v30 = arith.constant 1 : i1
  %v31 = arith.xori %v28, %v30 : i1
  scf.if %v31 {
  %v32 = llvm.load %v20 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi eq, %v32, %v34 : i64
  llvm.store %v35, %v29 : i1, !llvm.ptr
  }
  %v36 = llvm.load %v29 : !llvm.ptr -> i1
  scf.if %v36 {
  %v37 = arith.constant 0 : i1
  llvm.store %v37, %v10 : i1, !llvm.ptr
  }
  %v38 = llvm.load %v3 : !llvm.ptr -> i64
  %v39 = arith.constant 1 : i64
  %v40 = arith.addi %v38, %v39 : i64
  llvm.store %v40, %v3 : i64, !llvm.ptr
  scf.yield
  }
  llvm.store %v1, %v3 : i64, !llvm.ptr
  %v41 = llvm.load %v10 : !llvm.ptr -> i1
  scf.if %v41 {
  %v42 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  llvm.store %v43, %v44 : i64, !llvm.ptr
  scf.while : () -> () {
  %v45 = llvm.load %v3 : !llvm.ptr -> i64
  %v46 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = arith.cmpi slt, %v45, %v47 : i64
  scf.condition(%v48)
  } do {
  %v49 = llvm.mlir.addressof @"slarp.ts" : !llvm.ptr
  %v50 = llvm.load %v3 : !llvm.ptr -> i64
  %v51 = llvm.getelementptr %v49[%v50] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  func.call @"slarp.push-param"(%v52) : (i64) -> ()
  %v53 = llvm.load %v3 : !llvm.ptr -> i64
  %v54 = arith.constant 1 : i64
  %v55 = arith.addi %v53, %v54 : i64
  llvm.store %v55, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v56 = llvm.load %v44 : !llvm.ptr -> i64
  %v57 = llvm.load %v5 : !llvm.ptr -> i64
  %v58 = func.call @"slarp.make-fn-type"(%v56, %v57) : (i64, i64) -> i64
  llvm.store %v58, %v5 : i64, !llvm.ptr
  } else {
  %v59 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v60 = llvm.load %v59 : !llvm.ptr -> i64
  %v61 = llvm.load %v5 : !llvm.ptr -> i64
  %v62 = func.call @"slarp.new-term"(%v60, %v61) : (i64, i64) -> i64
  llvm.store %v62, %v5 : i64, !llvm.ptr
  %v63 = llvm.mlir.addressof @"slarp.tm-b" : !llvm.ptr
  %v64 = llvm.load %v5 : !llvm.ptr -> i64
  %v65 = llvm.getelementptr %v63[%v64] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v66 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  %v67 = llvm.load %v66 : !llvm.ptr -> i64
  llvm.store %v67, %v65 : i64, !llvm.ptr
  %v68 = llvm.mlir.addressof @"slarp.tm-n" : !llvm.ptr
  %v69 = llvm.load %v5 : !llvm.ptr -> i64
  %v70 = llvm.getelementptr %v68[%v69] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v71 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v72 = llvm.load %v71 : !llvm.ptr -> i64
  %v73 = arith.subi %v72, %v1 : i64
  llvm.store %v73, %v70 : i64, !llvm.ptr
  %v74 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  %v75 = llvm.load %v74 : !llvm.ptr -> i64
  %v76 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v77 = llvm.load %v76 : !llvm.ptr -> i64
  %v78 = arith.subi %v77, %v1 : i64
  %v79 = arith.addi %v75, %v78 : i64
  %v80 = llvm.mlir.addressof @"slarp.max-terms" : !llvm.ptr
  %v81 = llvm.load %v80 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v79, %v81) : (i64, i64) -> ()
  scf.while : () -> () {
  %v82 = llvm.load %v3 : !llvm.ptr -> i64
  %v83 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v84 = llvm.load %v83 : !llvm.ptr -> i64
  %v85 = arith.cmpi slt, %v82, %v84 : i64
  scf.condition(%v85)
  } do {
  %v86 = llvm.mlir.addressof @"slarp.tp" : !llvm.ptr
  %v87 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  %v88 = llvm.load %v87 : !llvm.ptr -> i64
  %v89 = llvm.getelementptr %v86[%v88] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v90 = llvm.mlir.addressof @"slarp.ts" : !llvm.ptr
  %v91 = llvm.load %v3 : !llvm.ptr -> i64
  %v92 = llvm.getelementptr %v90[%v91] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v93 = llvm.load %v92 : !llvm.ptr -> i64
  llvm.store %v93, %v89 : i64, !llvm.ptr
  %v94 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  %v95 = llvm.load %v94 : !llvm.ptr -> i64
  %v96 = arith.constant 1 : i64
  %v97 = arith.addi %v95, %v96 : i64
  %v98 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  llvm.store %v97, %v98 : i64, !llvm.ptr
  %v99 = llvm.load %v3 : !llvm.ptr -> i64
  %v100 = arith.constant 1 : i64
  %v101 = arith.addi %v99, %v100 : i64
  llvm.store %v101, %v3 : i64, !llvm.ptr
  scf.yield
  }
  }
  %v102 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  llvm.store %v1, %v102 : i64, !llvm.ptr
  %v103 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v103 : i64
}
func.func private @"slarp.too-much-work"() -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.work" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = arith.constant 1 : i64
  %v4 = arith.addi %v2, %v3 : i64
  %v5 = llvm.mlir.addressof @"slarp.work" : !llvm.ptr
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.work" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.max-work" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi sgt, %v7, %v9 : i64
  scf.if %v10 {
  %v11 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @".str330" : !llvm.ptr
  func.call @"slarp.die"(%v12, %v13) : (i64, !llvm.ptr) -> ()
  }
  %v14 = arith.constant 0 : i1
  func.return %v14 : i1
}
func.func private @"slarp.occurs"(%v1: i64, %v2: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v60 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v67 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.tm-find"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.tm-kind-of"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = arith.constant 0 : i1
  llvm.store %v10, %v11 : i1, !llvm.ptr
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v12, %v14 : i64
  scf.if %v15 {
  %v16 = arith.constant 0 : i1
  llvm.store %v16, %v17 : i1, !llvm.ptr
  } else {
  %v18 = func.call @"slarp.too-much-work"() : () -> i1
  scf.if %v18 {
  %v19 = arith.constant 0 : i1
  llvm.store %v19, %v20 : i1, !llvm.ptr
  } else {
  %v21 = llvm.load %v4 : !llvm.ptr -> i64
  %v22 = arith.cmpi eq, %v21, %v1 : i64
  scf.if %v22 {
  %v23 = arith.constant 1 : i1
  llvm.store %v23, %v24 : i1, !llvm.ptr
  } else {
  %v25 = llvm.load %v7 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.cmpi eq, %v25, %v27 : i64
  llvm.store %v28, %v29 : i1, !llvm.ptr
  %v30 = arith.constant 1 : i1
  %v31 = arith.xori %v28, %v30 : i1
  scf.if %v31 {
  %v32 = llvm.load %v7 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi eq, %v32, %v34 : i64
  llvm.store %v35, %v29 : i1, !llvm.ptr
  }
  %v36 = llvm.load %v29 : !llvm.ptr -> i1
  scf.if %v36 {
  %v37 = arith.constant 0 : i1
  llvm.store %v37, %v38 : i1, !llvm.ptr
  } else {
  %v39 = llvm.load %v7 : !llvm.ptr -> i64
  %v40 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  %v42 = arith.cmpi eq, %v39, %v41 : i64
  scf.if %v42 {
  scf.while : () -> () {
  %v43 = llvm.load %v11 : !llvm.ptr -> i1
  %v44 = arith.constant 1 : i1
  %v45 = arith.xori %v43, %v44 : i1
  llvm.store %v45, %v46 : i1, !llvm.ptr
  scf.if %v45 {
  %v47 = llvm.load %v9 : !llvm.ptr -> i64
  %v48 = llvm.load %v4 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.tm-params"(%v48) : (i64) -> i64
  %v50 = arith.cmpi slt, %v47, %v49 : i64
  llvm.store %v50, %v46 : i1, !llvm.ptr
  }
  %v51 = llvm.load %v46 : !llvm.ptr -> i1
  scf.condition(%v51)
  } do {
  %v52 = llvm.load %v4 : !llvm.ptr -> i64
  %v53 = llvm.load %v9 : !llvm.ptr -> i64
  %v54 = func.call @"slarp.tm-param"(%v52, %v53) : (i64, i64) -> i64
  %v55 = func.call @"slarp.occurs"(%v1, %v54) : (i64, i64) -> i1
  llvm.store %v55, %v11 : i1, !llvm.ptr
  %v56 = llvm.load %v9 : !llvm.ptr -> i64
  %v57 = arith.constant 1 : i64
  %v58 = arith.addi %v56, %v57 : i64
  llvm.store %v58, %v9 : i64, !llvm.ptr
  scf.yield
  }
  %v59 = llvm.load %v11 : !llvm.ptr -> i1
  llvm.store %v59, %v60 : i1, !llvm.ptr
  %v61 = arith.constant 1 : i1
  %v62 = arith.xori %v59, %v61 : i1
  scf.if %v62 {
  %v63 = llvm.load %v4 : !llvm.ptr -> i64
  %v64 = func.call @"slarp.tm-arg"(%v63) : (i64) -> i64
  %v65 = func.call @"slarp.occurs"(%v1, %v64) : (i64, i64) -> i1
  llvm.store %v65, %v60 : i1, !llvm.ptr
  }
  %v66 = llvm.load %v60 : !llvm.ptr -> i1
  llvm.store %v66, %v67 : i1, !llvm.ptr
  } else {
  %v68 = llvm.load %v4 : !llvm.ptr -> i64
  %v69 = func.call @"slarp.tm-arg"(%v68) : (i64) -> i64
  %v70 = func.call @"slarp.occurs"(%v1, %v69) : (i64, i64) -> i1
  llvm.store %v70, %v67 : i1, !llvm.ptr
  }
  %v71 = llvm.load %v67 : !llvm.ptr -> i1
  llvm.store %v71, %v38 : i1, !llvm.ptr
  }
  %v72 = llvm.load %v38 : !llvm.ptr -> i1
  llvm.store %v72, %v24 : i1, !llvm.ptr
  }
  %v73 = llvm.load %v24 : !llvm.ptr -> i1
  llvm.store %v73, %v20 : i1, !llvm.ptr
  }
  %v74 = llvm.load %v20 : !llvm.ptr -> i1
  llvm.store %v74, %v17 : i1, !llvm.ptr
  }
  %v75 = llvm.load %v17 : !llvm.ptr -> i1
  func.return %v75 : i1
}
func.func private @"slarp.unify-fn"(%v1: i64, %v2: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.tm-params"(%v1) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.tm-params"(%v2) : (i64) -> i64
  %v9 = arith.cmpi eq, %v7, %v8 : i64
  llvm.store %v9, %v10 : i1, !llvm.ptr
  scf.while : () -> () {
  %v11 = llvm.load %v10 : !llvm.ptr -> i1
  llvm.store %v11, %v12 : i1, !llvm.ptr
  scf.if %v11 {
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v13, %v14 : i64
  llvm.store %v15, %v12 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v12 : !llvm.ptr -> i1
  scf.condition(%v16)
  } do {
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.tm-param"(%v1, %v17) : (i64, i64) -> i64
  %v19 = llvm.load %v4 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.tm-param"(%v2, %v19) : (i64, i64) -> i64
  %v21 = func.call @"slarp.unify"(%v18, %v20) : (i64, i64) -> i1
  llvm.store %v21, %v10 : i1, !llvm.ptr
  %v22 = llvm.load %v4 : !llvm.ptr -> i64
  %v23 = arith.constant 1 : i64
  %v24 = arith.addi %v22, %v23 : i64
  llvm.store %v24, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v25 = llvm.load %v10 : !llvm.ptr -> i1
  llvm.store %v25, %v26 : i1, !llvm.ptr
  scf.if %v25 {
  %v27 = func.call @"slarp.tm-arg"(%v1) : (i64) -> i64
  %v28 = func.call @"slarp.tm-arg"(%v2) : (i64) -> i64
  %v29 = func.call @"slarp.unify"(%v27, %v28) : (i64, i64) -> i1
  llvm.store %v29, %v26 : i1, !llvm.ptr
  }
  %v30 = llvm.load %v26 : !llvm.ptr -> i1
  func.return %v30 : i1
}
func.func private @"slarp.unify"(%v1: i64, %v2: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v51 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v58 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v67 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v74 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.tm-find"(%v1) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.tm-find"(%v2) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  %v8 = llvm.load %v6 : !llvm.ptr -> i64
  %v9 = arith.cmpi eq, %v7, %v8 : i64
  scf.if %v9 {
  %v10 = arith.constant 1 : i1
  llvm.store %v10, %v11 : i1, !llvm.ptr
  } else {
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.is-var"(%v12) : (i64) -> i1
  scf.if %v13 {
  %v14 = llvm.load %v4 : !llvm.ptr -> i64
  %v15 = llvm.load %v6 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.occurs"(%v14, %v15) : (i64, i64) -> i1
  scf.if %v16 {
  %v17 = arith.constant 0 : i1
  llvm.store %v17, %v18 : i1, !llvm.ptr
  } else {
  %v19 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v20 = llvm.load %v4 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v22, %v21 : i64, !llvm.ptr
  %v23 = arith.constant 1 : i1
  llvm.store %v23, %v18 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v18 : !llvm.ptr -> i1
  llvm.store %v24, %v25 : i1, !llvm.ptr
  } else {
  %v26 = llvm.load %v6 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.is-var"(%v26) : (i64) -> i1
  scf.if %v27 {
  %v28 = llvm.load %v6 : !llvm.ptr -> i64
  %v29 = llvm.load %v4 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.occurs"(%v28, %v29) : (i64, i64) -> i1
  scf.if %v30 {
  %v31 = arith.constant 0 : i1
  llvm.store %v31, %v32 : i1, !llvm.ptr
  } else {
  %v33 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v34 = llvm.load %v6 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v36, %v35 : i64, !llvm.ptr
  %v37 = arith.constant 1 : i1
  llvm.store %v37, %v32 : i1, !llvm.ptr
  }
  %v38 = llvm.load %v32 : !llvm.ptr -> i1
  llvm.store %v38, %v39 : i1, !llvm.ptr
  } else {
  %v40 = llvm.load %v4 : !llvm.ptr -> i64
  %v41 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v42 = llvm.load %v41 : !llvm.ptr -> i64
  %v43 = arith.cmpi slt, %v40, %v42 : i64
  llvm.store %v43, %v44 : i1, !llvm.ptr
  scf.if %v43 {
  %v45 = llvm.load %v6 : !llvm.ptr -> i64
  %v46 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = arith.cmpi slt, %v45, %v47 : i64
  llvm.store %v48, %v44 : i1, !llvm.ptr
  }
  %v49 = llvm.load %v44 : !llvm.ptr -> i1
  scf.if %v49 {
  %v50 = arith.constant 0 : i1
  llvm.store %v50, %v51 : i1, !llvm.ptr
  } else {
  %v52 = llvm.load %v4 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.tm-kind-of"(%v52) : (i64) -> i64
  %v54 = llvm.load %v6 : !llvm.ptr -> i64
  %v55 = func.call @"slarp.tm-kind-of"(%v54) : (i64) -> i64
  %v56 = arith.cmpi ne, %v53, %v55 : i64
  scf.if %v56 {
  %v57 = arith.constant 0 : i1
  llvm.store %v57, %v58 : i1, !llvm.ptr
  } else {
  %v59 = llvm.load %v4 : !llvm.ptr -> i64
  %v60 = func.call @"slarp.tm-kind-of"(%v59) : (i64) -> i64
  %v61 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v62 = llvm.load %v61 : !llvm.ptr -> i64
  %v63 = arith.cmpi eq, %v60, %v62 : i64
  scf.if %v63 {
  %v64 = llvm.load %v4 : !llvm.ptr -> i64
  %v65 = llvm.load %v6 : !llvm.ptr -> i64
  %v66 = func.call @"slarp.unify-fn"(%v64, %v65) : (i64, i64) -> i1
  llvm.store %v66, %v67 : i1, !llvm.ptr
  } else {
  %v68 = llvm.load %v4 : !llvm.ptr -> i64
  %v69 = func.call @"slarp.tm-kind-of"(%v68) : (i64) -> i64
  %v70 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v71 = llvm.load %v70 : !llvm.ptr -> i64
  %v72 = arith.cmpi eq, %v69, %v71 : i64
  scf.if %v72 {
  %v73 = arith.constant 0 : i1
  llvm.store %v73, %v74 : i1, !llvm.ptr
  } else {
  %v75 = llvm.load %v4 : !llvm.ptr -> i64
  %v76 = func.call @"slarp.tm-arg"(%v75) : (i64) -> i64
  %v77 = llvm.load %v6 : !llvm.ptr -> i64
  %v78 = func.call @"slarp.tm-arg"(%v77) : (i64) -> i64
  %v79 = func.call @"slarp.unify"(%v76, %v78) : (i64, i64) -> i1
  llvm.store %v79, %v74 : i1, !llvm.ptr
  }
  %v80 = llvm.load %v74 : !llvm.ptr -> i1
  llvm.store %v80, %v67 : i1, !llvm.ptr
  }
  %v81 = llvm.load %v67 : !llvm.ptr -> i1
  llvm.store %v81, %v58 : i1, !llvm.ptr
  }
  %v82 = llvm.load %v58 : !llvm.ptr -> i1
  llvm.store %v82, %v51 : i1, !llvm.ptr
  }
  %v83 = llvm.load %v51 : !llvm.ptr -> i1
  llvm.store %v83, %v39 : i1, !llvm.ptr
  }
  %v84 = llvm.load %v39 : !llvm.ptr -> i1
  llvm.store %v84, %v25 : i1, !llvm.ptr
  }
  %v85 = llvm.load %v25 : !llvm.ptr -> i1
  llvm.store %v85, %v11 : i1, !llvm.ptr
  }
  %v86 = llvm.load %v11 : !llvm.ptr -> i1
  func.return %v86 : i1
}
func.func private @"slarp.tm-open"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.tm-find"(%v1) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.is-var"(%v5) : (i64) -> i1
  scf.if %v6 {
  %v7 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v9[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v8 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.new-term"(%v2, %v12) : (i64, i64) -> i64
  llvm.store %v13, %v11 : i64, !llvm.ptr
  %v14 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  } else {
  %v16 = llvm.load %v4 : !llvm.ptr -> i64
  %v17 = func.call @"slarp.tm-kind-of"(%v16) : (i64) -> i64
  %v18 = arith.cmpi eq, %v17, %v2 : i64
  scf.if %v18 {
  %v19 = llvm.load %v4 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.tm-arg"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = arith.constant -1 : i64
  llvm.store %v22, %v21 : i64, !llvm.ptr
  }
  %v23 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v23, %v15 : i64, !llvm.ptr
  }
  %v24 = llvm.load %v15 : !llvm.ptr -> i64
  func.return %v24 : i64
}
func.func private @"slarp.emit-term"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v70 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v76 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.tm-find"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.tm-kind-of"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 0 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v3 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi slt, %v9, %v11 : i64
  scf.if %v12 {
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.emit-type-name"(%v13) : (i64) -> ()
  } else {
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi eq, %v14, %v16 : i64
  scf.if %v17 {
  %v18 = arith.constant 95 : i8
  func.call @"slarp.put"(%v18) : (i8) -> ()
  } else {
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.cmpi eq, %v19, %v21 : i64
  scf.if %v22 {
  %v23 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v24 = llvm.load %v3 : !llvm.ptr -> i64
  %v25 = llvm.getelementptr %v23[%v24] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 0 : i64
  %v28 = arith.cmpi sge, %v26, %v27 : i64
  scf.if %v28 {
  %v29 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v30 = llvm.load %v3 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  func.call @"slarp.emit-sym"(%v32) : (i64) -> ()
  } else {
  %v33 = arith.constant 97 : i64
  %v34 = llvm.mlir.addressof @"slarp.tm-b" : !llvm.ptr
  %v35 = llvm.load %v3 : !llvm.ptr -> i64
  %v36 = llvm.getelementptr %v34[%v35] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = arith.constant 26 : i64
  %v39 = arith.remsi %v37, %v38 : i64
  %v40 = arith.addi %v33, %v39 : i64
  %v41 = arith.trunci %v40 : i64 to i8
  func.call @"slarp.put"(%v41) : (i8) -> ()
  }
  } else {
  %v42 = llvm.load %v6 : !llvm.ptr -> i64
  %v43 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = arith.cmpi eq, %v42, %v44 : i64
  scf.if %v45 {
  %v46 = llvm.mlir.addressof @".str331" : !llvm.ptr
  func.call @"slarp.emit"(%v46) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v47 = llvm.load %v8 : !llvm.ptr -> i64
  %v48 = llvm.load %v3 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.tm-params"(%v48) : (i64) -> i64
  %v50 = arith.cmpi slt, %v47, %v49 : i64
  scf.condition(%v50)
  } do {
  %v51 = llvm.load %v8 : !llvm.ptr -> i64
  %v52 = arith.constant 0 : i64
  %v53 = arith.cmpi sgt, %v51, %v52 : i64
  scf.if %v53 {
  %v54 = arith.constant 32 : i8
  func.call @"slarp.put"(%v54) : (i8) -> ()
  }
  %v55 = llvm.load %v3 : !llvm.ptr -> i64
  %v56 = llvm.load %v8 : !llvm.ptr -> i64
  %v57 = func.call @"slarp.tm-param"(%v55, %v56) : (i64, i64) -> i64
  func.call @"slarp.emit-term"(%v57) : (i64) -> ()
  %v58 = llvm.load %v8 : !llvm.ptr -> i64
  %v59 = arith.constant 1 : i64
  %v60 = arith.addi %v58, %v59 : i64
  llvm.store %v60, %v8 : i64, !llvm.ptr
  scf.yield
  }
  %v61 = llvm.mlir.addressof @".str332" : !llvm.ptr
  func.call @"slarp.emit"(%v61) : (!llvm.ptr) -> ()
  %v62 = llvm.load %v3 : !llvm.ptr -> i64
  %v63 = func.call @"slarp.tm-arg"(%v62) : (i64) -> i64
  func.call @"slarp.emit-term"(%v63) : (i64) -> ()
  %v64 = llvm.mlir.addressof @".str333" : !llvm.ptr
  func.call @"slarp.emit"(%v64) : (!llvm.ptr) -> ()
  } else {
  %v65 = llvm.load %v6 : !llvm.ptr -> i64
  %v66 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v67 = llvm.load %v66 : !llvm.ptr -> i64
  %v68 = arith.cmpi eq, %v65, %v67 : i64
  scf.if %v68 {
  %v69 = llvm.mlir.addressof @".str334" : !llvm.ptr
  llvm.store %v69, %v70 : !llvm.ptr, !llvm.ptr
  } else {
  %v71 = llvm.load %v6 : !llvm.ptr -> i64
  %v72 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v73 = llvm.load %v72 : !llvm.ptr -> i64
  %v74 = arith.cmpi eq, %v71, %v73 : i64
  scf.if %v74 {
  %v75 = llvm.mlir.addressof @".str335" : !llvm.ptr
  llvm.store %v75, %v76 : !llvm.ptr, !llvm.ptr
  } else {
  %v77 = llvm.mlir.addressof @".str336" : !llvm.ptr
  llvm.store %v77, %v76 : !llvm.ptr, !llvm.ptr
  }
  %v78 = llvm.load %v76 : !llvm.ptr -> !llvm.ptr
  llvm.store %v78, %v70 : !llvm.ptr, !llvm.ptr
  }
  %v79 = llvm.load %v70 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.emit"(%v79) : (!llvm.ptr) -> ()
  %v80 = llvm.load %v3 : !llvm.ptr -> i64
  %v81 = func.call @"slarp.tm-arg"(%v80) : (i64) -> i64
  func.call @"slarp.emit-term"(%v81) : (i64) -> ()
  %v82 = llvm.mlir.addressof @".str337" : !llvm.ptr
  func.call @"slarp.emit"(%v82) : (!llvm.ptr) -> ()
  }
  }
  }
  }
  func.return
}
func.func private @"slarp.term-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v52 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v59 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v64 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.tm-find"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.tm-kind-of"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v3 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi slt, %v7, %v9 : i64
  scf.if %v10 {
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  } else {
  %v13 = llvm.load %v6 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  llvm.store %v16, %v17 : i1, !llvm.ptr
  %v18 = arith.constant 1 : i1
  %v19 = arith.xori %v16, %v18 : i1
  scf.if %v19 {
  %v20 = llvm.load %v6 : !llvm.ptr -> i64
  %v21 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = arith.cmpi eq, %v20, %v22 : i64
  llvm.store %v23, %v17 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v17 : !llvm.ptr -> i1
  scf.if %v24 {
  %v25 = arith.constant -1 : i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  } else {
  %v27 = func.call @"slarp.too-much-work"() : () -> i1
  scf.if %v27 {
  %v28 = arith.constant -1 : i64
  llvm.store %v28, %v29 : i64, !llvm.ptr
  } else {
  %v30 = llvm.load %v6 : !llvm.ptr -> i64
  %v31 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = arith.cmpi eq, %v30, %v32 : i64
  scf.if %v33 {
  %v34 = llvm.load %v3 : !llvm.ptr -> i64
  %v35 = llvm.load %v3 : !llvm.ptr -> i64
  %v36 = func.call @"slarp.fn-term-type"(%v35) : (i64) -> i64
  %v37 = func.call @"slarp.know-type"(%v34, %v36) : (i64, i64) -> i64
  llvm.store %v37, %v38 : i64, !llvm.ptr
  } else {
  %v39 = llvm.load %v3 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.tm-arg"(%v39) : (i64) -> i64
  %v41 = func.call @"slarp.term-type"(%v40) : (i64) -> i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = arith.constant 0 : i64
  %v45 = arith.cmpi slt, %v43, %v44 : i64
  scf.if %v45 {
  %v46 = llvm.load %v42 : !llvm.ptr -> i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  } else {
  %v48 = llvm.load %v42 : !llvm.ptr -> i64
  %v49 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = arith.cmpi eq, %v48, %v50 : i64
  llvm.store %v51, %v52 : i1, !llvm.ptr
  %v53 = arith.constant 1 : i1
  %v54 = arith.xori %v51, %v53 : i1
  scf.if %v54 {
  %v55 = llvm.load %v42 : !llvm.ptr -> i64
  %v56 = func.call @"slarp.is-ref"(%v55) : (i64) -> i1
  llvm.store %v56, %v52 : i1, !llvm.ptr
  }
  %v57 = llvm.load %v52 : !llvm.ptr -> i1
  scf.if %v57 {
  %v58 = arith.constant -2 : i64
  llvm.store %v58, %v59 : i64, !llvm.ptr
  } else {
  %v60 = llvm.load %v6 : !llvm.ptr -> i64
  %v61 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v62 = llvm.load %v61 : !llvm.ptr -> i64
  %v63 = arith.cmpi eq, %v60, %v62 : i64
  llvm.store %v63, %v64 : i1, !llvm.ptr
  scf.if %v63 {
  %v65 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v66 = llvm.load %v65 : !llvm.ptr -> i64
  %v67 = arith.constant 0 : i64
  %v68 = arith.cmpi eq, %v66, %v67 : i64
  llvm.store %v68, %v64 : i1, !llvm.ptr
  }
  %v69 = llvm.load %v64 : !llvm.ptr -> i1
  scf.if %v69 {
  %v70 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  %v71 = llvm.load %v70 : !llvm.ptr -> i64
  %v72 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  llvm.store %v71, %v72 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v3 : !llvm.ptr -> i64
  %v74 = llvm.load %v6 : !llvm.ptr -> i64
  %v75 = llvm.load %v42 : !llvm.ptr -> i64
  %v76 = func.call @"slarp.make-type"(%v74, %v75) : (i64, i64) -> i64
  %v77 = func.call @"slarp.know-type"(%v73, %v76) : (i64, i64) -> i64
  llvm.store %v77, %v59 : i64, !llvm.ptr
  }
  %v78 = llvm.load %v59 : !llvm.ptr -> i64
  llvm.store %v78, %v47 : i64, !llvm.ptr
  }
  %v79 = llvm.load %v47 : !llvm.ptr -> i64
  llvm.store %v79, %v38 : i64, !llvm.ptr
  }
  %v80 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v80, %v29 : i64, !llvm.ptr
  }
  %v81 = llvm.load %v29 : !llvm.ptr -> i64
  llvm.store %v81, %v26 : i64, !llvm.ptr
  }
  %v82 = llvm.load %v26 : !llvm.ptr -> i64
  llvm.store %v82, %v12 : i64, !llvm.ptr
  }
  %v83 = llvm.load %v12 : !llvm.ptr -> i64
  func.return %v83 : i64
}
func.func private @"slarp.know-type"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi sge, %v2, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @"slarp.tm-kind" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v6 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.tm-a" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v10 : i64, !llvm.ptr
  }
  func.return %v2 : i64
}
func.func private @"slarp.fn-term-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = func.call @"slarp.tm-params"(%v1) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = func.call @"slarp.tm-arg"(%v1) : (i64) -> i64
  %v7 = func.call @"slarp.term-type"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.constant 0 : i64
  %v11 = arith.cmpi slt, %v9, %v10 : i64
  scf.if %v11 {
  %v12 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = arith.constant 0 : i64
  llvm.store %v14, %v13 : i64, !llvm.ptr
  }
  %v15 = llvm.load %v13 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = arith.constant 0 : i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  scf.while : () -> () {
  %v19 = llvm.load %v3 : !llvm.ptr -> i64
  %v20 = llvm.load %v5 : !llvm.ptr -> i64
  %v21 = arith.cmpi slt, %v19, %v20 : i64
  scf.condition(%v21)
  } do {
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.tm-param"(%v1, %v22) : (i64, i64) -> i64
  %v24 = func.call @"slarp.term-type"(%v23) : (i64) -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = arith.cmpi eq, %v26, %v28 : i64
  scf.if %v29 {
  %v30 = arith.constant -2 : i64
  llvm.store %v30, %v16 : i64, !llvm.ptr
  }
  %v31 = llvm.load %v25 : !llvm.ptr -> i64
  %v32 = llvm.load %v16 : !llvm.ptr -> i64
  %v33 = arith.cmpi slt, %v31, %v32 : i64
  scf.if %v33 {
  %v34 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v34, %v16 : i64, !llvm.ptr
  }
  %v35 = llvm.load %v3 : !llvm.ptr -> i64
  %v36 = arith.constant 1 : i64
  %v37 = arith.addi %v35, %v36 : i64
  llvm.store %v37, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v38 = llvm.load %v16 : !llvm.ptr -> i64
  %v39 = arith.constant 0 : i64
  %v40 = arith.cmpi slt, %v38, %v39 : i64
  scf.if %v40 {
  %v41 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  } else {
  %v43 = llvm.mlir.addressof @"slarp.param-count" : !llvm.ptr
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  llvm.store %v44, %v18 : i64, !llvm.ptr
  %v45 = arith.constant 0 : i64
  llvm.store %v45, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v46 = llvm.load %v3 : !llvm.ptr -> i64
  %v47 = llvm.load %v5 : !llvm.ptr -> i64
  %v48 = arith.cmpi slt, %v46, %v47 : i64
  scf.condition(%v48)
  } do {
  %v49 = llvm.load %v3 : !llvm.ptr -> i64
  %v50 = func.call @"slarp.tm-param"(%v1, %v49) : (i64, i64) -> i64
  %v51 = func.call @"slarp.term-type"(%v50) : (i64) -> i64
  func.call @"slarp.push-param"(%v51) : (i64) -> ()
  %v52 = llvm.load %v3 : !llvm.ptr -> i64
  %v53 = arith.constant 1 : i64
  %v54 = arith.addi %v52, %v53 : i64
  llvm.store %v54, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v55 = llvm.load %v18 : !llvm.ptr -> i64
  %v56 = llvm.load %v8 : !llvm.ptr -> i64
  %v57 = func.call @"slarp.make-fn-type"(%v55, %v56) : (i64, i64) -> i64
  llvm.store %v57, %v42 : i64, !llvm.ptr
  }
  %v58 = llvm.load %v42 : !llvm.ptr -> i64
  func.return %v58 : i64
}
func.func private @"slarp.generalize"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v69 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.tm-find"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.tm-kind-of"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 0 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = arith.constant 0 : i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  %v12 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi slt, %v11, %v13 : i64
  scf.if %v14 {
  %v15 = arith.constant 0 : i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.load %v6 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.cmpi eq, %v17, %v19 : i64
  scf.if %v20 {
  %v21 = arith.constant 1 : i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  } else {
  %v23 = func.call @"slarp.too-much-work"() : () -> i1
  scf.if %v23 {
  %v24 = arith.constant 0 : i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  } else {
  %v26 = llvm.load %v6 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = arith.cmpi eq, %v26, %v28 : i64
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @"slarp.tm-kind" : !llvm.ptr
  %v31 = llvm.load %v3 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v33 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  llvm.store %v34, %v32 : i64, !llvm.ptr
  %v35 = llvm.mlir.addressof @"slarp.tm-b" : !llvm.ptr
  %v36 = llvm.load %v3 : !llvm.ptr -> i64
  %v37 = llvm.getelementptr %v35[%v36] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v38 = llvm.mlir.addressof @"slarp.gen-count" : !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v39, %v37 : i64, !llvm.ptr
  %v40 = llvm.mlir.addressof @"slarp.gen-count" : !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  %v42 = arith.constant 1 : i64
  %v43 = arith.addi %v41, %v42 : i64
  %v44 = llvm.mlir.addressof @"slarp.gen-count" : !llvm.ptr
  llvm.store %v43, %v44 : i64, !llvm.ptr
  %v45 = arith.constant 1 : i64
  llvm.store %v45, %v46 : i64, !llvm.ptr
  } else {
  %v47 = llvm.load %v6 : !llvm.ptr -> i64
  %v48 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v49 = llvm.load %v48 : !llvm.ptr -> i64
  %v50 = arith.cmpi eq, %v47, %v49 : i64
  scf.if %v50 {
  scf.while : () -> () {
  %v51 = llvm.load %v8 : !llvm.ptr -> i64
  %v52 = llvm.load %v3 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.tm-params"(%v52) : (i64) -> i64
  %v54 = arith.cmpi slt, %v51, %v53 : i64
  scf.condition(%v54)
  } do {
  %v55 = llvm.load %v10 : !llvm.ptr -> i64
  %v56 = llvm.load %v3 : !llvm.ptr -> i64
  %v57 = llvm.load %v8 : !llvm.ptr -> i64
  %v58 = func.call @"slarp.tm-param"(%v56, %v57) : (i64, i64) -> i64
  %v59 = func.call @"slarp.generalize"(%v58) : (i64) -> i64
  %v60 = arith.addi %v55, %v59 : i64
  llvm.store %v60, %v10 : i64, !llvm.ptr
  %v61 = llvm.load %v8 : !llvm.ptr -> i64
  %v62 = arith.constant 1 : i64
  %v63 = arith.addi %v61, %v62 : i64
  llvm.store %v63, %v8 : i64, !llvm.ptr
  scf.yield
  }
  %v64 = llvm.load %v10 : !llvm.ptr -> i64
  %v65 = llvm.load %v3 : !llvm.ptr -> i64
  %v66 = func.call @"slarp.tm-arg"(%v65) : (i64) -> i64
  %v67 = func.call @"slarp.generalize"(%v66) : (i64) -> i64
  %v68 = arith.addi %v64, %v67 : i64
  llvm.store %v68, %v69 : i64, !llvm.ptr
  } else {
  %v70 = llvm.load %v3 : !llvm.ptr -> i64
  %v71 = func.call @"slarp.tm-arg"(%v70) : (i64) -> i64
  %v72 = func.call @"slarp.generalize"(%v71) : (i64) -> i64
  llvm.store %v72, %v69 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v69 : !llvm.ptr -> i64
  llvm.store %v73, %v46 : i64, !llvm.ptr
  }
  %v74 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v74, %v25 : i64, !llvm.ptr
  }
  %v75 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v75, %v22 : i64, !llvm.ptr
  }
  %v76 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v76, %v16 : i64, !llvm.ptr
  }
  %v77 = llvm.load %v16 : !llvm.ptr -> i64
  func.return %v77 : i64
}
func.func private @"slarp.mapped"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.mp-start" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.mp-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.mlir.addressof @"slarp.mp-gen" : !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v10[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi ne, %v13, %v1 : i64
  llvm.store %v14, %v9 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v15)
  } do {
  %v16 = llvm.load %v4 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  llvm.store %v18, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v19 = llvm.load %v4 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @"slarp.mp-count" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.cmpi eq, %v19, %v21 : i64
  scf.if %v22 {
  %v23 = llvm.load %v4 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.max-scoped" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v23, %v25) : (i64, i64) -> ()
  %v26 = llvm.load %v4 : !llvm.ptr -> i64
  %v27 = arith.constant 1 : i64
  %v28 = arith.addi %v26, %v27 : i64
  %v29 = llvm.mlir.addressof @"slarp.mp-count" : !llvm.ptr
  llvm.store %v28, %v29 : i64, !llvm.ptr
  %v30 = llvm.mlir.addressof @"slarp.mp-gen" : !llvm.ptr
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v32 : i64, !llvm.ptr
  %v33 = llvm.mlir.addressof @"slarp.mp-term" : !llvm.ptr
  %v34 = llvm.load %v4 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v36, %v35 : i64, !llvm.ptr
  }
  %v37 = llvm.mlir.addressof @"slarp.mp-term" : !llvm.ptr
  %v38 = llvm.load %v4 : !llvm.ptr -> i64
  %v39 = llvm.getelementptr %v37[%v38] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  func.return %v40 : i64
}
func.func private @"slarp.copy-term"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.tm-find"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.tm-kind-of"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 0 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v3 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v12, %v14 : i64
  scf.if %v15 {
  %v16 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = llvm.load %v6 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi eq, %v18, %v20 : i64
  scf.if %v21 {
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.mapped"(%v22) : (i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  } else {
  %v25 = llvm.load %v6 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @"slarp.tk-var" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.cmpi eq, %v25, %v27 : i64
  scf.if %v28 {
  %v29 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  } else {
  %v31 = func.call @"slarp.too-much-work"() : () -> i1
  scf.if %v31 {
  %v32 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  } else {
  %v34 = llvm.load %v6 : !llvm.ptr -> i64
  %v35 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = arith.cmpi eq, %v34, %v36 : i64
  scf.if %v37 {
  scf.while : () -> () {
  %v38 = llvm.load %v8 : !llvm.ptr -> i64
  %v39 = llvm.load %v3 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.tm-params"(%v39) : (i64) -> i64
  %v41 = arith.cmpi slt, %v38, %v40 : i64
  scf.condition(%v41)
  } do {
  %v42 = llvm.load %v3 : !llvm.ptr -> i64
  %v43 = llvm.load %v8 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.tm-param"(%v42, %v43) : (i64, i64) -> i64
  %v45 = func.call @"slarp.copy-term"(%v44) : (i64) -> i64
  func.call @"slarp.ts-push"(%v45) : (i64) -> ()
  %v46 = llvm.load %v8 : !llvm.ptr -> i64
  %v47 = arith.constant 1 : i64
  %v48 = arith.addi %v46, %v47 : i64
  llvm.store %v48, %v8 : i64, !llvm.ptr
  scf.yield
  }
  %v49 = llvm.load %v11 : !llvm.ptr -> i64
  %v50 = llvm.load %v3 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.tm-arg"(%v50) : (i64) -> i64
  %v52 = func.call @"slarp.copy-term"(%v51) : (i64) -> i64
  %v53 = func.call @"slarp.tm-make-fn"(%v49, %v52) : (i64, i64) -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  } else {
  %v55 = llvm.load %v6 : !llvm.ptr -> i64
  %v56 = llvm.load %v3 : !llvm.ptr -> i64
  %v57 = func.call @"slarp.tm-arg"(%v56) : (i64) -> i64
  %v58 = func.call @"slarp.copy-term"(%v57) : (i64) -> i64
  %v59 = func.call @"slarp.tm-make"(%v55, %v58) : (i64, i64) -> i64
  llvm.store %v59, %v54 : i64, !llvm.ptr
  }
  %v60 = llvm.load %v54 : !llvm.ptr -> i64
  llvm.store %v60, %v33 : i64, !llvm.ptr
  }
  %v61 = llvm.load %v33 : !llvm.ptr -> i64
  llvm.store %v61, %v30 : i64, !llvm.ptr
  }
  %v62 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v62, %v24 : i64, !llvm.ptr
  }
  %v63 = llvm.load %v24 : !llvm.ptr -> i64
  llvm.store %v63, %v17 : i64, !llvm.ptr
  }
  %v64 = llvm.load %v17 : !llvm.ptr -> i64
  func.return %v64 : i64
}
func.func private @"slarp.ierr"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i1
  llvm.store %v3, %v4 : i1, !llvm.ptr
  scf.if %v3 {
  %v5 = llvm.mlir.addressof @"slarp.deferred-len" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi sgt, %v6, %v7 : i64
  llvm.store %v8, %v4 : i1, !llvm.ptr
  }
  %v9 = llvm.load %v4 : !llvm.ptr -> i1
  scf.if %v9 {
  %v10 = arith.constant 0 : i1
  llvm.store %v10, %v11 : i1, !llvm.ptr
  } else {
  func.call @"slarp.error-begin"(%v1) : (i64) -> ()
  %v12 = arith.constant 1 : i1
  llvm.store %v12, %v11 : i1, !llvm.ptr
  }
  %v13 = llvm.load %v11 : !llvm.ptr -> i1
  func.return %v13 : i1
}
func.func private @"slarp.ierr-end"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i1
  scf.if %v2 {
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.max-deferred" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v6, %v8) : (i64, i64) -> ()
  scf.while : () -> () {
  %v9 = llvm.load %v4 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi slt, %v9, %v11 : i64
  scf.condition(%v12)
  } do {
  %v13 = llvm.mlir.addressof @"slarp.deferred" : !llvm.ptr
  %v14 = llvm.load %v4 : !llvm.ptr -> i64
  %v15 = llvm.getelementptr %v13[%v14] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v16 = llvm.mlir.addressof @"slarp.body" : !llvm.ptr
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v16[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v19 = llvm.load %v18 : !llvm.ptr -> i8
  llvm.store %v19, %v15 : i8, !llvm.ptr
  %v20 = llvm.load %v4 : !llvm.ptr -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.addi %v20, %v21 : i64
  llvm.store %v22, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v23 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = llvm.mlir.addressof @"slarp.deferred-len" : !llvm.ptr
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = arith.constant 0 : i1
  %v27 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v26, %v27 : i1, !llvm.ptr
  } else {
  func.call @"slarp.error-end"() : () -> ()
  }
  func.return
}
func.func private @"slarp.report-deferred"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.deferred-len" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi sgt, %v2, %v3 : i64
  scf.if %v4 {
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 1 : i1
  %v8 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v7, %v8 : i1, !llvm.ptr
  %v9 = arith.constant 0 : i64
  %v10 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  llvm.store %v9, %v10 : i64, !llvm.ptr
  scf.while : () -> () {
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  %v12 = llvm.mlir.addressof @"slarp.deferred-len" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi slt, %v11, %v13 : i64
  scf.condition(%v14)
  } do {
  %v15 = llvm.mlir.addressof @"slarp.deferred" : !llvm.ptr
  %v16 = llvm.load %v6 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v15[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v18 = llvm.load %v17 : !llvm.ptr -> i8
  func.call @"slarp.put"(%v18) : (i8) -> ()
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  %v20 = arith.constant 1 : i64
  %v21 = arith.addi %v19, %v20 : i64
  llvm.store %v21, %v6 : i64, !llvm.ptr
  scf.yield
  }
  func.call @"slarp.error-end"() : () -> ()
  }
  func.return
}
func.func private @"slarp.ifail"(%v1: i64, %v2: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.ierr"(%v1) : (i64) -> i1
  scf.if %v3 {
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"slarp.ierr-end"() : () -> ()
  }
  func.return
}
func.func private @"slarp.ifail-sym"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = func.call @"slarp.ierr"(%v1) : (i64) -> i1
  scf.if %v4 {
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  %v5 = llvm.mlir.addressof @".str338" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-sym"(%v3) : (i64) -> ()
  func.call @"slarp.ierr-end"() : () -> ()
  }
  func.return
}
func.func private @"slarp.ifail-term"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = func.call @"slarp.ierr"(%v1) : (i64) -> i1
  scf.if %v4 {
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-term"(%v3) : (i64) -> ()
  func.call @"slarp.ierr-end"() : () -> ()
  }
  func.return
}
func.func private @"slarp.expect-term"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = func.call @"slarp.unify"(%v1, %v2) : (i64, i64) -> i1
  %v5 = arith.constant 1 : i1
  %v6 = arith.xori %v4, %v5 : i1
  scf.if %v6 {
  %v7 = func.call @"slarp.ierr"(%v3) : (i64) -> i1
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @".str339" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-term"(%v2) : (i64) -> ()
  %v9 = llvm.mlir.addressof @".str340" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-term"(%v1) : (i64) -> ()
  func.call @"slarp.ierr-end"() : () -> ()
  }
  }
  func.return
}
func.func private @"slarp.iarity"(%v1: i64, %v2: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v4 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v5 = func.call @"slarp.chain-len"(%v4) : (i64) -> i64
  %v6 = arith.cmpi eq, %v5, %v2 : i64
  scf.if %v6 {
  %v7 = arith.constant 1 : i1
  llvm.store %v7, %v8 : i1, !llvm.ptr
  } else {
  %v9 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v10 = func.call @"slarp.ierr"(%v9) : (i64) -> i1
  scf.if %v10 {
  %v11 = llvm.mlir.addressof @".str341" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  %v12 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v13 = func.call @"slarp.kind"(%v12) : (i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  scf.if %v16 {
  %v17 = llvm.mlir.addressof @".str342" : !llvm.ptr
  func.call @"slarp.emit"(%v17) : (!llvm.ptr) -> ()
  %v18 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v19 = func.call @"slarp.value"(%v18) : (i64) -> i64
  func.call @"slarp.emit-sym"(%v19) : (i64) -> ()
  }
  func.call @"slarp.ierr-end"() : () -> ()
  }
  %v20 = arith.constant 0 : i1
  llvm.store %v20, %v8 : i1, !llvm.ptr
  }
  %v21 = llvm.load %v8 : !llvm.ptr -> i1
  func.return %v21 : i1
}
func.func private @"slarp.node-type-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.node-type" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi eq, %v6, %v7 : i64
  scf.if %v8 {
  func.call @"slarp.report-deferred"() : () -> ()
  %v9 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v10 = llvm.mlir.addressof @".str343" : !llvm.ptr
  func.call @"slarp.die"(%v9, %v10) : (i64, !llvm.ptr) -> ()
  }
  %v11 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v11 : i64
}
func.func private @"slarp.is-tyvar"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  scf.if %v5 {
  %v7 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v8 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi eq, %v10, %v11 : i64
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v16 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v17 = llvm.getelementptr %v15[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v14[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v20 = llvm.load %v19 : !llvm.ptr -> i8
  %v21 = arith.constant 97 : i8
  %v22 = arith.cmpi uge, %v20, %v21 : i8
  llvm.store %v22, %v23 : i1, !llvm.ptr
  scf.if %v22 {
  %v24 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v25 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v26 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v24[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v30 = llvm.load %v29 : !llvm.ptr -> i8
  %v31 = arith.constant 122 : i8
  %v32 = arith.cmpi ule, %v30, %v31 : i8
  llvm.store %v32, %v23 : i1, !llvm.ptr
  }
  %v33 = llvm.load %v23 : !llvm.ptr -> i1
  llvm.store %v33, %v13 : i1, !llvm.ptr
  }
  %v34 = llvm.load %v13 : !llvm.ptr -> i1
  llvm.store %v34, %v6 : i1, !llvm.ptr
  }
  %v35 = llvm.load %v6 : !llvm.ptr -> i1
  func.return %v35 : i1
}
func.func private @"slarp.has-tyvars"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  %v7 = arith.constant 1 : i1
  %v8 = arith.xori %v5, %v7 : i1
  scf.if %v8 {
  %v9 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v10 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi eq, %v9, %v11 : i64
  llvm.store %v12, %v6 : i1, !llvm.ptr
  }
  %v13 = llvm.load %v6 : !llvm.ptr -> i1
  scf.if %v13 {
  %v14 = func.call @"slarp.value"(%v1) : (i64) -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = arith.constant 0 : i1
  llvm.store %v16, %v17 : i1, !llvm.ptr
  scf.while : () -> () {
  %v18 = llvm.load %v15 : !llvm.ptr -> i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi ne, %v18, %v19 : i64
  llvm.store %v20, %v21 : i1, !llvm.ptr
  scf.if %v20 {
  %v22 = llvm.load %v17 : !llvm.ptr -> i1
  %v23 = arith.constant 1 : i1
  %v24 = arith.xori %v22, %v23 : i1
  llvm.store %v24, %v21 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v21 : !llvm.ptr -> i1
  scf.condition(%v25)
  } do {
  %v26 = llvm.load %v15 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.has-tyvars"(%v26) : (i64) -> i1
  llvm.store %v27, %v17 : i1, !llvm.ptr
  %v28 = llvm.load %v15 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.next"(%v28) : (i64) -> i64
  llvm.store %v29, %v15 : i64, !llvm.ptr
  scf.yield
  }
  %v30 = llvm.load %v17 : !llvm.ptr -> i1
  llvm.store %v30, %v31 : i1, !llvm.ptr
  } else {
  %v32 = func.call @"slarp.is-tyvar"(%v1) : (i64) -> i1
  llvm.store %v32, %v31 : i1, !llvm.ptr
  }
  %v33 = llvm.load %v31 : !llvm.ptr -> i1
  func.return %v33 : i1
}
func.func private @"slarp.find-scoped"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.mlir.addressof @"slarp.sv-sym" : !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v10[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi ne, %v13, %v1 : i64
  llvm.store %v14, %v9 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v15)
  } do {
  %v16 = llvm.load %v4 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  llvm.store %v18, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v19 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v19 : i64
}
func.func private @"slarp.push-scoped"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.max-scoped" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v4, %v6) : (i64, i64) -> ()
  %v7 = llvm.mlir.addressof @"slarp.sv-sym" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.sv-term" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.sv-type" : !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v15[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v19 = arith.constant -1 : i64
  llvm.store %v19, %v18 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.constant 1 : i64
  %v23 = arith.addi %v21, %v22 : i64
  %v24 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  llvm.store %v23, %v24 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.scoped-var"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.find-scoped"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.sig-mode" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i1
  scf.if %v9 {
  %v10 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.new-term"(%v11, %v1) : (i64, i64) -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.tm-b" : !llvm.ptr
  %v15 = llvm.load %v13 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.subi %v17, %v19 : i64
  llvm.store %v20, %v16 : i64, !llvm.ptr
  %v21 = llvm.load %v13 : !llvm.ptr -> i64
  func.call @"slarp.push-scoped"(%v1, %v21) : (i64, i64) -> ()
  } else {
  %v22 = func.call @"slarp.new-var"() : () -> i64
  func.call @"slarp.push-scoped"(%v1, %v22) : (i64, i64) -> ()
  }
  }
  %v23 = llvm.mlir.addressof @"slarp.sv-term" : !llvm.ptr
  %v24 = llvm.load %v3 : !llvm.ptr -> i64
  %v25 = llvm.getelementptr %v23[%v24] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  func.return %v26 : i64
}
func.func private @"slarp.scoped-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.find-scoped"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @"slarp.sv-type" : !llvm.ptr
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v9[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.constant -1 : i64
  %v14 = arith.cmpi eq, %v12, %v13 : i64
  scf.if %v14 {
  func.call @"slarp.report-deferred"() : () -> ()
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v16 = llvm.mlir.addressof @".str344" : !llvm.ptr
  func.call @"slarp.die"(%v15, %v16) : (i64, !llvm.ptr) -> ()
  }
  %v17 = llvm.mlir.addressof @"slarp.sv-type" : !llvm.ptr
  %v18 = llvm.load %v4 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi slt, %v20, %v21 : i64
  scf.if %v22 {
  %v23 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v24 = llvm.mlir.addressof @".str345" : !llvm.ptr
  func.call @"slarp.die"(%v23, %v24) : (i64, !llvm.ptr) -> ()
  }
  %v25 = llvm.mlir.addressof @"slarp.sv-type" : !llvm.ptr
  %v26 = llvm.load %v4 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v28, %v29 : i64, !llvm.ptr
  } else {
  %v30 = arith.constant -1 : i64
  llvm.store %v30, %v29 : i64, !llvm.ptr
  }
  %v31 = llvm.load %v29 : !llvm.ptr -> i64
  func.return %v31 : i64
}
func.func private @"slarp.parse-term"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v52 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v64 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v68 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @".str346" : !llvm.ptr
  %v3 = func.call @"slarp.node-is"(%v1, %v2) : (i64, !llvm.ptr) -> i1
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = llvm.mlir.addressof @".str347" : !llvm.ptr
  %v8 = func.call @"slarp.node-is"(%v1, %v7) : (i64, !llvm.ptr) -> i1
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = llvm.mlir.addressof @".str348" : !llvm.ptr
  %v13 = func.call @"slarp.node-is"(%v1, %v12) : (i64, !llvm.ptr) -> i1
  scf.if %v13 {
  %v14 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.mlir.addressof @".str349" : !llvm.ptr
  %v18 = func.call @"slarp.node-is"(%v1, %v17) : (i64, !llvm.ptr) -> i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @".str350" : !llvm.ptr
  %v23 = arith.constant 2 : i64
  %v24 = func.call @"slarp.form-is"(%v1, %v22, %v23) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v24 {
  %v25 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.parse-term-of"(%v1, %v26) : (i64, i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  } else {
  %v29 = llvm.mlir.addressof @".str351" : !llvm.ptr
  %v30 = arith.constant 2 : i64
  %v31 = func.call @"slarp.form-is"(%v1, %v29, %v30) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v31 {
  %v32 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.parse-term-of"(%v1, %v33) : (i64, i64) -> i64
  llvm.store %v34, %v35 : i64, !llvm.ptr
  } else {
  %v36 = llvm.mlir.addressof @".str352" : !llvm.ptr
  %v37 = arith.constant 2 : i64
  %v38 = func.call @"slarp.form-is"(%v1, %v36, %v37) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v38 {
  %v39 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.parse-term-of"(%v1, %v40) : (i64, i64) -> i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  } else {
  %v43 = llvm.mlir.addressof @".str353" : !llvm.ptr
  %v44 = arith.constant 3 : i64
  %v45 = func.call @"slarp.form-is"(%v1, %v43, %v44) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v45 {
  %v46 = func.call @"slarp.parse-fn-term"(%v1) : (i64) -> i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  } else {
  %v48 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v49 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = arith.cmpi eq, %v48, %v50 : i64
  llvm.store %v51, %v52 : i1, !llvm.ptr
  scf.if %v51 {
  %v53 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v54 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v55 = llvm.getelementptr %v53[%v54] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v56 = llvm.load %v55 : !llvm.ptr -> i64
  %v57 = arith.constant 0 : i64
  %v58 = arith.cmpi ne, %v56, %v57 : i64
  llvm.store %v58, %v52 : i1, !llvm.ptr
  }
  %v59 = llvm.load %v52 : !llvm.ptr -> i1
  scf.if %v59 {
  %v60 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v61 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v62 = llvm.getelementptr %v60[%v61] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v63 = llvm.load %v62 : !llvm.ptr -> i64
  llvm.store %v63, %v64 : i64, !llvm.ptr
  } else {
  %v65 = func.call @"slarp.is-tyvar"(%v1) : (i64) -> i1
  scf.if %v65 {
  %v66 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v67 = func.call @"slarp.scoped-var"(%v66) : (i64) -> i64
  llvm.store %v67, %v68 : i64, !llvm.ptr
  } else {
  %v69 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v70 = llvm.mlir.addressof @".str354" : !llvm.ptr
  func.call @"slarp.ifail"(%v69, %v70) : (i64, !llvm.ptr) -> ()
  %v71 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v71, %v68 : i64, !llvm.ptr
  }
  %v72 = llvm.load %v68 : !llvm.ptr -> i64
  llvm.store %v72, %v64 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v64 : !llvm.ptr -> i64
  llvm.store %v73, %v47 : i64, !llvm.ptr
  }
  %v74 = llvm.load %v47 : !llvm.ptr -> i64
  llvm.store %v74, %v42 : i64, !llvm.ptr
  }
  %v75 = llvm.load %v42 : !llvm.ptr -> i64
  llvm.store %v75, %v35 : i64, !llvm.ptr
  }
  %v76 = llvm.load %v35 : !llvm.ptr -> i64
  llvm.store %v76, %v28 : i64, !llvm.ptr
  }
  %v77 = llvm.load %v28 : !llvm.ptr -> i64
  llvm.store %v77, %v21 : i64, !llvm.ptr
  }
  %v78 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v78, %v16 : i64, !llvm.ptr
  }
  %v79 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v79, %v11 : i64, !llvm.ptr
  }
  %v80 = llvm.load %v11 : !llvm.ptr -> i64
  llvm.store %v80, %v6 : i64, !llvm.ptr
  }
  %v81 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v81 : i64
}
func.func private @"slarp.parse-term-of"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v4 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v5 = func.call @"slarp.parse-term"(%v4) : (i64) -> i64
  %v6 = func.call @"slarp.tm-find"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi eq, %v8, %v10 : i64
  llvm.store %v11, %v12 : i1, !llvm.ptr
  %v13 = arith.constant 1 : i1
  %v14 = arith.xori %v11, %v13 : i1
  scf.if %v14 {
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.tm-kind-of"(%v15) : (i64) -> i64
  %v17 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.cmpi eq, %v16, %v18 : i64
  llvm.store %v19, %v12 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v12 : !llvm.ptr -> i1
  scf.if %v20 {
  %v21 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v22 = llvm.mlir.addressof @".str355" : !llvm.ptr
  func.call @"slarp.ifail"(%v21, %v22) : (i64, !llvm.ptr) -> ()
  }
  %v23 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v24 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v7 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.tm-make"(%v2, %v25) : (i64, i64) -> i64
  func.return %v26 : i64
}
func.func private @"slarp.parse-fn-term"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.value"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.kind"(%v11) : (i64) -> i64
  %v13 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi ne, %v12, %v14 : i64
  scf.if %v15 {
  %v16 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v17 = llvm.mlir.addressof @".str356" : !llvm.ptr
  func.call @"slarp.ifail"(%v16, %v17) : (i64, !llvm.ptr) -> ()
  %v18 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  } else {
  scf.while : () -> () {
  %v20 = llvm.load %v7 : !llvm.ptr -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi ne, %v20, %v21 : i64
  scf.condition(%v22)
  } do {
  %v23 = llvm.load %v7 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.parse-term"(%v23) : (i64) -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.tm-find"(%v26) : (i64) -> i64
  %v28 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = arith.cmpi eq, %v27, %v29 : i64
  scf.if %v30 {
  %v31 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v32 = llvm.mlir.addressof @".str357" : !llvm.ptr
  func.call @"slarp.ifail"(%v31, %v32) : (i64, !llvm.ptr) -> ()
  }
  %v33 = llvm.load %v25 : !llvm.ptr -> i64
  func.call @"slarp.ts-push"(%v33) : (i64) -> ()
  %v34 = llvm.load %v7 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.next"(%v34) : (i64) -> i64
  llvm.store %v35, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v36 = llvm.load %v10 : !llvm.ptr -> i64
  %v37 = llvm.load %v4 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.next"(%v37) : (i64) -> i64
  %v39 = func.call @"slarp.parse-term"(%v38) : (i64) -> i64
  %v40 = func.call @"slarp.tm-make-fn"(%v36, %v39) : (i64, i64) -> i64
  llvm.store %v40, %v19 : i64, !llvm.ptr
  }
  %v41 = llvm.load %v19 : !llvm.ptr -> i64
  func.return %v41 : i64
}
func.func private @"slarp.new-fn"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.fn-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.max-fns" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v5, %v7) : (i64, i64) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.constant 1 : i64
  %v10 = arith.addi %v8, %v9 : i64
  %v11 = llvm.mlir.addressof @"slarp.fn-count" : !llvm.ptr
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.fn-sym" : !llvm.ptr
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.sym-fn" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v17, %v16 : i64, !llvm.ptr
  %v18 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v18 : i64
}
func.func private @"slarp.declared-type"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v58 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v60 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v5 = llvm.mlir.addressof @".str358" : !llvm.ptr
  %v6 = func.call @"slarp.node-is"(%v4, %v5) : (i64, !llvm.ptr) -> i1
  %v7 = arith.constant 1 : i1
  %v8 = arith.xori %v6, %v7 : i1
  scf.if %v8 {
  %v9 = func.call @"slarp.parse-type"(%v3) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  } else {
  %v11 = func.call @"slarp.new-fn"(%v2) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.fn-sigged" : !llvm.ptr
  %v14 = llvm.load %v12 : !llvm.ptr -> i64
  %v15 = llvm.getelementptr %v13[%v14] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v16 = arith.constant 1 : i1
  llvm.store %v16, %v15 : i1, !llvm.ptr
  %v17 = llvm.mlir.addressof @"slarp.fn-state" : !llvm.ptr
  %v18 = llvm.load %v12 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v20 = arith.constant 2 : i64
  llvm.store %v20, %v19 : i64, !llvm.ptr
  %v21 = func.call @"slarp.has-tyvars"(%v3) : (i64) -> i1
  scf.if %v21 {
  %v22 = arith.constant 1 : i1
  %v23 = llvm.mlir.addressof @"slarp.sig-mode" : !llvm.ptr
  llvm.store %v22, %v23 : i1, !llvm.ptr
  %v24 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v28 = llvm.load %v12 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v27[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v30 = arith.constant 1 : i1
  llvm.store %v30, %v29 : i1, !llvm.ptr
  %v31 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v32 = llvm.load %v12 : !llvm.ptr -> i64
  %v33 = llvm.getelementptr %v31[%v32] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v34 = func.call @"slarp.parse-term"(%v3) : (i64) -> i64
  llvm.store %v34, %v33 : i64, !llvm.ptr
  %v35 = llvm.mlir.addressof @"slarp.fn-vars" : !llvm.ptr
  %v36 = llvm.load %v12 : !llvm.ptr -> i64
  %v37 = llvm.getelementptr %v35[%v36] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v38 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v39, %v37 : i64, !llvm.ptr
  %v40 = llvm.mlir.addressof @"slarp.fn-var-count" : !llvm.ptr
  %v41 = llvm.load %v12 : !llvm.ptr -> i64
  %v42 = llvm.getelementptr %v40[%v41] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v43 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = arith.subi %v44, %v46 : i64
  llvm.store %v47, %v42 : i64, !llvm.ptr
  %v48 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v49 = llvm.load %v48 : !llvm.ptr -> i64
  %v50 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  llvm.store %v49, %v50 : i64, !llvm.ptr
  %v51 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  %v53 = llvm.mlir.addressof @"slarp.sv-perm" : !llvm.ptr
  llvm.store %v52, %v53 : i64, !llvm.ptr
  %v54 = arith.constant 0 : i1
  %v55 = llvm.mlir.addressof @"slarp.sig-mode" : !llvm.ptr
  llvm.store %v54, %v55 : i1, !llvm.ptr
  %v56 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v57 = llvm.load %v56 : !llvm.ptr -> i64
  llvm.store %v57, %v58 : i64, !llvm.ptr
  } else {
  %v59 = func.call @"slarp.parse-type"(%v3) : (i64) -> i64
  llvm.store %v59, %v60 : i64, !llvm.ptr
  %v61 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v62 = llvm.load %v12 : !llvm.ptr -> i64
  %v63 = llvm.getelementptr %v61[%v62] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v64 = llvm.load %v60 : !llvm.ptr -> i64
  llvm.store %v64, %v63 : i64, !llvm.ptr
  %v65 = llvm.load %v60 : !llvm.ptr -> i64
  llvm.store %v65, %v58 : i64, !llvm.ptr
  }
  %v66 = llvm.load %v58 : !llvm.ptr -> i64
  llvm.store %v66, %v10 : i64, !llvm.ptr
  }
  %v67 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v67 : i64
}
func.func private @"slarp.register-defn"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v4 = func.call @"slarp.value"(%v3) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.sym-fn" : !llvm.ptr
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  %v8 = llvm.getelementptr %v6[%v7] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v11[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.g-none" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi eq, %v14, %v16 : i64
  scf.if %v17 {
  %v18 = llvm.load %v5 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.add-global"(%v18, %v20, %v22, %v23) : (i64, i64, i64, i64) -> ()
  %v24 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v25 = llvm.load %v5 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.new-fn"(%v25) : (i64) -> i64
  %v27 = llvm.getelementptr %v24[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v10 : !llvm.ptr -> i64
  %v29 = arith.constant 0 : i64
  %v30 = arith.cmpi ne, %v28, %v29 : i64
  llvm.store %v30, %v31 : i1, !llvm.ptr
  scf.if %v30 {
  %v32 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v33 = llvm.load %v10 : !llvm.ptr -> i64
  %v34 = llvm.getelementptr %v32[%v33] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  %v36 = arith.constant 0 : i64
  %v37 = arith.cmpi eq, %v35, %v36 : i64
  llvm.store %v37, %v31 : i1, !llvm.ptr
  }
  %v38 = llvm.load %v31 : !llvm.ptr -> i1
  scf.if %v38 {
  %v39 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v40 = llvm.load %v10 : !llvm.ptr -> i64
  %v41 = llvm.getelementptr %v39[%v40] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v41 : i64, !llvm.ptr
  %v42 = llvm.mlir.addressof @"slarp.sym-defined" : !llvm.ptr
  %v43 = llvm.load %v5 : !llvm.ptr -> i64
  %v44 = llvm.getelementptr %v42[%v43] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v45 = arith.constant 1 : i1
  llvm.store %v45, %v44 : i1, !llvm.ptr
  } else {
  }
  }
  func.return
}
func.func private @"slarp.check-params"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.value"(%v3) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.fn-sigged" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v8 = llvm.load %v7 : !llvm.ptr -> i1
  llvm.store %v8, %v9 : i1, !llvm.ptr
  %v10 = func.call @"slarp.kind"(%v3) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi ne, %v10, %v12 : i64
  llvm.store %v13, %v14 : i1, !llvm.ptr
  %v15 = arith.constant 1 : i1
  %v16 = arith.xori %v13, %v15 : i1
  scf.if %v16 {
  %v17 = llvm.load %v9 : !llvm.ptr -> i1
  llvm.store %v17, %v18 : i1, !llvm.ptr
  scf.if %v17 {
  %v19 = llvm.load %v5 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.chain-len"(%v19) : (i64) -> i64
  %v21 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v22 = llvm.getelementptr %v21[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.tm-params"(%v23) : (i64) -> i64
  %v25 = arith.cmpi ne, %v20, %v24 : i64
  llvm.store %v25, %v18 : i1, !llvm.ptr
  }
  %v26 = llvm.load %v18 : !llvm.ptr -> i1
  llvm.store %v26, %v14 : i1, !llvm.ptr
  }
  %v27 = llvm.load %v14 : !llvm.ptr -> i1
  scf.if %v27 {
  %v28 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v29 = llvm.load %v9 : !llvm.ptr -> i1
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @".str359" : !llvm.ptr
  llvm.store %v30, %v31 : !llvm.ptr, !llvm.ptr
  } else {
  %v32 = llvm.mlir.addressof @".str360" : !llvm.ptr
  llvm.store %v32, %v31 : !llvm.ptr, !llvm.ptr
  }
  %v33 = llvm.load %v31 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.die"(%v28, %v33) : (i64, !llvm.ptr) -> ()
  }
  scf.while : () -> () {
  %v34 = llvm.load %v5 : !llvm.ptr -> i64
  %v35 = arith.constant 0 : i64
  %v36 = arith.cmpi ne, %v34, %v35 : i64
  scf.condition(%v36)
  } do {
  %v37 = llvm.load %v5 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v37, %v38) : (i64, i64) -> ()
  %v39 = llvm.load %v5 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.next"(%v39) : (i64) -> i64
  llvm.store %v40, %v5 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.ienv-push"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.max-ienv" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v4, %v6) : (i64, i64) -> ()
  %v7 = llvm.mlir.addressof @"slarp.ienv-sym" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.ienv-term" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  %v19 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  llvm.store %v18, %v19 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.ienv-lookup"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 1 : i64
  %v5 = arith.subi %v3, %v4 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  scf.while : () -> () {
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.ienv-base" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi sge, %v7, %v9 : i64
  llvm.store %v10, %v11 : i1, !llvm.ptr
  scf.if %v10 {
  %v12 = llvm.mlir.addressof @"slarp.ienv-sym" : !llvm.ptr
  %v13 = llvm.load %v6 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi ne, %v15, %v1 : i64
  llvm.store %v16, %v11 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v11 : !llvm.ptr -> i1
  scf.condition(%v17)
  } do {
  %v18 = llvm.load %v6 : !llvm.ptr -> i64
  %v19 = arith.constant 1 : i64
  %v20 = arith.subi %v18, %v19 : i64
  llvm.store %v20, %v6 : i64, !llvm.ptr
  scf.yield
  }
  %v21 = llvm.load %v6 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @"slarp.ienv-base" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.cmpi slt, %v21, %v23 : i64
  scf.if %v24 {
  %v25 = arith.constant -1 : i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  } else {
  %v27 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v27, %v26 : i64, !llvm.ptr
  }
  %v28 = llvm.load %v26 : !llvm.ptr -> i64
  func.return %v28 : i64
}
func.func private @"slarp.infer-body"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.value"(%v7) : (i64) -> i64
  %v9 = func.call @"slarp.next"(%v8) : (i64) -> i64
  %v10 = func.call @"slarp.next"(%v9) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.value"(%v12) : (i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = arith.constant 0 : i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  scf.while : () -> () {
  %v17 = llvm.load %v14 : !llvm.ptr -> i64
  %v18 = arith.constant 0 : i64
  %v19 = arith.cmpi ne, %v17, %v18 : i64
  scf.condition(%v19)
  } do {
  %v20 = llvm.load %v14 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.value"(%v20) : (i64) -> i64
  %v22 = llvm.load %v16 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.tm-param"(%v2, %v22) : (i64, i64) -> i64
  func.call @"slarp.ienv-push"(%v21, %v23) : (i64, i64) -> ()
  %v24 = llvm.load %v14 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.next"(%v24) : (i64) -> i64
  llvm.store %v25, %v14 : i64, !llvm.ptr
  %v26 = llvm.load %v16 : !llvm.ptr -> i64
  %v27 = arith.constant 1 : i64
  %v28 = arith.addi %v26, %v27 : i64
  llvm.store %v28, %v16 : i64, !llvm.ptr
  scf.yield
  }
  %v29 = llvm.load %v11 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.next"(%v29) : (i64) -> i64
  %v31 = func.call @"slarp.infer"(%v30) : (i64) -> i64
  llvm.store %v31, %v32 : i64, !llvm.ptr
  %v33 = llvm.mlir.addressof @"slarp.fn-sigged" : !llvm.ptr
  %v34 = llvm.getelementptr %v33[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v35 = llvm.load %v34 : !llvm.ptr -> i1
  llvm.store %v35, %v36 : i1, !llvm.ptr
  scf.if %v35 {
  %v37 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v38 = llvm.getelementptr %v37[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.tm-arg"(%v39) : (i64) -> i64
  %v41 = func.call @"slarp.tm-find"(%v40) : (i64) -> i64
  %v42 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = arith.cmpi eq, %v41, %v43 : i64
  llvm.store %v44, %v36 : i1, !llvm.ptr
  }
  %v45 = llvm.load %v36 : !llvm.ptr -> i1
  %v46 = arith.constant 1 : i1
  %v47 = arith.xori %v45, %v46 : i1
  scf.if %v47 {
  %v48 = llvm.load %v32 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.tm-arg"(%v2) : (i64) -> i64
  %v50 = llvm.load %v6 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.line-of"(%v50) : (i64) -> i64
  func.call @"slarp.expect-term"(%v48, %v49, %v51) : (i64, i64, i64) -> ()
  }
  func.return
}
func.func private @"slarp.finish-fn"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.line-of"(%v9) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.fn-state" : !llvm.ptr
  %v13 = llvm.getelementptr %v12[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = arith.constant 2 : i64
  llvm.store %v14, %v13 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.fn-scc" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v16 : i64, !llvm.ptr
  %v17 = arith.constant 0 : i64
  %v18 = llvm.mlir.addressof @"slarp.gen-count" : !llvm.ptr
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.generalize"(%v19) : (i64) -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi sgt, %v20, %v21 : i64
  scf.if %v22 {
  %v23 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v24 = llvm.getelementptr %v23[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v25 = arith.constant 1 : i1
  llvm.store %v25, %v24 : i1, !llvm.ptr
  } else {
  %v26 = llvm.load %v11 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  llvm.store %v26, %v27 : i64, !llvm.ptr
  %v28 = llvm.load %v6 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.term-type"(%v28) : (i64) -> i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = arith.constant 0 : i64
  %v33 = arith.cmpi slt, %v31, %v32 : i64
  scf.if %v33 {
  %v34 = llvm.load %v11 : !llvm.ptr -> i64
  %v35 = llvm.mlir.addressof @".str361" : !llvm.ptr
  %v36 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v34, %v35, %v36) : (i64, !llvm.ptr, i64) -> ()
  }
  %v37 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v38 = llvm.getelementptr %v37[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v39 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v39, %v38 : i64, !llvm.ptr
  %v40 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v41 = llvm.mlir.addressof @"slarp.fn-sym" : !llvm.ptr
  %v42 = llvm.getelementptr %v41[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = llvm.getelementptr %v40[%v43] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v45 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v45, %v44 : i64, !llvm.ptr
  }
  func.return
}
func.func private @"slarp.finish-scc"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi ne, %v4, %v1 : i64
  scf.condition(%v5)
  } do {
  %v6 = llvm.mlir.addressof @"slarp.tj-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 1 : i64
  %v9 = arith.subi %v7, %v8 : i64
  %v10 = llvm.mlir.addressof @"slarp.tj-count" : !llvm.ptr
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.tj-stack" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.tj-count" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v3 : i64, !llvm.ptr
  %v16 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.finish-fn"(%v16, %v1) : (i64, i64) -> ()
  scf.yield
  }
  %v17 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.tm-keep" : !llvm.ptr
  llvm.store %v18, %v19 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.infer-scheme"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.value"(%v6) : (i64) -> i64
  %v8 = func.call @"slarp.next"(%v7) : (i64) -> i64
  %v9 = func.call @"slarp.next"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = arith.constant 0 : i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.inf-fn" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.ienv-base" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  %v28 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  %v31 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i1
  llvm.store %v32, %v33 : i1, !llvm.ptr
  %v34 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  llvm.store %v35, %v36 : i64, !llvm.ptr
  %v37 = llvm.mlir.addressof @"slarp.tj-next" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  %v43 = llvm.load %v5 : !llvm.ptr -> i64
  %v44 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.check-params"(%v43, %v1, %v44) : (i64, i64, i64) -> ()
  %v45 = llvm.load %v39 : !llvm.ptr -> i64
  %v46 = arith.constant 1 : i64
  %v47 = arith.addi %v45, %v46 : i64
  %v48 = llvm.mlir.addressof @"slarp.tj-next" : !llvm.ptr
  llvm.store %v47, %v48 : i64, !llvm.ptr
  %v49 = llvm.mlir.addressof @"slarp.fn-state" : !llvm.ptr
  %v50 = llvm.getelementptr %v49[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v51 = arith.constant 1 : i64
  llvm.store %v51, %v50 : i64, !llvm.ptr
  %v52 = llvm.mlir.addressof @"slarp.fn-index" : !llvm.ptr
  %v53 = llvm.getelementptr %v52[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v54 = llvm.load %v39 : !llvm.ptr -> i64
  llvm.store %v54, %v53 : i64, !llvm.ptr
  %v55 = llvm.mlir.addressof @"slarp.fn-low" : !llvm.ptr
  %v56 = llvm.getelementptr %v55[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v57 = llvm.load %v39 : !llvm.ptr -> i64
  llvm.store %v57, %v56 : i64, !llvm.ptr
  %v58 = llvm.mlir.addressof @"slarp.tj-stack" : !llvm.ptr
  %v59 = llvm.mlir.addressof @"slarp.tj-count" : !llvm.ptr
  %v60 = llvm.load %v59 : !llvm.ptr -> i64
  %v61 = llvm.getelementptr %v58[%v60] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v61 : i64, !llvm.ptr
  %v62 = llvm.mlir.addressof @"slarp.tj-count" : !llvm.ptr
  %v63 = llvm.load %v62 : !llvm.ptr -> i64
  %v64 = arith.constant 1 : i64
  %v65 = arith.addi %v63, %v64 : i64
  %v66 = llvm.mlir.addressof @"slarp.tj-count" : !llvm.ptr
  llvm.store %v65, %v66 : i64, !llvm.ptr
  %v67 = llvm.mlir.addressof @"slarp.inf-fn" : !llvm.ptr
  llvm.store %v1, %v67 : i64, !llvm.ptr
  %v68 = llvm.load %v21 : !llvm.ptr -> i64
  %v69 = llvm.mlir.addressof @"slarp.ienv-base" : !llvm.ptr
  llvm.store %v68, %v69 : i64, !llvm.ptr
  %v70 = llvm.load %v27 : !llvm.ptr -> i64
  %v71 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  llvm.store %v70, %v71 : i64, !llvm.ptr
  %v72 = arith.constant 0 : i1
  %v73 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  llvm.store %v72, %v73 : i1, !llvm.ptr
  %v74 = arith.constant 0 : i64
  %v75 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  llvm.store %v74, %v75 : i64, !llvm.ptr
  %v76 = llvm.load %v10 : !llvm.ptr -> i64
  %v77 = func.call @"slarp.value"(%v76) : (i64) -> i64
  llvm.store %v77, %v12 : i64, !llvm.ptr
  scf.while : () -> () {
  %v78 = llvm.load %v12 : !llvm.ptr -> i64
  %v79 = arith.constant 0 : i64
  %v80 = arith.cmpi ne, %v78, %v79 : i64
  scf.condition(%v80)
  } do {
  %v81 = func.call @"slarp.new-var"() : () -> i64
  func.call @"slarp.ts-push"(%v81) : (i64) -> ()
  %v82 = llvm.load %v12 : !llvm.ptr -> i64
  %v83 = func.call @"slarp.next"(%v82) : (i64) -> i64
  llvm.store %v83, %v12 : i64, !llvm.ptr
  scf.yield
  }
  %v84 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v85 = llvm.getelementptr %v84[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v86 = llvm.load %v42 : !llvm.ptr -> i64
  %v87 = func.call @"slarp.new-var"() : () -> i64
  %v88 = func.call @"slarp.tm-make-fn"(%v86, %v87) : (i64, i64) -> i64
  llvm.store %v88, %v85 : i64, !llvm.ptr
  %v89 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v90 = llvm.getelementptr %v89[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v91 = llvm.load %v90 : !llvm.ptr -> i64
  func.call @"slarp.infer-body"(%v1, %v91) : (i64, i64) -> ()
  %v92 = llvm.mlir.addressof @"slarp.fn-low" : !llvm.ptr
  %v93 = llvm.getelementptr %v92[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v94 = llvm.load %v93 : !llvm.ptr -> i64
  %v95 = llvm.load %v39 : !llvm.ptr -> i64
  %v96 = arith.cmpi eq, %v94, %v95 : i64
  scf.if %v96 {
  func.call @"slarp.finish-scc"(%v1) : (i64) -> ()
  }
  %v97 = llvm.load %v15 : !llvm.ptr -> i64
  %v98 = llvm.mlir.addressof @"slarp.inf-fn" : !llvm.ptr
  llvm.store %v97, %v98 : i64, !llvm.ptr
  %v99 = llvm.load %v18 : !llvm.ptr -> i64
  %v100 = llvm.mlir.addressof @"slarp.ienv-base" : !llvm.ptr
  llvm.store %v99, %v100 : i64, !llvm.ptr
  %v101 = llvm.load %v21 : !llvm.ptr -> i64
  %v102 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  llvm.store %v101, %v102 : i64, !llvm.ptr
  %v103 = llvm.load %v24 : !llvm.ptr -> i64
  %v104 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  llvm.store %v103, %v104 : i64, !llvm.ptr
  %v105 = llvm.load %v27 : !llvm.ptr -> i64
  %v106 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  llvm.store %v105, %v106 : i64, !llvm.ptr
  %v107 = llvm.load %v30 : !llvm.ptr -> i64
  %v108 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  llvm.store %v107, %v108 : i64, !llvm.ptr
  %v109 = llvm.load %v33 : !llvm.ptr -> i1
  %v110 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  llvm.store %v109, %v110 : i1, !llvm.ptr
  %v111 = llvm.load %v36 : !llvm.ptr -> i64
  %v112 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  llvm.store %v111, %v112 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.begin-inference"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = arith.constant 0 : i64
  %v2 = llvm.mlir.addressof @"slarp.work" : !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = llvm.mlir.addressof @"slarp.mp-keep" : !llvm.ptr
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = arith.constant 0 : i64
  %v6 = llvm.mlir.addressof @"slarp.inst-scc" : !llvm.ptr
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 0 : i64
  %v8 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = arith.constant 0 : i64
  %v10 = llvm.mlir.addressof @"slarp.ienv-base" : !llvm.ptr
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = arith.constant 0 : i64
  %v12 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = arith.constant 0 : i64
  %v14 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.sv-perm" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.sv-perm" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = arith.constant 0 : i64
  %v22 = llvm.mlir.addressof @"slarp.inf-fn" : !llvm.ptr
  llvm.store %v21, %v22 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.scope-sig"(%v1: i64, %v2: i1) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.fn-vars" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.fn-var-count" : !llvm.ptr
  %v9 = llvm.getelementptr %v8[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.addi %v7, %v10 : i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  scf.while : () -> () {
  %v13 = llvm.load %v6 : !llvm.ptr -> i64
  %v14 = llvm.load %v12 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v13, %v14 : i64
  scf.condition(%v15)
  } do {
  %v16 = llvm.mlir.addressof @"slarp.sv-sym" : !llvm.ptr
  %v17 = llvm.load %v6 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v16[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  scf.if %v2 {
  %v20 = llvm.mlir.addressof @"slarp.sv-term" : !llvm.ptr
  %v21 = llvm.load %v6 : !llvm.ptr -> i64
  %v22 = llvm.getelementptr %v20[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.mapped"(%v23) : (i64) -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  } else {
  %v26 = llvm.mlir.addressof @"slarp.sv-term" : !llvm.ptr
  %v27 = llvm.load %v6 : !llvm.ptr -> i64
  %v28 = llvm.getelementptr %v26[%v27] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  llvm.store %v29, %v25 : i64, !llvm.ptr
  }
  %v30 = llvm.load %v25 : !llvm.ptr -> i64
  func.call @"slarp.push-scoped"(%v19, %v30) : (i64, i64) -> ()
  %v31 = llvm.load %v6 : !llvm.ptr -> i64
  %v32 = arith.constant 1 : i64
  %v33 = arith.addi %v31, %v32 : i64
  llvm.store %v33, %v6 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.release-terms"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.tm-keep" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi sle, %v4, %v1 : i64
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  llvm.store %v1, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  llvm.store %v2, %v7 : i64, !llvm.ptr
  }
  func.return
}
func.func private @"slarp.infer-check"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  func.call @"slarp.begin-inference"() : () -> ()
  %v8 = arith.constant 0 : i1
  func.call @"slarp.scope-sig"(%v1, %v8) : (i64, i1) -> ()
  %v9 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.infer-body"(%v1, %v11) : (i64, i64) -> ()
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.release-terms"(%v12, %v13) : (i64, i64) -> ()
  func.return
}
func.func private @"slarp.resolve-records"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = arith.constant 0 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  scf.while : () -> () {
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v3, %v5 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"slarp.rec-node" : !llvm.ptr
  %v8 = llvm.load %v2 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.line-of"(%v12) : (i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.rec-term" : !llvm.ptr
  %v16 = llvm.load %v2 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v15[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.term-type"(%v18) : (i64) -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.constant -2 : i64
  %v23 = arith.cmpi eq, %v21, %v22 : i64
  scf.if %v23 {
  %v24 = llvm.load %v11 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.line-of"(%v24) : (i64) -> i64
  %v26 = llvm.mlir.addressof @".str362" : !llvm.ptr
  %v27 = llvm.mlir.addressof @"slarp.rec-term" : !llvm.ptr
  %v28 = llvm.load %v2 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v27[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v25, %v26, %v30) : (i64, !llvm.ptr, i64) -> ()
  }
  %v31 = llvm.mlir.addressof @"slarp.node-type" : !llvm.ptr
  %v32 = llvm.load %v11 : !llvm.ptr -> i64
  %v33 = llvm.getelementptr %v31[%v32] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v34 = llvm.load %v20 : !llvm.ptr -> i64
  %v35 = arith.constant 0 : i64
  %v36 = arith.cmpi slt, %v34, %v35 : i64
  scf.if %v36 {
  %v37 = arith.constant 0 : i64
  llvm.store %v37, %v38 : i64, !llvm.ptr
  } else {
  %v39 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v39, %v38 : i64, !llvm.ptr
  }
  %v40 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v40, %v33 : i64, !llvm.ptr
  %v41 = llvm.load %v2 : !llvm.ptr -> i64
  %v42 = arith.constant 1 : i64
  %v43 = arith.addi %v41, %v42 : i64
  llvm.store %v43, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.resolve-scoped"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.sv-base" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.sv-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi slt, %v4, %v6 : i64
  scf.condition(%v7)
  } do {
  %v8 = llvm.mlir.addressof @"slarp.sv-type" : !llvm.ptr
  %v9 = llvm.load %v3 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v8[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.mlir.addressof @"slarp.sv-term" : !llvm.ptr
  %v12 = llvm.load %v3 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v11[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.term-type"(%v14) : (i64) -> i64
  llvm.store %v15, %v10 : i64, !llvm.ptr
  %v16 = llvm.load %v3 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  llvm.store %v18, %v3 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.infer-instance"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.tm-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.tp-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  func.call @"slarp.begin-inference"() : () -> ()
  %v9 = arith.constant 1 : i1
  %v10 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  llvm.store %v9, %v10 : i1, !llvm.ptr
  %v11 = arith.constant 0 : i64
  %v12 = llvm.mlir.addressof @"slarp.deferred-len" : !llvm.ptr
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v14 = llvm.getelementptr %v13[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v15 = llvm.load %v14 : !llvm.ptr -> i1
  scf.if %v15 {
  %v16 = arith.constant 0 : i64
  %v17 = llvm.mlir.addressof @"slarp.mp-start" : !llvm.ptr
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = arith.constant 0 : i64
  %v19 = llvm.mlir.addressof @"slarp.mp-count" : !llvm.ptr
  llvm.store %v18, %v19 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v21 = llvm.getelementptr %v20[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.copy-term"(%v22) : (i64) -> i64
  %v24 = func.call @"slarp.unify"(%v23, %v2) : (i64, i64) -> i1
  %v25 = arith.constant 1 : i1
  func.call @"slarp.scope-sig"(%v1, %v25) : (i64, i1) -> ()
  %v26 = llvm.mlir.addressof @"slarp.mp-count" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.mp-keep" : !llvm.ptr
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.mlir.addressof @"slarp.fn-scc" : !llvm.ptr
  %v30 = llvm.getelementptr %v29[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = llvm.mlir.addressof @"slarp.inst-scc" : !llvm.ptr
  llvm.store %v31, %v32 : i64, !llvm.ptr
  }
  func.call @"slarp.infer-body"(%v1, %v2) : (i64, i64) -> ()
  func.call @"slarp.resolve-records"() : () -> ()
  func.call @"slarp.resolve-scoped"() : () -> ()
  %v33 = arith.constant 0 : i1
  %v34 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  llvm.store %v33, %v34 : i1, !llvm.ptr
  %v35 = llvm.load %v5 : !llvm.ptr -> i64
  %v36 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.release-terms"(%v35, %v36) : (i64, i64) -> ()
  func.return
}
func.func private @"slarp.record"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.max-records" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v4, %v6) : (i64, i64) -> ()
  %v7 = llvm.mlir.addressof @"slarp.rec-node" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.rec-term" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  %v19 = llvm.mlir.addressof @"slarp.rec-count" : !llvm.ptr
  llvm.store %v18, %v19 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.fn-use"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v5 = llvm.load %v4 : !llvm.ptr -> i1
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @"slarp.inst-scc" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi ne, %v7, %v8 : i64
  llvm.store %v9, %v10 : i1, !llvm.ptr
  scf.if %v9 {
  %v11 = llvm.mlir.addressof @"slarp.fn-scc" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @"slarp.inst-scc" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  llvm.store %v16, %v10 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v10 : !llvm.ptr -> i1
  llvm.store %v17, %v18 : i1, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i1
  scf.if %v19 {
  %v20 = arith.constant 0 : i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @"slarp.mp-keep" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v23, %v21 : i64, !llvm.ptr
  }
  %v24 = llvm.load %v21 : !llvm.ptr -> i64
  %v25 = llvm.mlir.addressof @"slarp.mp-start" : !llvm.ptr
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = llvm.mlir.addressof @"slarp.mp-keep" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.mp-count" : !llvm.ptr
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v30 = llvm.getelementptr %v29[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = func.call @"slarp.copy-term"(%v31) : (i64) -> i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  func.call @"slarp.record"(%v1, %v34) : (i64, i64) -> ()
  %v35 = llvm.load %v33 : !llvm.ptr -> i64
  llvm.store %v35, %v36 : i64, !llvm.ptr
  } else {
  %v37 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v38 = llvm.getelementptr %v37[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v39, %v36 : i64, !llvm.ptr
  }
  %v40 = llvm.load %v36 : !llvm.ptr -> i64
  func.return %v40 : i64
}
func.func private @"slarp.lower"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.fn-low" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v2, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @"slarp.fn-low" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v8 : i64, !llvm.ptr
  }
  func.return
}
func.func private @"slarp.fn-ref"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v48 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.sym-fn" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.fn-state" : !llvm.ptr
  %v8 = llvm.load %v6 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v6 : !llvm.ptr -> i64
  %v13 = arith.constant 0 : i64
  %v14 = arith.cmpi eq, %v12, %v13 : i64
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  %v19 = llvm.load %v11 : !llvm.ptr -> i64
  %v20 = arith.constant 2 : i64
  %v21 = arith.cmpi eq, %v19, %v20 : i64
  scf.if %v21 {
  %v22 = llvm.load %v6 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.fn-use"(%v1, %v22) : (i64, i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  } else {
  %v25 = llvm.load %v11 : !llvm.ptr -> i64
  %v26 = arith.constant 1 : i64
  %v27 = arith.cmpi eq, %v25, %v26 : i64
  scf.if %v27 {
  %v28 = llvm.mlir.addressof @"slarp.inf-fn" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = llvm.mlir.addressof @"slarp.fn-index" : !llvm.ptr
  %v31 = llvm.load %v6 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  func.call @"slarp.lower"(%v29, %v33) : (i64, i64) -> ()
  %v34 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v35 = llvm.load %v6 : !llvm.ptr -> i64
  %v36 = llvm.getelementptr %v34[%v35] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  llvm.store %v37, %v38 : i64, !llvm.ptr
  } else {
  %v39 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.infer-scheme"(%v39) : (i64) -> ()
  %v40 = llvm.mlir.addressof @"slarp.fn-state" : !llvm.ptr
  %v41 = llvm.load %v6 : !llvm.ptr -> i64
  %v42 = llvm.getelementptr %v40[%v41] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = arith.constant 2 : i64
  %v45 = arith.cmpi eq, %v43, %v44 : i64
  scf.if %v45 {
  %v46 = llvm.load %v6 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.fn-use"(%v1, %v46) : (i64, i64) -> i64
  llvm.store %v47, %v48 : i64, !llvm.ptr
  } else {
  %v49 = llvm.mlir.addressof @"slarp.inf-fn" : !llvm.ptr
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = llvm.mlir.addressof @"slarp.fn-low" : !llvm.ptr
  %v52 = llvm.load %v6 : !llvm.ptr -> i64
  %v53 = llvm.getelementptr %v51[%v52] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v54 = llvm.load %v53 : !llvm.ptr -> i64
  func.call @"slarp.lower"(%v50, %v54) : (i64, i64) -> ()
  %v55 = llvm.mlir.addressof @"slarp.fn-scheme" : !llvm.ptr
  %v56 = llvm.load %v6 : !llvm.ptr -> i64
  %v57 = llvm.getelementptr %v55[%v56] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v58 = llvm.load %v57 : !llvm.ptr -> i64
  llvm.store %v58, %v48 : i64, !llvm.ptr
  }
  %v59 = llvm.load %v48 : !llvm.ptr -> i64
  llvm.store %v59, %v38 : i64, !llvm.ptr
  }
  %v60 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v60, %v24 : i64, !llvm.ptr
  }
  %v61 = llvm.load %v24 : !llvm.ptr -> i64
  llvm.store %v61, %v18 : i64, !llvm.ptr
  }
  %v62 = llvm.load %v18 : !llvm.ptr -> i64
  func.return %v62 : i64
}
func.func private @"slarp.classify"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v48 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v53 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v56 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v62 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v67 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v72 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v82 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v85 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v91 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v96 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v102 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v107 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v117 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v122 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v127 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v132 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v137 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v142 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v147 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v152 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v157 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v162 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v167 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v172 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v177 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v182 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v187 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v192 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v197 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v202 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v209 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v219 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @".str363" : !llvm.ptr
  %v3 = func.call @"slarp.sym-is"(%v1, %v2) : (i64, !llvm.ptr) -> i1
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"slarp.f-do" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = llvm.mlir.addressof @".str364" : !llvm.ptr
  %v8 = func.call @"slarp.sym-is"(%v1, %v7) : (i64, !llvm.ptr) -> i1
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @"slarp.f-let" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = llvm.mlir.addressof @".str365" : !llvm.ptr
  %v13 = func.call @"slarp.sym-is"(%v1, %v12) : (i64, !llvm.ptr) -> i1
  scf.if %v13 {
  %v14 = llvm.mlir.addressof @"slarp.f-if" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.mlir.addressof @".str366" : !llvm.ptr
  %v18 = func.call @"slarp.sym-is"(%v1, %v17) : (i64, !llvm.ptr) -> i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @"slarp.f-cond" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @".str367" : !llvm.ptr
  %v23 = func.call @"slarp.sym-is"(%v1, %v22) : (i64, !llvm.ptr) -> i1
  llvm.store %v23, %v24 : i1, !llvm.ptr
  %v25 = arith.constant 1 : i1
  %v26 = arith.xori %v23, %v25 : i1
  scf.if %v26 {
  %v27 = llvm.mlir.addressof @".str368" : !llvm.ptr
  %v28 = func.call @"slarp.sym-is"(%v1, %v27) : (i64, !llvm.ptr) -> i1
  llvm.store %v28, %v24 : i1, !llvm.ptr
  }
  %v29 = llvm.load %v24 : !llvm.ptr -> i1
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @"slarp.f-loop" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v31, %v32 : i64, !llvm.ptr
  } else {
  %v33 = llvm.mlir.addressof @".str369" : !llvm.ptr
  %v34 = func.call @"slarp.sym-is"(%v1, %v33) : (i64, !llvm.ptr) -> i1
  scf.if %v34 {
  %v35 = llvm.mlir.addressof @"slarp.f-set" : !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  llvm.store %v36, %v37 : i64, !llvm.ptr
  } else {
  %v38 = llvm.mlir.addressof @".str370" : !llvm.ptr
  %v39 = func.call @"slarp.sym-is"(%v1, %v38) : (i64, !llvm.ptr) -> i1
  llvm.store %v39, %v40 : i1, !llvm.ptr
  %v41 = arith.constant 1 : i1
  %v42 = arith.xori %v39, %v41 : i1
  scf.if %v42 {
  %v43 = llvm.mlir.addressof @".str371" : !llvm.ptr
  %v44 = func.call @"slarp.sym-is"(%v1, %v43) : (i64, !llvm.ptr) -> i1
  llvm.store %v44, %v40 : i1, !llvm.ptr
  }
  %v45 = llvm.load %v40 : !llvm.ptr -> i1
  scf.if %v45 {
  %v46 = llvm.mlir.addressof @"slarp.f-and-or" : !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v47, %v48 : i64, !llvm.ptr
  } else {
  %v49 = llvm.mlir.addressof @".str372" : !llvm.ptr
  %v50 = func.call @"slarp.sym-is"(%v1, %v49) : (i64, !llvm.ptr) -> i1
  scf.if %v50 {
  %v51 = llvm.mlir.addressof @"slarp.f-not" : !llvm.ptr
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  llvm.store %v52, %v53 : i64, !llvm.ptr
  } else {
  %v54 = llvm.mlir.addressof @".str373" : !llvm.ptr
  %v55 = func.call @"slarp.sym-is"(%v1, %v54) : (i64, !llvm.ptr) -> i1
  llvm.store %v55, %v56 : i1, !llvm.ptr
  %v57 = arith.constant 1 : i1
  %v58 = arith.xori %v55, %v57 : i1
  scf.if %v58 {
  %v59 = llvm.mlir.addressof @".str374" : !llvm.ptr
  %v60 = func.call @"slarp.sym-is"(%v1, %v59) : (i64, !llvm.ptr) -> i1
  llvm.store %v60, %v56 : i1, !llvm.ptr
  }
  %v61 = llvm.load %v56 : !llvm.ptr -> i1
  llvm.store %v61, %v62 : i1, !llvm.ptr
  %v63 = arith.constant 1 : i1
  %v64 = arith.xori %v61, %v63 : i1
  scf.if %v64 {
  %v65 = llvm.mlir.addressof @".str375" : !llvm.ptr
  %v66 = func.call @"slarp.sym-is"(%v1, %v65) : (i64, !llvm.ptr) -> i1
  llvm.store %v66, %v67 : i1, !llvm.ptr
  %v68 = arith.constant 1 : i1
  %v69 = arith.xori %v66, %v68 : i1
  scf.if %v69 {
  %v70 = llvm.mlir.addressof @".str376" : !llvm.ptr
  %v71 = func.call @"slarp.sym-is"(%v1, %v70) : (i64, !llvm.ptr) -> i1
  llvm.store %v71, %v72 : i1, !llvm.ptr
  %v73 = arith.constant 1 : i1
  %v74 = arith.xori %v71, %v73 : i1
  scf.if %v74 {
  %v75 = llvm.mlir.addressof @".str377" : !llvm.ptr
  %v76 = func.call @"slarp.sym-is"(%v1, %v75) : (i64, !llvm.ptr) -> i1
  llvm.store %v76, %v72 : i1, !llvm.ptr
  }
  %v77 = llvm.load %v72 : !llvm.ptr -> i1
  llvm.store %v77, %v67 : i1, !llvm.ptr
  }
  %v78 = llvm.load %v67 : !llvm.ptr -> i1
  llvm.store %v78, %v62 : i1, !llvm.ptr
  }
  %v79 = llvm.load %v62 : !llvm.ptr -> i1
  scf.if %v79 {
  %v80 = llvm.mlir.addressof @"slarp.f-arith" : !llvm.ptr
  %v81 = llvm.load %v80 : !llvm.ptr -> i64
  llvm.store %v81, %v82 : i64, !llvm.ptr
  } else {
  %v83 = llvm.mlir.addressof @".str378" : !llvm.ptr
  %v84 = func.call @"slarp.sym-is"(%v1, %v83) : (i64, !llvm.ptr) -> i1
  llvm.store %v84, %v85 : i1, !llvm.ptr
  %v86 = arith.constant 1 : i1
  %v87 = arith.xori %v84, %v86 : i1
  scf.if %v87 {
  %v88 = llvm.mlir.addressof @".str379" : !llvm.ptr
  %v89 = func.call @"slarp.sym-is"(%v1, %v88) : (i64, !llvm.ptr) -> i1
  llvm.store %v89, %v85 : i1, !llvm.ptr
  }
  %v90 = llvm.load %v85 : !llvm.ptr -> i1
  llvm.store %v90, %v91 : i1, !llvm.ptr
  %v92 = arith.constant 1 : i1
  %v93 = arith.xori %v90, %v92 : i1
  scf.if %v93 {
  %v94 = llvm.mlir.addressof @".str380" : !llvm.ptr
  %v95 = func.call @"slarp.sym-is"(%v1, %v94) : (i64, !llvm.ptr) -> i1
  llvm.store %v95, %v96 : i1, !llvm.ptr
  %v97 = arith.constant 1 : i1
  %v98 = arith.xori %v95, %v97 : i1
  scf.if %v98 {
  %v99 = llvm.mlir.addressof @".str381" : !llvm.ptr
  %v100 = func.call @"slarp.sym-is"(%v1, %v99) : (i64, !llvm.ptr) -> i1
  llvm.store %v100, %v96 : i1, !llvm.ptr
  }
  %v101 = llvm.load %v96 : !llvm.ptr -> i1
  llvm.store %v101, %v102 : i1, !llvm.ptr
  %v103 = arith.constant 1 : i1
  %v104 = arith.xori %v101, %v103 : i1
  scf.if %v104 {
  %v105 = llvm.mlir.addressof @".str382" : !llvm.ptr
  %v106 = func.call @"slarp.sym-is"(%v1, %v105) : (i64, !llvm.ptr) -> i1
  llvm.store %v106, %v107 : i1, !llvm.ptr
  %v108 = arith.constant 1 : i1
  %v109 = arith.xori %v106, %v108 : i1
  scf.if %v109 {
  %v110 = llvm.mlir.addressof @".str383" : !llvm.ptr
  %v111 = func.call @"slarp.sym-is"(%v1, %v110) : (i64, !llvm.ptr) -> i1
  llvm.store %v111, %v107 : i1, !llvm.ptr
  }
  %v112 = llvm.load %v107 : !llvm.ptr -> i1
  llvm.store %v112, %v102 : i1, !llvm.ptr
  }
  %v113 = llvm.load %v102 : !llvm.ptr -> i1
  llvm.store %v113, %v91 : i1, !llvm.ptr
  }
  %v114 = llvm.load %v91 : !llvm.ptr -> i1
  scf.if %v114 {
  %v115 = llvm.mlir.addressof @"slarp.f-compare" : !llvm.ptr
  %v116 = llvm.load %v115 : !llvm.ptr -> i64
  llvm.store %v116, %v117 : i64, !llvm.ptr
  } else {
  %v118 = llvm.mlir.addressof @".str384" : !llvm.ptr
  %v119 = func.call @"slarp.sym-is"(%v1, %v118) : (i64, !llvm.ptr) -> i1
  scf.if %v119 {
  %v120 = llvm.mlir.addressof @"slarp.f-to-int" : !llvm.ptr
  %v121 = llvm.load %v120 : !llvm.ptr -> i64
  llvm.store %v121, %v122 : i64, !llvm.ptr
  } else {
  %v123 = llvm.mlir.addressof @".str385" : !llvm.ptr
  %v124 = func.call @"slarp.sym-is"(%v1, %v123) : (i64, !llvm.ptr) -> i1
  scf.if %v124 {
  %v125 = llvm.mlir.addressof @"slarp.f-to-byte" : !llvm.ptr
  %v126 = llvm.load %v125 : !llvm.ptr -> i64
  llvm.store %v126, %v127 : i64, !llvm.ptr
  } else {
  %v128 = llvm.mlir.addressof @".str386" : !llvm.ptr
  %v129 = func.call @"slarp.sym-is"(%v1, %v128) : (i64, !llvm.ptr) -> i1
  scf.if %v129 {
  %v130 = llvm.mlir.addressof @"slarp.f-offset" : !llvm.ptr
  %v131 = llvm.load %v130 : !llvm.ptr -> i64
  llvm.store %v131, %v132 : i64, !llvm.ptr
  } else {
  %v133 = llvm.mlir.addressof @".str387" : !llvm.ptr
  %v134 = func.call @"slarp.sym-is"(%v1, %v133) : (i64, !llvm.ptr) -> i1
  scf.if %v134 {
  %v135 = llvm.mlir.addressof @"slarp.f-pointer-get" : !llvm.ptr
  %v136 = llvm.load %v135 : !llvm.ptr -> i64
  llvm.store %v136, %v137 : i64, !llvm.ptr
  } else {
  %v138 = llvm.mlir.addressof @".str388" : !llvm.ptr
  %v139 = func.call @"slarp.sym-is"(%v1, %v138) : (i64, !llvm.ptr) -> i1
  scf.if %v139 {
  %v140 = llvm.mlir.addressof @"slarp.f-pointer-set" : !llvm.ptr
  %v141 = llvm.load %v140 : !llvm.ptr -> i64
  llvm.store %v141, %v142 : i64, !llvm.ptr
  } else {
  %v143 = llvm.mlir.addressof @".str389" : !llvm.ptr
  %v144 = func.call @"slarp.sym-is"(%v1, %v143) : (i64, !llvm.ptr) -> i1
  scf.if %v144 {
  %v145 = llvm.mlir.addressof @"slarp.f-the" : !llvm.ptr
  %v146 = llvm.load %v145 : !llvm.ptr -> i64
  llvm.store %v146, %v147 : i64, !llvm.ptr
  } else {
  %v148 = llvm.mlir.addressof @".str390" : !llvm.ptr
  %v149 = func.call @"slarp.sym-is"(%v1, %v148) : (i64, !llvm.ptr) -> i1
  scf.if %v149 {
  %v150 = llvm.mlir.addressof @"slarp.f-match" : !llvm.ptr
  %v151 = llvm.load %v150 : !llvm.ptr -> i64
  llvm.store %v151, %v152 : i64, !llvm.ptr
  } else {
  %v153 = llvm.mlir.addressof @".str391" : !llvm.ptr
  %v154 = func.call @"slarp.sym-is"(%v1, %v153) : (i64, !llvm.ptr) -> i1
  scf.if %v154 {
  %v155 = llvm.mlir.addressof @"slarp.f-match-ref" : !llvm.ptr
  %v156 = llvm.load %v155 : !llvm.ptr -> i64
  llvm.store %v156, %v157 : i64, !llvm.ptr
  } else {
  %v158 = llvm.mlir.addressof @".str392" : !llvm.ptr
  %v159 = func.call @"slarp.sym-is"(%v1, %v158) : (i64, !llvm.ptr) -> i1
  scf.if %v159 {
  %v160 = llvm.mlir.addressof @"slarp.f-length" : !llvm.ptr
  %v161 = llvm.load %v160 : !llvm.ptr -> i64
  llvm.store %v161, %v162 : i64, !llvm.ptr
  } else {
  %v163 = llvm.mlir.addressof @".str393" : !llvm.ptr
  %v164 = func.call @"slarp.sym-is"(%v1, %v163) : (i64, !llvm.ptr) -> i1
  scf.if %v164 {
  %v165 = llvm.mlir.addressof @"slarp.f-nth" : !llvm.ptr
  %v166 = llvm.load %v165 : !llvm.ptr -> i64
  llvm.store %v166, %v167 : i64, !llvm.ptr
  } else {
  %v168 = llvm.mlir.addressof @".str394" : !llvm.ptr
  %v169 = func.call @"slarp.sym-is"(%v1, %v168) : (i64, !llvm.ptr) -> i1
  scf.if %v169 {
  %v170 = llvm.mlir.addressof @"slarp.f-push-back" : !llvm.ptr
  %v171 = llvm.load %v170 : !llvm.ptr -> i64
  llvm.store %v171, %v172 : i64, !llvm.ptr
  } else {
  %v173 = llvm.mlir.addressof @".str395" : !llvm.ptr
  %v174 = func.call @"slarp.sym-is"(%v1, %v173) : (i64, !llvm.ptr) -> i1
  scf.if %v174 {
  %v175 = llvm.mlir.addressof @"slarp.f-aset" : !llvm.ptr
  %v176 = llvm.load %v175 : !llvm.ptr -> i64
  llvm.store %v176, %v177 : i64, !llvm.ptr
  } else {
  %v178 = llvm.mlir.addressof @".str396" : !llvm.ptr
  %v179 = func.call @"slarp.sym-is"(%v1, %v178) : (i64, !llvm.ptr) -> i1
  scf.if %v179 {
  %v180 = llvm.mlir.addressof @"slarp.f-aset-ref" : !llvm.ptr
  %v181 = llvm.load %v180 : !llvm.ptr -> i64
  llvm.store %v181, %v182 : i64, !llvm.ptr
  } else {
  %v183 = llvm.mlir.addressof @".str397" : !llvm.ptr
  %v184 = func.call @"slarp.sym-is"(%v1, %v183) : (i64, !llvm.ptr) -> i1
  scf.if %v184 {
  %v185 = llvm.mlir.addressof @"slarp.f-raw" : !llvm.ptr
  %v186 = llvm.load %v185 : !llvm.ptr -> i64
  llvm.store %v186, %v187 : i64, !llvm.ptr
  } else {
  %v188 = llvm.mlir.addressof @".str398" : !llvm.ptr
  %v189 = func.call @"slarp.sym-is"(%v1, %v188) : (i64, !llvm.ptr) -> i1
  scf.if %v189 {
  %v190 = llvm.mlir.addressof @"slarp.f-fn" : !llvm.ptr
  %v191 = llvm.load %v190 : !llvm.ptr -> i64
  llvm.store %v191, %v192 : i64, !llvm.ptr
  } else {
  %v193 = llvm.mlir.addressof @".str399" : !llvm.ptr
  %v194 = func.call @"slarp.sym-is"(%v1, %v193) : (i64, !llvm.ptr) -> i1
  scf.if %v194 {
  %v195 = llvm.mlir.addressof @"slarp.f-true" : !llvm.ptr
  %v196 = llvm.load %v195 : !llvm.ptr -> i64
  llvm.store %v196, %v197 : i64, !llvm.ptr
  } else {
  %v198 = llvm.mlir.addressof @".str400" : !llvm.ptr
  %v199 = func.call @"slarp.sym-is"(%v1, %v198) : (i64, !llvm.ptr) -> i1
  scf.if %v199 {
  %v200 = llvm.mlir.addressof @"slarp.f-false" : !llvm.ptr
  %v201 = llvm.load %v200 : !llvm.ptr -> i64
  llvm.store %v201, %v202 : i64, !llvm.ptr
  } else {
  %v203 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v204 = llvm.getelementptr %v203[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v205 = llvm.load %v204 : !llvm.ptr -> i64
  %v206 = llvm.mlir.addressof @"slarp.g-none" : !llvm.ptr
  %v207 = llvm.load %v206 : !llvm.ptr -> i64
  %v208 = arith.cmpi eq, %v205, %v207 : i64
  llvm.store %v208, %v209 : i1, !llvm.ptr
  scf.if %v208 {
  %v210 = func.call @"slarp.member-type"(%v1) : (i64) -> i64
  %v211 = arith.constant 0 : i64
  %v212 = arith.cmpi ne, %v210, %v211 : i64
  llvm.store %v212, %v209 : i1, !llvm.ptr
  }
  %v213 = llvm.load %v209 : !llvm.ptr -> i1
  scf.if %v213 {
  %v214 = llvm.mlir.addressof @"slarp.sym-owner" : !llvm.ptr
  %v215 = llvm.getelementptr %v214[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v216 = func.call @"slarp.member-type"(%v1) : (i64) -> i64
  llvm.store %v216, %v215 : i64, !llvm.ptr
  %v217 = llvm.mlir.addressof @"slarp.f-member" : !llvm.ptr
  %v218 = llvm.load %v217 : !llvm.ptr -> i64
  llvm.store %v218, %v219 : i64, !llvm.ptr
  } else {
  %v220 = llvm.mlir.addressof @"slarp.f-call" : !llvm.ptr
  %v221 = llvm.load %v220 : !llvm.ptr -> i64
  llvm.store %v221, %v219 : i64, !llvm.ptr
  }
  %v222 = llvm.load %v219 : !llvm.ptr -> i64
  llvm.store %v222, %v202 : i64, !llvm.ptr
  }
  %v223 = llvm.load %v202 : !llvm.ptr -> i64
  llvm.store %v223, %v197 : i64, !llvm.ptr
  }
  %v224 = llvm.load %v197 : !llvm.ptr -> i64
  llvm.store %v224, %v192 : i64, !llvm.ptr
  }
  %v225 = llvm.load %v192 : !llvm.ptr -> i64
  llvm.store %v225, %v187 : i64, !llvm.ptr
  }
  %v226 = llvm.load %v187 : !llvm.ptr -> i64
  llvm.store %v226, %v182 : i64, !llvm.ptr
  }
  %v227 = llvm.load %v182 : !llvm.ptr -> i64
  llvm.store %v227, %v177 : i64, !llvm.ptr
  }
  %v228 = llvm.load %v177 : !llvm.ptr -> i64
  llvm.store %v228, %v172 : i64, !llvm.ptr
  }
  %v229 = llvm.load %v172 : !llvm.ptr -> i64
  llvm.store %v229, %v167 : i64, !llvm.ptr
  }
  %v230 = llvm.load %v167 : !llvm.ptr -> i64
  llvm.store %v230, %v162 : i64, !llvm.ptr
  }
  %v231 = llvm.load %v162 : !llvm.ptr -> i64
  llvm.store %v231, %v157 : i64, !llvm.ptr
  }
  %v232 = llvm.load %v157 : !llvm.ptr -> i64
  llvm.store %v232, %v152 : i64, !llvm.ptr
  }
  %v233 = llvm.load %v152 : !llvm.ptr -> i64
  llvm.store %v233, %v147 : i64, !llvm.ptr
  }
  %v234 = llvm.load %v147 : !llvm.ptr -> i64
  llvm.store %v234, %v142 : i64, !llvm.ptr
  }
  %v235 = llvm.load %v142 : !llvm.ptr -> i64
  llvm.store %v235, %v137 : i64, !llvm.ptr
  }
  %v236 = llvm.load %v137 : !llvm.ptr -> i64
  llvm.store %v236, %v132 : i64, !llvm.ptr
  }
  %v237 = llvm.load %v132 : !llvm.ptr -> i64
  llvm.store %v237, %v127 : i64, !llvm.ptr
  }
  %v238 = llvm.load %v127 : !llvm.ptr -> i64
  llvm.store %v238, %v122 : i64, !llvm.ptr
  }
  %v239 = llvm.load %v122 : !llvm.ptr -> i64
  llvm.store %v239, %v117 : i64, !llvm.ptr
  }
  %v240 = llvm.load %v117 : !llvm.ptr -> i64
  llvm.store %v240, %v82 : i64, !llvm.ptr
  }
  %v241 = llvm.load %v82 : !llvm.ptr -> i64
  llvm.store %v241, %v53 : i64, !llvm.ptr
  }
  %v242 = llvm.load %v53 : !llvm.ptr -> i64
  llvm.store %v242, %v48 : i64, !llvm.ptr
  }
  %v243 = llvm.load %v48 : !llvm.ptr -> i64
  llvm.store %v243, %v37 : i64, !llvm.ptr
  }
  %v244 = llvm.load %v37 : !llvm.ptr -> i64
  llvm.store %v244, %v32 : i64, !llvm.ptr
  }
  %v245 = llvm.load %v32 : !llvm.ptr -> i64
  llvm.store %v245, %v21 : i64, !llvm.ptr
  }
  %v246 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v246, %v16 : i64, !llvm.ptr
  }
  %v247 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v247, %v11 : i64, !llvm.ptr
  }
  %v248 = llvm.load %v11 : !llvm.ptr -> i64
  llvm.store %v248, %v6 : i64, !llvm.ptr
  }
  %v249 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v249 : i64
}
func.func private @"slarp.form-of"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.sym-form" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 0 : i64
  %v6 = arith.cmpi eq, %v4, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @"slarp.sym-form" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = func.call @"slarp.classify"(%v1) : (i64) -> i64
  llvm.store %v9, %v8 : i64, !llvm.ptr
  }
  %v10 = llvm.mlir.addressof @"slarp.sym-form" : !llvm.ptr
  %v11 = llvm.getelementptr %v10[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  func.return %v12 : i64
}
func.func private @"slarp.infer"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.infer-depth" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 1 : i64
  %v5 = arith.addi %v3, %v4 : i64
  %v6 = llvm.mlir.addressof @"slarp.infer-depth" : !llvm.ptr
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.infer-depth" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.max-infer-depth" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi sgt, %v8, %v10 : i64
  scf.if %v11 {
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v13 = llvm.mlir.addressof @".str401" : !llvm.ptr
  func.call @"slarp.die"(%v12, %v13) : (i64, !llvm.ptr) -> ()
  }
  %v14 = func.call @"slarp.infer-node"(%v1) : (i64) -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.infer-depth" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = arith.subi %v17, %v18 : i64
  %v20 = llvm.mlir.addressof @"slarp.infer-depth" : !llvm.ptr
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v15 : !llvm.ptr -> i64
  func.return %v21 : i64
}
func.func private @"slarp.infer-node"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v61 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v68 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.k-int" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  } else {
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  %v12 = llvm.mlir.addressof @"slarp.k-byte" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v11, %v13 : i64
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = llvm.load %v3 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.k-str" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi eq, %v18, %v20 : i64
  scf.if %v21 {
  %v22 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.make-type"(%v23, %v25) : (i64, i64) -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v3 : !llvm.ptr -> i64
  %v29 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = arith.cmpi eq, %v28, %v30 : i64
  scf.if %v31 {
  %v32 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v33 = func.call @"slarp.infer-symbol"(%v1, %v32) : (i64, i64) -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  } else {
  %v35 = llvm.load %v3 : !llvm.ptr -> i64
  %v36 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = arith.cmpi eq, %v35, %v37 : i64
  scf.if %v38 {
  %v39 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v40 = arith.constant 0 : i64
  %v41 = arith.cmpi eq, %v39, %v40 : i64
  scf.if %v41 {
  %v42 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  llvm.store %v43, %v44 : i64, !llvm.ptr
  } else {
  %v45 = func.call @"slarp.infer-list"(%v1) : (i64) -> i64
  llvm.store %v45, %v44 : i64, !llvm.ptr
  }
  %v46 = llvm.load %v44 : !llvm.ptr -> i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  } else {
  %v48 = llvm.load %v3 : !llvm.ptr -> i64
  %v49 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = arith.cmpi eq, %v48, %v50 : i64
  scf.if %v51 {
  %v52 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v53 = func.call @"slarp.infer-array"(%v1, %v52) : (i64, i64) -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  } else {
  %v55 = llvm.load %v3 : !llvm.ptr -> i64
  %v56 = llvm.mlir.addressof @"slarp.k-ref" : !llvm.ptr
  %v57 = llvm.load %v56 : !llvm.ptr -> i64
  %v58 = arith.cmpi eq, %v55, %v57 : i64
  scf.if %v58 {
  %v59 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v60 = func.call @"slarp.infer-ref"(%v1, %v59) : (i64, i64) -> i64
  llvm.store %v60, %v61 : i64, !llvm.ptr
  } else {
  %v62 = llvm.load %v3 : !llvm.ptr -> i64
  %v63 = llvm.mlir.addressof @"slarp.k-copy" : !llvm.ptr
  %v64 = llvm.load %v63 : !llvm.ptr -> i64
  %v65 = arith.cmpi eq, %v62, %v64 : i64
  scf.if %v65 {
  %v66 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v67 = func.call @"slarp.infer-copy"(%v1, %v66) : (i64, i64) -> i64
  llvm.store %v67, %v68 : i64, !llvm.ptr
  } else {
  %v69 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v69, %v68 : i64, !llvm.ptr
  }
  %v70 = llvm.load %v68 : !llvm.ptr -> i64
  llvm.store %v70, %v61 : i64, !llvm.ptr
  }
  %v71 = llvm.load %v61 : !llvm.ptr -> i64
  llvm.store %v71, %v54 : i64, !llvm.ptr
  }
  %v72 = llvm.load %v54 : !llvm.ptr -> i64
  llvm.store %v72, %v47 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v47 : !llvm.ptr -> i64
  llvm.store %v73, %v34 : i64, !llvm.ptr
  }
  %v74 = llvm.load %v34 : !llvm.ptr -> i64
  llvm.store %v74, %v27 : i64, !llvm.ptr
  }
  %v75 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v75, %v17 : i64, !llvm.ptr
  }
  %v76 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v76, %v10 : i64, !llvm.ptr
  }
  %v77 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v77 : i64
}
func.func private @"slarp.infer-symbol"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v55 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.ienv-lookup"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = func.call @"slarp.form-of"(%v2) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = llvm.mlir.addressof @"slarp.f-true" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v11, %v13 : i64
  llvm.store %v14, %v15 : i1, !llvm.ptr
  %v16 = arith.constant 1 : i1
  %v17 = arith.xori %v14, %v16 : i1
  scf.if %v17 {
  %v18 = llvm.load %v10 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.f-false" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi eq, %v18, %v20 : i64
  llvm.store %v21, %v15 : i1, !llvm.ptr
  }
  %v22 = llvm.load %v15 : !llvm.ptr -> i1
  scf.if %v22 {
  %v23 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  } else {
  %v26 = llvm.load %v4 : !llvm.ptr -> i64
  %v27 = arith.constant 0 : i64
  %v28 = arith.cmpi sge, %v26, %v27 : i64
  scf.if %v28 {
  %v29 = llvm.mlir.addressof @"slarp.ienv-term" : !llvm.ptr
  %v30 = llvm.load %v4 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  } else {
  %v34 = llvm.load %v8 : !llvm.ptr -> i64
  %v35 = llvm.mlir.addressof @"slarp.g-var" : !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = arith.cmpi eq, %v34, %v36 : i64
  llvm.store %v37, %v38 : i1, !llvm.ptr
  %v39 = arith.constant 1 : i1
  %v40 = arith.xori %v37, %v39 : i1
  scf.if %v40 {
  %v41 = llvm.load %v8 : !llvm.ptr -> i64
  %v42 = llvm.mlir.addressof @"slarp.g-static" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = arith.cmpi eq, %v41, %v43 : i64
  llvm.store %v44, %v38 : i1, !llvm.ptr
  }
  %v45 = llvm.load %v38 : !llvm.ptr -> i1
  scf.if %v45 {
  %v46 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v47 = llvm.getelementptr %v46[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  llvm.store %v48, %v49 : i64, !llvm.ptr
  } else {
  %v50 = llvm.load %v8 : !llvm.ptr -> i64
  %v51 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  %v53 = arith.cmpi eq, %v50, %v52 : i64
  scf.if %v53 {
  %v54 = func.call @"slarp.fn-ref"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v54, %v55 : i64, !llvm.ptr
  } else {
  %v56 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v57 = llvm.mlir.addressof @".str402" : !llvm.ptr
  func.call @"slarp.ifail-sym"(%v56, %v57, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v58 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v58, %v55 : i64, !llvm.ptr
  }
  %v59 = llvm.load %v55 : !llvm.ptr -> i64
  llvm.store %v59, %v49 : i64, !llvm.ptr
  }
  %v60 = llvm.load %v49 : !llvm.ptr -> i64
  llvm.store %v60, %v33 : i64, !llvm.ptr
  }
  %v61 = llvm.load %v33 : !llvm.ptr -> i64
  llvm.store %v61, %v25 : i64, !llvm.ptr
  }
  %v62 = llvm.load %v25 : !llvm.ptr -> i64
  func.return %v62 : i64
}
func.func private @"slarp.infer-ref"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  %v4 = func.call @"slarp.tm-find"(%v3) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.cmpi eq, %v6, %v8 : i64
  scf.if %v9 {
  %v10 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v11 = llvm.mlir.addressof @".str403" : !llvm.ptr
  func.call @"slarp.ifail"(%v10, %v11) : (i64, !llvm.ptr) -> ()
  }
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.tm-kind-of"(%v12) : (i64) -> i64
  %v14 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  scf.if %v16 {
  %v17 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v18 = llvm.mlir.addressof @".str404" : !llvm.ptr
  func.call @"slarp.ifail"(%v17, %v18) : (i64, !llvm.ptr) -> ()
  }
  %v19 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = llvm.load %v5 : !llvm.ptr -> i64
  %v22 = func.call @"slarp.tm-make"(%v20, %v21) : (i64, i64) -> i64
  func.return %v22 : i64
}
func.func private @"slarp.infer-copy"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.tm-open"(%v5, %v7) : (i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi slt, %v10, %v11 : i64
  scf.if %v12 {
  %v13 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v14 = llvm.mlir.addressof @".str405" : !llvm.ptr
  %v15 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v13, %v14, %v15) : (i64, !llvm.ptr, i64) -> ()
  %v16 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v18, %v17 : i64, !llvm.ptr
  }
  %v19 = llvm.load %v17 : !llvm.ptr -> i64
  func.return %v19 : i64
}
func.func private @"slarp.infer-array"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi eq, %v2, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.new-var"() : () -> i64
  %v8 = func.call @"slarp.new-term"(%v6, %v7) : (i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  func.call @"slarp.record"(%v1, %v10) : (i64, i64) -> ()
  %v11 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  } else {
  %v13 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  scf.while : () -> () {
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = arith.constant 0 : i64
  %v19 = arith.cmpi ne, %v17, %v18 : i64
  scf.condition(%v19)
  } do {
  %v20 = llvm.load %v16 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.infer"(%v20) : (i64) -> i64
  %v22 = llvm.load %v14 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v21, %v22, %v23) : (i64, i64, i64) -> ()
  %v24 = llvm.load %v16 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.next"(%v24) : (i64) -> i64
  llvm.store %v25, %v16 : i64, !llvm.ptr
  scf.yield
  }
  %v26 = llvm.load %v14 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.tm-find"(%v26) : (i64) -> i64
  %v28 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = arith.cmpi eq, %v27, %v29 : i64
  llvm.store %v30, %v31 : i1, !llvm.ptr
  %v32 = arith.constant 1 : i1
  %v33 = arith.xori %v30, %v32 : i1
  scf.if %v33 {
  %v34 = llvm.load %v14 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.tm-find"(%v34) : (i64) -> i64
  %v36 = func.call @"slarp.tm-kind-of"(%v35) : (i64) -> i64
  %v37 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = arith.cmpi eq, %v36, %v38 : i64
  llvm.store %v39, %v31 : i1, !llvm.ptr
  }
  %v40 = llvm.load %v31 : !llvm.ptr -> i1
  scf.if %v40 {
  %v41 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v42 = llvm.mlir.addressof @".str406" : !llvm.ptr
  %v43 = llvm.load %v14 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v41, %v42, %v43) : (i64, !llvm.ptr, i64) -> ()
  }
  %v44 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v45 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  llvm.store %v44, %v45 : i64, !llvm.ptr
  %v46 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = llvm.load %v14 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.tm-make"(%v47, %v48) : (i64, i64) -> i64
  llvm.store %v49, %v12 : i64, !llvm.ptr
  }
  %v50 = llvm.load %v12 : !llvm.ptr -> i64
  func.return %v50 : i64
}
func.func private @"slarp.infer-do"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  scf.while : () -> () {
  %v6 = llvm.load %v2 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi ne, %v6, %v7 : i64
  scf.condition(%v8)
  } do {
  %v9 = llvm.load %v2 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.infer"(%v9) : (i64) -> i64
  llvm.store %v10, %v5 : i64, !llvm.ptr
  %v11 = llvm.load %v2 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.next"(%v11) : (i64) -> i64
  llvm.store %v12, %v2 : i64, !llvm.ptr
  scf.yield
  }
  %v13 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.infer-let"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v63 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = func.call @"slarp.value"(%v2) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v9 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi ne, %v8, %v10 : i64
  llvm.store %v11, %v12 : i1, !llvm.ptr
  %v13 = arith.constant 1 : i1
  %v14 = arith.xori %v11, %v13 : i1
  scf.if %v14 {
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.chain-len"(%v15) : (i64) -> i64
  %v17 = arith.constant 2 : i64
  %v18 = arith.remsi %v16, %v17 : i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi ne, %v18, %v19 : i64
  llvm.store %v20, %v12 : i1, !llvm.ptr
  }
  %v21 = llvm.load %v12 : !llvm.ptr -> i1
  scf.if %v21 {
  %v22 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v23 = llvm.mlir.addressof @".str407" : !llvm.ptr
  func.call @"slarp.ifail"(%v22, %v23) : (i64, !llvm.ptr) -> ()
  %v24 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  } else {
  scf.while : () -> () {
  %v26 = llvm.load %v7 : !llvm.ptr -> i64
  %v27 = arith.constant 0 : i64
  %v28 = arith.cmpi ne, %v26, %v27 : i64
  scf.condition(%v28)
  } do {
  %v29 = llvm.load %v7 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.kind"(%v29) : (i64) -> i64
  %v31 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = arith.cmpi ne, %v30, %v32 : i64
  scf.if %v33 {
  %v34 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v35 = llvm.mlir.addressof @".str408" : !llvm.ptr
  func.call @"slarp.ifail"(%v34, %v35) : (i64, !llvm.ptr) -> ()
  }
  %v36 = llvm.load %v7 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.next"(%v36) : (i64) -> i64
  %v38 = func.call @"slarp.infer"(%v37) : (i64) -> i64
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.tm-find"(%v40) : (i64) -> i64
  %v42 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = arith.cmpi eq, %v41, %v43 : i64
  scf.if %v44 {
  %v45 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v46 = llvm.mlir.addressof @".str409" : !llvm.ptr
  func.call @"slarp.ifail"(%v45, %v46) : (i64, !llvm.ptr) -> ()
  }
  %v47 = llvm.load %v7 : !llvm.ptr -> i64
  %v48 = func.call @"slarp.kind"(%v47) : (i64) -> i64
  %v49 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = arith.cmpi eq, %v48, %v50 : i64
  scf.if %v51 {
  %v52 = llvm.load %v7 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.value"(%v52) : (i64) -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  } else {
  %v55 = arith.constant -1 : i64
  llvm.store %v55, %v54 : i64, !llvm.ptr
  }
  %v56 = llvm.load %v54 : !llvm.ptr -> i64
  %v57 = llvm.load %v39 : !llvm.ptr -> i64
  func.call @"slarp.ienv-push"(%v56, %v57) : (i64, i64) -> ()
  %v58 = llvm.load %v7 : !llvm.ptr -> i64
  %v59 = func.call @"slarp.next"(%v58) : (i64) -> i64
  %v60 = func.call @"slarp.next"(%v59) : (i64) -> i64
  llvm.store %v60, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v61 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v62 = func.call @"slarp.infer"(%v61) : (i64) -> i64
  llvm.store %v62, %v63 : i64, !llvm.ptr
  %v64 = llvm.load %v5 : !llvm.ptr -> i64
  %v65 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  llvm.store %v64, %v65 : i64, !llvm.ptr
  %v66 = llvm.load %v63 : !llvm.ptr -> i64
  llvm.store %v66, %v25 : i64, !llvm.ptr
  }
  %v67 = llvm.load %v25 : !llvm.ptr -> i64
  func.return %v67 : i64
}
func.func private @"slarp.infer-cond"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi eq, %v2, %v3 : i64
  llvm.store %v4, %v5 : i1, !llvm.ptr
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v4, %v6 : i1
  scf.if %v7 {
  %v8 = func.call @"slarp.chain-len"(%v2) : (i64) -> i64
  %v9 = arith.constant 2 : i64
  %v10 = arith.cmpi eq, %v8, %v9 : i64
  llvm.store %v10, %v5 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v5 : !llvm.ptr -> i1
  scf.if %v11 {
  %v12 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v13 = llvm.mlir.addressof @".str410" : !llvm.ptr
  func.call @"slarp.ifail"(%v12, %v13) : (i64, !llvm.ptr) -> ()
  %v14 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  } else {
  %v16 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v17 = arith.constant 0 : i64
  %v18 = arith.cmpi eq, %v16, %v17 : i64
  scf.if %v18 {
  %v19 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  } else {
  %v21 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  %v22 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v21, %v23, %v24) : (i64, i64, i64) -> ()
  %v25 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v26 = func.call @"slarp.infer"(%v25) : (i64) -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  %v28 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v29 = func.call @"slarp.next"(%v28) : (i64) -> i64
  %v30 = func.call @"slarp.infer-cond"(%v1, %v29) : (i64, i64) -> i64
  llvm.store %v30, %v31 : i64, !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = llvm.load %v27 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v32, %v33, %v34) : (i64, i64, i64) -> ()
  %v35 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v35, %v20 : i64, !llvm.ptr
  }
  %v36 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v36, %v15 : i64, !llvm.ptr
  }
  %v37 = llvm.load %v15 : !llvm.ptr -> i64
  func.return %v37 : i64
}
func.func private @"slarp.infer-set"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi ne, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v8 = llvm.mlir.addressof @".str411" : !llvm.ptr
  func.call @"slarp.ifail"(%v7, %v8) : (i64, !llvm.ptr) -> ()
  %v9 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v13 = func.call @"slarp.infer"(%v12) : (i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = func.call @"slarp.value"(%v2) : (i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.ienv-lookup"(%v17) : (i64) -> i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi sge, %v20, %v21 : i64
  scf.if %v22 {
  %v23 = llvm.load %v14 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.ienv-term" : !llvm.ptr
  %v25 = llvm.load %v19 : !llvm.ptr -> i64
  %v26 = llvm.getelementptr %v24[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v23, %v27, %v28) : (i64, i64, i64) -> ()
  } else {
  %v29 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v30 = llvm.load %v16 : !llvm.ptr -> i64
  %v31 = llvm.getelementptr %v29[%v30] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.g-var" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi eq, %v32, %v34 : i64
  scf.if %v35 {
  %v36 = llvm.load %v14 : !llvm.ptr -> i64
  %v37 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v38 = llvm.load %v16 : !llvm.ptr -> i64
  %v39 = llvm.getelementptr %v37[%v38] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v36, %v40, %v41) : (i64, i64, i64) -> ()
  } else {
  %v42 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v43 = llvm.mlir.addressof @".str412" : !llvm.ptr
  %v44 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.ifail-sym"(%v42, %v43, %v44) : (i64, !llvm.ptr, i64) -> ()
  }
  }
  %v45 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  llvm.store %v46, %v11 : i64, !llvm.ptr
  }
  %v47 = llvm.load %v11 : !llvm.ptr -> i64
  func.return %v47 : i64
}
func.func private @"slarp.infer-arith"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v6 = func.call @"slarp.infer"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v8, %v10, %v11) : (i64, i64, i64) -> ()
  %v12 = llvm.load %v7 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v12, %v14, %v15) : (i64, i64, i64) -> ()
  %v16 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  func.return %v17 : i64
}
func.func private @"slarp.check-comparable"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.tm-find"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi eq, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  %v10 = arith.constant 1 : i1
  %v11 = arith.xori %v8, %v10 : i1
  scf.if %v11 {
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = arith.constant 4 : i64
  %v14 = arith.cmpi sge, %v12, %v13 : i64
  llvm.store %v14, %v9 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v9 : !llvm.ptr -> i1
  llvm.store %v15, %v16 : i1, !llvm.ptr
  scf.if %v15 {
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.is-var"(%v17) : (i64) -> i1
  %v19 = arith.constant 1 : i1
  %v20 = arith.xori %v18, %v19 : i1
  llvm.store %v20, %v21 : i1, !llvm.ptr
  scf.if %v20 {
  %v22 = llvm.load %v4 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.tm-kind-of"(%v22) : (i64) -> i64
  %v24 = llvm.mlir.addressof @"slarp.tk-gen" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = arith.cmpi ne, %v23, %v25 : i64
  llvm.store %v26, %v21 : i1, !llvm.ptr
  }
  %v27 = llvm.load %v21 : !llvm.ptr -> i1
  llvm.store %v27, %v16 : i1, !llvm.ptr
  }
  %v28 = llvm.load %v16 : !llvm.ptr -> i1
  scf.if %v28 {
  %v29 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v30 = llvm.mlir.addressof @".str413" : !llvm.ptr
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v29, %v30, %v31) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.infer-compare"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v6 = func.call @"slarp.infer"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.check-comparable"(%v1, %v8) : (i64, i64) -> ()
  %v9 = llvm.load %v7 : !llvm.ptr -> i64
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v9, %v10, %v11) : (i64, i64, i64) -> ()
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.check-comparable"(%v1, %v12) : (i64, i64) -> ()
  %v13 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v14 : i64
}
func.func private @"slarp.infer-offset"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v6 = func.call @"slarp.infer"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.tm-open"(%v8, %v10) : (i64, i64) -> i64
  %v12 = arith.constant 0 : i64
  %v13 = arith.cmpi slt, %v11, %v12 : i64
  scf.if %v13 {
  %v14 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v15 = llvm.mlir.addressof @".str414" : !llvm.ptr
  %v16 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v14, %v15, %v16) : (i64, !llvm.ptr, i64) -> ()
  }
  %v17 = llvm.load %v7 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v17, %v19, %v20) : (i64, i64, i64) -> ()
  %v21 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v21 : i64
}
func.func private @"slarp.pointee"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = func.call @"slarp.tm-open"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi slt, %v6, %v7 : i64
  scf.if %v8 {
  %v9 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  } else {
  %v11 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v11, %v10 : i64, !llvm.ptr
  }
  %v12 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v12 : i64
}
func.func private @"slarp.array-element"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.tm-open"(%v2, %v4) : (i64, i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi slt, %v7, %v8 : i64
  scf.if %v9 {
  %v10 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v11 = llvm.mlir.addressof @".str415" : !llvm.ptr
  func.call @"slarp.ifail-term"(%v10, %v11, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v12 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v14, %v13 : i64, !llvm.ptr
  }
  %v15 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v15 : i64
}
func.func private @"slarp.infer-array-ref"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.tm-open"(%v5, %v7) : (i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi slt, %v10, %v11 : i64
  scf.if %v12 {
  %v13 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v14 = llvm.mlir.addressof @".str416" : !llvm.ptr
  %v15 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v13, %v14, %v15) : (i64, !llvm.ptr, i64) -> ()
  %v16 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = llvm.load %v9 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.array-element"(%v1, %v18) : (i64, i64) -> i64
  llvm.store %v19, %v17 : i64, !llvm.ptr
  }
  %v20 = llvm.load %v17 : !llvm.ptr -> i64
  func.return %v20 : i64
}
func.func private @"slarp.infer-aset"(%v1: i64, %v2: i64, %v3: i1) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v7, %v6 : i64, !llvm.ptr
  }
  %v8 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  scf.if %v3 {
  %v10 = func.call @"slarp.infer-array-ref"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = llvm.load %v9 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.array-element"(%v1, %v12) : (i64, i64) -> i64
  llvm.store %v13, %v11 : i64, !llvm.ptr
  }
  %v14 = llvm.load %v11 : !llvm.ptr -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v17 = func.call @"slarp.infer"(%v16) : (i64) -> i64
  %v18 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v17, %v19, %v20) : (i64, i64, i64) -> ()
  %v21 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v22 = func.call @"slarp.next"(%v21) : (i64) -> i64
  %v23 = func.call @"slarp.infer"(%v22) : (i64) -> i64
  %v24 = llvm.load %v15 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v23, %v24, %v25) : (i64, i64, i64) -> ()
  %v26 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v26 : i64
}
func.func private @"slarp.infer-args"(%v1: i64, %v2: i64, %v3: i64, %v4: i64, %v5: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = arith.constant 0 : i64
  %v7 = arith.cmpi slt, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = arith.constant 1 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = arith.constant 2 : i64
  llvm.store %v10, %v9 : i64, !llvm.ptr
  }
  %v11 = llvm.load %v9 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.iarity"(%v1, %v11) : (i64, i64) -> i1
  scf.if %v12 {
  %v13 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  %v14 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v13, %v3, %v14) : (i64, i64, i64) -> ()
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi sge, %v4, %v15 : i64
  scf.if %v16 {
  %v17 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v18 = func.call @"slarp.infer"(%v17) : (i64) -> i64
  %v19 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v18, %v4, %v19) : (i64, i64, i64) -> ()
  }
  }
  func.return %v5 : i64
}
func.func private @"slarp.infer-construct"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v11 = llvm.getelementptr %v10[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.iarity"(%v1, %v12) : (i64, i64) -> i1
  scf.if %v13 {
  scf.while : () -> () {
  %v14 = llvm.load %v5 : !llvm.ptr -> i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi ne, %v14, %v15 : i64
  scf.condition(%v16)
  } do {
  %v17 = llvm.load %v5 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.infer"(%v17) : (i64) -> i64
  %v19 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v20 = llvm.load %v9 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v18, %v22, %v23) : (i64, i64, i64) -> ()
  %v24 = llvm.load %v5 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.next"(%v24) : (i64) -> i64
  llvm.store %v25, %v5 : i64, !llvm.ptr
  %v26 = llvm.load %v9 : !llvm.ptr -> i64
  %v27 = arith.constant 1 : i64
  %v28 = arith.addi %v26, %v27 : i64
  llvm.store %v28, %v9 : i64, !llvm.ptr
  scf.yield
  }
  }
  func.return %v2 : i64
}
func.func private @"slarp.infer-member"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v52 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v73 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v76 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v80 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v86 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v100 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v109 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v121 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.last-dot"(%v2) : (i64) -> i64
  %v6 = arith.constant 1 : i64
  %v7 = arith.addi %v5, %v6 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = llvm.load %v8 : !llvm.ptr -> i64
  %v13 = arith.addi %v11, %v12 : i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v16 = llvm.getelementptr %v15[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = llvm.load %v8 : !llvm.ptr -> i64
  %v19 = arith.subi %v17, %v18 : i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v14 : !llvm.ptr -> i64
  %v22 = llvm.load %v20 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.find-variant"(%v3, %v21, %v22) : (i64, i64, i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v14 : !llvm.ptr -> i64
  %v26 = llvm.load %v20 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.find-field"(%v3, %v25, %v26) : (i64, i64, i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v20 : !llvm.ptr -> i64
  %v30 = arith.constant 4 : i64
  %v31 = arith.cmpi sgt, %v29, %v30 : i64
  llvm.store %v31, %v32 : i1, !llvm.ptr
  scf.if %v31 {
  %v33 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v34 = llvm.load %v14 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v36 = llvm.mlir.addressof @".str417" : !llvm.ptr
  %v37 = arith.constant 4 : i64
  %v38 = func.call @"slarp.same-bytes"(%v35, %v36, %v37) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v38, %v32 : i1, !llvm.ptr
  }
  %v39 = llvm.load %v32 : !llvm.ptr -> i1
  llvm.store %v39, %v40 : i1, !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i1
  scf.if %v41 {
  %v42 = llvm.load %v14 : !llvm.ptr -> i64
  %v43 = arith.constant 4 : i64
  %v44 = arith.addi %v42, %v43 : i64
  %v45 = llvm.load %v20 : !llvm.ptr -> i64
  %v46 = arith.constant 4 : i64
  %v47 = arith.subi %v45, %v46 : i64
  %v48 = func.call @"slarp.find-field"(%v3, %v44, %v47) : (i64, i64, i64) -> i64
  llvm.store %v48, %v49 : i64, !llvm.ptr
  } else {
  %v50 = arith.constant -1 : i64
  llvm.store %v50, %v49 : i64, !llvm.ptr
  }
  %v51 = llvm.load %v49 : !llvm.ptr -> i64
  llvm.store %v51, %v52 : i64, !llvm.ptr
  %v53 = llvm.load %v40 : !llvm.ptr -> i1
  llvm.store %v53, %v54 : i1, !llvm.ptr
  scf.if %v53 {
  %v55 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v56 = llvm.load %v14 : !llvm.ptr -> i64
  %v57 = llvm.load %v20 : !llvm.ptr -> i64
  %v58 = arith.constant 1 : i64
  %v59 = arith.subi %v57, %v58 : i64
  %v60 = arith.addi %v56, %v59 : i64
  %v61 = llvm.getelementptr %v55[%v60] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v62 = llvm.load %v61 : !llvm.ptr -> i8
  %v63 = arith.constant 33 : i8
  %v64 = arith.cmpi eq, %v62, %v63 : i8
  llvm.store %v64, %v54 : i1, !llvm.ptr
  }
  %v65 = llvm.load %v54 : !llvm.ptr -> i1
  scf.if %v65 {
  %v66 = llvm.load %v14 : !llvm.ptr -> i64
  %v67 = arith.constant 4 : i64
  %v68 = arith.addi %v66, %v67 : i64
  %v69 = llvm.load %v20 : !llvm.ptr -> i64
  %v70 = arith.constant 5 : i64
  %v71 = arith.subi %v69, %v70 : i64
  %v72 = func.call @"slarp.find-field"(%v3, %v68, %v71) : (i64, i64, i64) -> i64
  llvm.store %v72, %v73 : i64, !llvm.ptr
  } else {
  %v74 = arith.constant -1 : i64
  llvm.store %v74, %v73 : i64, !llvm.ptr
  }
  %v75 = llvm.load %v73 : !llvm.ptr -> i64
  llvm.store %v75, %v76 : i64, !llvm.ptr
  %v77 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v78 = llvm.load %v77 : !llvm.ptr -> i64
  %v79 = func.call @"slarp.make-type"(%v78, %v3) : (i64, i64) -> i64
  llvm.store %v79, %v80 : i64, !llvm.ptr
  %v81 = llvm.load %v24 : !llvm.ptr -> i64
  %v82 = arith.constant 0 : i64
  %v83 = arith.cmpi sge, %v81, %v82 : i64
  scf.if %v83 {
  %v84 = llvm.load %v24 : !llvm.ptr -> i64
  %v85 = func.call @"slarp.infer-construct"(%v1, %v3, %v84, %v4) : (i64, i64, i64, i64) -> i64
  llvm.store %v85, %v86 : i64, !llvm.ptr
  } else {
  %v87 = llvm.load %v28 : !llvm.ptr -> i64
  %v88 = arith.constant 0 : i64
  %v89 = arith.cmpi sge, %v87, %v88 : i64
  scf.if %v89 {
  %v90 = llvm.load %v80 : !llvm.ptr -> i64
  %v91 = arith.constant -1 : i64
  %v92 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v93 = llvm.load %v92 : !llvm.ptr -> i64
  %v94 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v95 = llvm.load %v28 : !llvm.ptr -> i64
  %v96 = llvm.getelementptr %v94[%v95] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v97 = llvm.load %v96 : !llvm.ptr -> i64
  %v98 = func.call @"slarp.make-type"(%v93, %v97) : (i64, i64) -> i64
  %v99 = func.call @"slarp.infer-args"(%v1, %v4, %v90, %v91, %v98) : (i64, i64, i64, i64, i64) -> i64
  llvm.store %v99, %v100 : i64, !llvm.ptr
  } else {
  %v101 = llvm.load %v52 : !llvm.ptr -> i64
  %v102 = arith.constant 0 : i64
  %v103 = arith.cmpi sge, %v101, %v102 : i64
  scf.if %v103 {
  %v104 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v105 = llvm.load %v52 : !llvm.ptr -> i64
  %v106 = llvm.getelementptr %v104[%v105] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v107 = llvm.load %v106 : !llvm.ptr -> i64
  %v108 = func.call @"slarp.infer-args"(%v1, %v4, %v3, %v107, %v3) : (i64, i64, i64, i64, i64) -> i64
  llvm.store %v108, %v109 : i64, !llvm.ptr
  } else {
  %v110 = llvm.load %v76 : !llvm.ptr -> i64
  %v111 = arith.constant 0 : i64
  %v112 = arith.cmpi sge, %v110, %v111 : i64
  scf.if %v112 {
  %v113 = llvm.load %v80 : !llvm.ptr -> i64
  %v114 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v115 = llvm.load %v76 : !llvm.ptr -> i64
  %v116 = llvm.getelementptr %v114[%v115] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v117 = llvm.load %v116 : !llvm.ptr -> i64
  %v118 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v119 = llvm.load %v118 : !llvm.ptr -> i64
  %v120 = func.call @"slarp.infer-args"(%v1, %v4, %v113, %v117, %v119) : (i64, i64, i64, i64, i64) -> i64
  llvm.store %v120, %v121 : i64, !llvm.ptr
  } else {
  %v122 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v123 = llvm.mlir.addressof @".str418" : !llvm.ptr
  func.call @"slarp.ifail-sym"(%v122, %v123, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v124 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v124, %v121 : i64, !llvm.ptr
  }
  %v125 = llvm.load %v121 : !llvm.ptr -> i64
  llvm.store %v125, %v109 : i64, !llvm.ptr
  }
  %v126 = llvm.load %v109 : !llvm.ptr -> i64
  llvm.store %v126, %v100 : i64, !llvm.ptr
  }
  %v127 = llvm.load %v100 : !llvm.ptr -> i64
  llvm.store %v127, %v86 : i64, !llvm.ptr
  }
  %v128 = llvm.load %v86 : !llvm.ptr -> i64
  func.return %v128 : i64
}
func.func private @"slarp.case-variant"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v43 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant -1 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v6 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi eq, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v11 = func.call @"slarp.kind"(%v10) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v11, %v13 : i64
  llvm.store %v14, %v9 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v9 : !llvm.ptr -> i1
  scf.if %v15 {
  %v16 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v17 = func.call @"slarp.value"(%v16) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.last-dot"(%v19) : (i64) -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.addi %v20, %v21 : i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.load %v18 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.member-type"(%v24) : (i64) -> i64
  %v26 = arith.cmpi eq, %v25, %v2 : i64
  scf.if %v26 {
  %v27 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v28 = llvm.load %v18 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v27[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = llvm.load %v23 : !llvm.ptr -> i64
  %v32 = arith.addi %v30, %v31 : i64
  %v33 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v34 = llvm.load %v18 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = llvm.load %v23 : !llvm.ptr -> i64
  %v38 = arith.subi %v36, %v37 : i64
  %v39 = func.call @"slarp.find-variant"(%v2, %v32, %v38) : (i64, i64, i64) -> i64
  llvm.store %v39, %v4 : i64, !llvm.ptr
  }
  }
  %v40 = llvm.load %v4 : !llvm.ptr -> i64
  %v41 = arith.constant 0 : i64
  %v42 = arith.cmpi sge, %v40, %v41 : i64
  llvm.store %v42, %v43 : i1, !llvm.ptr
  scf.if %v42 {
  %v44 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v45 = func.call @"slarp.next"(%v44) : (i64) -> i64
  %v46 = func.call @"slarp.chain-len"(%v45) : (i64) -> i64
  %v47 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v48 = llvm.load %v4 : !llvm.ptr -> i64
  %v49 = llvm.getelementptr %v47[%v48] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = arith.cmpi eq, %v46, %v50 : i64
  llvm.store %v51, %v43 : i1, !llvm.ptr
  }
  %v52 = llvm.load %v43 : !llvm.ptr -> i1
  scf.if %v52 {
  %v53 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  } else {
  %v55 = arith.constant -1 : i64
  llvm.store %v55, %v54 : i64, !llvm.ptr
  }
  %v56 = llvm.load %v54 : !llvm.ptr -> i64
  func.return %v56 : i64
}
func.func private @"slarp.bind-case"(%v1: i64, %v2: i64, %v3: i1) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v53 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v66 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v74 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @".str419" : !llvm.ptr
  %v5 = func.call @"slarp.node-is"(%v1, %v4) : (i64, !llvm.ptr) -> i1
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v5, %v6 : i1
  scf.if %v7 {
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi sge, %v2, %v8 : i64
  scf.if %v9 {
  %v10 = func.call @"slarp.case-variant"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = arith.constant -1 : i64
  llvm.store %v12, %v11 : i64, !llvm.ptr
  }
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v16 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = arith.cmpi eq, %v15, %v17 : i64
  scf.if %v18 {
  %v19 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v20 = func.call @"slarp.next"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = arith.constant 0 : i64
  llvm.store %v22, %v21 : i64, !llvm.ptr
  }
  %v23 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v14 : !llvm.ptr -> i64
  %v26 = arith.constant 0 : i64
  %v27 = arith.cmpi sge, %v25, %v26 : i64
  scf.if %v27 {
  %v28 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v29 = llvm.load %v14 : !llvm.ptr -> i64
  %v30 = llvm.getelementptr %v28[%v29] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v31, %v32 : i64, !llvm.ptr
  } else {
  %v33 = arith.constant -1 : i64
  llvm.store %v33, %v32 : i64, !llvm.ptr
  }
  %v34 = llvm.load %v32 : !llvm.ptr -> i64
  llvm.store %v34, %v35 : i64, !llvm.ptr
  %v36 = llvm.load %v14 : !llvm.ptr -> i64
  %v37 = arith.constant 0 : i64
  %v38 = arith.cmpi slt, %v36, %v37 : i64
  llvm.store %v38, %v39 : i1, !llvm.ptr
  scf.if %v38 {
  %v40 = arith.constant 0 : i64
  %v41 = arith.cmpi sge, %v2, %v40 : i64
  llvm.store %v41, %v39 : i1, !llvm.ptr
  }
  %v42 = llvm.load %v39 : !llvm.ptr -> i1
  scf.if %v42 {
  %v43 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v44 = llvm.mlir.addressof @".str420" : !llvm.ptr
  func.call @"slarp.ifail-term"(%v43, %v44, %v2) : (i64, !llvm.ptr, i64) -> ()
  }
  scf.while : () -> () {
  %v45 = llvm.load %v24 : !llvm.ptr -> i64
  %v46 = arith.constant 0 : i64
  %v47 = arith.cmpi ne, %v45, %v46 : i64
  scf.condition(%v47)
  } do {
  %v48 = llvm.load %v24 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.kind"(%v48) : (i64) -> i64
  %v50 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v51 = llvm.load %v50 : !llvm.ptr -> i64
  %v52 = arith.cmpi eq, %v49, %v51 : i64
  llvm.store %v52, %v53 : i1, !llvm.ptr
  scf.if %v52 {
  %v54 = llvm.load %v24 : !llvm.ptr -> i64
  %v55 = llvm.mlir.addressof @".str421" : !llvm.ptr
  %v56 = func.call @"slarp.node-is"(%v54, %v55) : (i64, !llvm.ptr) -> i1
  %v57 = arith.constant 1 : i1
  %v58 = arith.xori %v56, %v57 : i1
  llvm.store %v58, %v53 : i1, !llvm.ptr
  }
  %v59 = llvm.load %v53 : !llvm.ptr -> i1
  scf.if %v59 {
  %v60 = llvm.load %v24 : !llvm.ptr -> i64
  %v61 = func.call @"slarp.value"(%v60) : (i64) -> i64
  %v62 = llvm.load %v35 : !llvm.ptr -> i64
  %v63 = arith.constant 0 : i64
  %v64 = arith.cmpi slt, %v62, %v63 : i64
  scf.if %v64 {
  %v65 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v65, %v66 : i64, !llvm.ptr
  } else {
  scf.if %v3 {
  %v67 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v68 = llvm.load %v67 : !llvm.ptr -> i64
  %v69 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v70 = llvm.load %v35 : !llvm.ptr -> i64
  %v71 = llvm.getelementptr %v69[%v70] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v72 = llvm.load %v71 : !llvm.ptr -> i64
  %v73 = func.call @"slarp.make-type"(%v68, %v72) : (i64, i64) -> i64
  llvm.store %v73, %v74 : i64, !llvm.ptr
  } else {
  %v75 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v76 = llvm.load %v35 : !llvm.ptr -> i64
  %v77 = llvm.getelementptr %v75[%v76] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v78 = llvm.load %v77 : !llvm.ptr -> i64
  llvm.store %v78, %v74 : i64, !llvm.ptr
  }
  %v79 = llvm.load %v74 : !llvm.ptr -> i64
  llvm.store %v79, %v66 : i64, !llvm.ptr
  }
  %v80 = llvm.load %v66 : !llvm.ptr -> i64
  func.call @"slarp.ienv-push"(%v61, %v80) : (i64, i64) -> ()
  }
  %v81 = llvm.load %v35 : !llvm.ptr -> i64
  %v82 = arith.constant 0 : i64
  %v83 = arith.cmpi sge, %v81, %v82 : i64
  scf.if %v83 {
  %v84 = llvm.load %v35 : !llvm.ptr -> i64
  %v85 = arith.constant 1 : i64
  %v86 = arith.addi %v84, %v85 : i64
  llvm.store %v86, %v35 : i64, !llvm.ptr
  }
  %v87 = llvm.load %v24 : !llvm.ptr -> i64
  %v88 = func.call @"slarp.next"(%v87) : (i64) -> i64
  llvm.store %v88, %v24 : i64, !llvm.ptr
  scf.yield
  }
  }
  func.return
}
func.func private @"slarp.infer-cases"(%v1: i64, %v2: i64, %v3: i64, %v4: i1) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v5 = arith.constant 0 : i64
  %v6 = arith.cmpi eq, %v2, %v5 : i64
  llvm.store %v6, %v7 : i1, !llvm.ptr
  %v8 = arith.constant 1 : i1
  %v9 = arith.xori %v6, %v8 : i1
  scf.if %v9 {
  %v10 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi eq, %v10, %v11 : i64
  llvm.store %v12, %v7 : i1, !llvm.ptr
  }
  %v13 = llvm.load %v7 : !llvm.ptr -> i1
  scf.if %v13 {
  %v14 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v15 = llvm.mlir.addressof @".str422" : !llvm.ptr
  func.call @"slarp.ifail"(%v14, %v15) : (i64, !llvm.ptr) -> ()
  %v16 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v22 = func.call @"slarp.next"(%v21) : (i64) -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  func.call @"slarp.bind-case"(%v2, %v3, %v4) : (i64, i64, i1) -> ()
  %v24 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v25 = func.call @"slarp.infer"(%v24) : (i64) -> i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = llvm.load %v20 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v23 : !llvm.ptr -> i64
  %v30 = arith.constant 0 : i64
  %v31 = arith.cmpi ne, %v29, %v30 : i64
  llvm.store %v31, %v32 : i1, !llvm.ptr
  scf.if %v31 {
  %v33 = llvm.mlir.addressof @".str423" : !llvm.ptr
  %v34 = func.call @"slarp.node-is"(%v2, %v33) : (i64, !llvm.ptr) -> i1
  %v35 = arith.constant 1 : i1
  %v36 = arith.xori %v34, %v35 : i1
  llvm.store %v36, %v32 : i1, !llvm.ptr
  }
  %v37 = llvm.load %v32 : !llvm.ptr -> i1
  scf.if %v37 {
  %v38 = llvm.load %v23 : !llvm.ptr -> i64
  %v39 = func.call @"slarp.infer-cases"(%v1, %v38, %v3, %v4) : (i64, i64, i64, i1) -> i64
  %v40 = llvm.load %v26 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v39, %v40, %v41) : (i64, i64, i64) -> ()
  }
  %v42 = llvm.load %v26 : !llvm.ptr -> i64
  llvm.store %v42, %v17 : i64, !llvm.ptr
  }
  %v43 = llvm.load %v17 : !llvm.ptr -> i64
  func.return %v43 : i64
}
func.func private @"slarp.match-type"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v62 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v2, %v4 : i64, !llvm.ptr
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  scf.while : () -> () {
  %v7 = func.call @"slarp.tm-find"(%v3) : (i64) -> i64
  %v8 = func.call @"slarp.is-var"(%v7) : (i64) -> i1
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.load %v4 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi ne, %v10, %v11 : i64
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi eq, %v14, %v15 : i64
  llvm.store %v16, %v13 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v13 : !llvm.ptr -> i1
  llvm.store %v17, %v9 : i1, !llvm.ptr
  }
  %v18 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v18)
  } do {
  %v19 = llvm.load %v4 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.kind"(%v19) : (i64) -> i64
  %v21 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = arith.cmpi eq, %v20, %v22 : i64
  llvm.store %v23, %v24 : i1, !llvm.ptr
  scf.if %v23 {
  %v25 = llvm.load %v4 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.value"(%v25) : (i64) -> i64
  %v27 = func.call @"slarp.kind"(%v26) : (i64) -> i64
  %v28 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = arith.cmpi eq, %v27, %v29 : i64
  llvm.store %v30, %v24 : i1, !llvm.ptr
  }
  %v31 = llvm.load %v24 : !llvm.ptr -> i1
  scf.if %v31 {
  %v32 = llvm.load %v4 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.value"(%v32) : (i64) -> i64
  %v34 = func.call @"slarp.value"(%v33) : (i64) -> i64
  %v35 = func.call @"slarp.member-type"(%v34) : (i64) -> i64
  llvm.store %v35, %v6 : i64, !llvm.ptr
  }
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.next"(%v36) : (i64) -> i64
  %v38 = func.call @"slarp.next"(%v37) : (i64) -> i64
  llvm.store %v38, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v39 = llvm.load %v6 : !llvm.ptr -> i64
  %v40 = arith.constant 0 : i64
  %v41 = arith.cmpi ne, %v39, %v40 : i64
  scf.if %v41 {
  %v42 = llvm.load %v6 : !llvm.ptr -> i64
  %v43 = func.call @"slarp.unify"(%v3, %v42) : (i64, i64) -> i1
  }
  %v44 = func.call @"slarp.tm-find"(%v3) : (i64) -> i64
  llvm.store %v44, %v45 : i64, !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.is-var"(%v46) : (i64) -> i1
  scf.if %v47 {
  %v48 = arith.constant -1 : i64
  llvm.store %v48, %v49 : i64, !llvm.ptr
  } else {
  %v50 = llvm.load %v45 : !llvm.ptr -> i64
  %v51 = llvm.mlir.addressof @"slarp.max-types" : !llvm.ptr
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  %v53 = arith.cmpi slt, %v50, %v52 : i64
  llvm.store %v53, %v54 : i1, !llvm.ptr
  scf.if %v53 {
  %v55 = llvm.load %v45 : !llvm.ptr -> i64
  %v56 = func.call @"slarp.ty-kind"(%v55) : (i64) -> i64
  %v57 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v58 = llvm.load %v57 : !llvm.ptr -> i64
  %v59 = arith.cmpi eq, %v56, %v58 : i64
  llvm.store %v59, %v54 : i1, !llvm.ptr
  }
  %v60 = llvm.load %v54 : !llvm.ptr -> i1
  scf.if %v60 {
  %v61 = llvm.load %v45 : !llvm.ptr -> i64
  llvm.store %v61, %v62 : i64, !llvm.ptr
  } else {
  %v63 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v64 = llvm.mlir.addressof @".str424" : !llvm.ptr
  %v65 = llvm.load %v45 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v63, %v64, %v65) : (i64, !llvm.ptr, i64) -> ()
  %v66 = arith.constant -1 : i64
  llvm.store %v66, %v62 : i64, !llvm.ptr
  }
  %v67 = llvm.load %v62 : !llvm.ptr -> i64
  llvm.store %v67, %v49 : i64, !llvm.ptr
  }
  %v68 = llvm.load %v49 : !llvm.ptr -> i64
  func.return %v68 : i64
}
func.func private @"slarp.infer-match"(%v1: i64, %v2: i64, %v3: i1) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v50 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  scf.if %v5 {
  %v6 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v7 = llvm.mlir.addressof @".str425" : !llvm.ptr
  func.call @"slarp.ifail"(%v6, %v7) : (i64, !llvm.ptr) -> ()
  %v8 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = func.call @"slarp.infer"(%v2) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  scf.if %v3 {
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.tm-open"(%v12, %v14) : (i64, i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.load %v11 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.tm-find"(%v17) : (i64) -> i64
  llvm.store %v18, %v16 : i64, !llvm.ptr
  }
  %v19 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.constant 0 : i64
  %v23 = arith.cmpi slt, %v21, %v22 : i64
  scf.if %v23 {
  %v24 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v25 = llvm.mlir.addressof @".str426" : !llvm.ptr
  %v26 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v24, %v25, %v26) : (i64, !llvm.ptr, i64) -> ()
  %v27 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  } else {
  %v29 = arith.constant 1 : i1
  %v30 = arith.xori %v3, %v29 : i1
  llvm.store %v30, %v31 : i1, !llvm.ptr
  scf.if %v30 {
  %v32 = llvm.load %v20 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.tm-kind-of"(%v32) : (i64) -> i64
  %v34 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  %v36 = arith.cmpi eq, %v33, %v35 : i64
  llvm.store %v36, %v31 : i1, !llvm.ptr
  }
  %v37 = llvm.load %v31 : !llvm.ptr -> i1
  scf.if %v37 {
  %v38 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v39 = llvm.mlir.addressof @".str427" : !llvm.ptr
  %v40 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.ifail-term"(%v38, %v39, %v40) : (i64, !llvm.ptr, i64) -> ()
  %v41 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  } else {
  %v43 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v44 = llvm.load %v20 : !llvm.ptr -> i64
  %v45 = func.call @"slarp.match-type"(%v1, %v43, %v44) : (i64, i64, i64) -> i64
  llvm.store %v45, %v46 : i64, !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = arith.constant 0 : i64
  %v49 = arith.cmpi sge, %v47, %v48 : i64
  llvm.store %v49, %v50 : i1, !llvm.ptr
  scf.if %v49 {
  %v51 = llvm.mlir.addressof @"slarp.defer-errors" : !llvm.ptr
  %v52 = llvm.load %v51 : !llvm.ptr -> i1
  %v53 = arith.constant 1 : i1
  %v54 = arith.xori %v52, %v53 : i1
  llvm.store %v54, %v50 : i1, !llvm.ptr
  }
  %v55 = llvm.load %v50 : !llvm.ptr -> i1
  scf.if %v55 {
  %v56 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v57 = llvm.load %v46 : !llvm.ptr -> i64
  func.call @"slarp.check-exhaustive"(%v1, %v56, %v57) : (i64, i64, i64) -> ()
  }
  %v58 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v59 = llvm.load %v46 : !llvm.ptr -> i64
  %v60 = func.call @"slarp.infer-cases"(%v1, %v58, %v59, %v3) : (i64, i64, i64, i1) -> i64
  llvm.store %v60, %v42 : i64, !llvm.ptr
  }
  %v61 = llvm.load %v42 : !llvm.ptr -> i64
  llvm.store %v61, %v28 : i64, !llvm.ptr
  }
  %v62 = llvm.load %v28 : !llvm.ptr -> i64
  llvm.store %v62, %v9 : i64, !llvm.ptr
  }
  %v63 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v63 : i64
}
func.func private @"slarp.infer-fn"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v51 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = func.call @"slarp.value"(%v2) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = func.call @"slarp.kind"(%v2) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi ne, %v11, %v13 : i64
  scf.if %v14 {
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v16 = llvm.mlir.addressof @".str428" : !llvm.ptr
  func.call @"slarp.ifail"(%v15, %v16) : (i64, !llvm.ptr) -> ()
  %v17 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  scf.while : () -> () {
  %v19 = llvm.load %v10 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi ne, %v19, %v20 : i64
  scf.condition(%v21)
  } do {
  %v22 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.load %v10 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.kind"(%v24) : (i64) -> i64
  %v26 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.cmpi ne, %v25, %v27 : i64
  scf.if %v28 {
  %v29 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v30 = llvm.mlir.addressof @".str429" : !llvm.ptr
  func.call @"slarp.ifail"(%v29, %v30) : (i64, !llvm.ptr) -> ()
  }
  %v31 = llvm.load %v23 : !llvm.ptr -> i64
  func.call @"slarp.ts-push"(%v31) : (i64) -> ()
  %v32 = llvm.load %v10 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.kind"(%v32) : (i64) -> i64
  %v34 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  %v36 = arith.cmpi eq, %v33, %v35 : i64
  scf.if %v36 {
  %v37 = llvm.load %v10 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.value"(%v37) : (i64) -> i64
  llvm.store %v38, %v39 : i64, !llvm.ptr
  } else {
  %v40 = arith.constant -1 : i64
  llvm.store %v40, %v39 : i64, !llvm.ptr
  }
  %v41 = llvm.load %v39 : !llvm.ptr -> i64
  %v42 = llvm.load %v23 : !llvm.ptr -> i64
  func.call @"slarp.ienv-push"(%v41, %v42) : (i64, i64) -> ()
  %v43 = llvm.load %v10 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.next"(%v43) : (i64) -> i64
  llvm.store %v44, %v10 : i64, !llvm.ptr
  scf.yield
  }
  %v45 = func.call @"slarp.next"(%v2) : (i64) -> i64
  %v46 = func.call @"slarp.infer"(%v45) : (i64) -> i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  %v48 = llvm.load %v8 : !llvm.ptr -> i64
  %v49 = llvm.load %v47 : !llvm.ptr -> i64
  %v50 = func.call @"slarp.tm-make-fn"(%v48, %v49) : (i64, i64) -> i64
  llvm.store %v50, %v51 : i64, !llvm.ptr
  %v52 = llvm.load %v5 : !llvm.ptr -> i64
  %v53 = llvm.mlir.addressof @"slarp.ienv-count" : !llvm.ptr
  llvm.store %v52, %v53 : i64, !llvm.ptr
  %v54 = llvm.load %v51 : !llvm.ptr -> i64
  func.call @"slarp.record"(%v1, %v54) : (i64, i64) -> ()
  %v55 = llvm.load %v51 : !llvm.ptr -> i64
  llvm.store %v55, %v18 : i64, !llvm.ptr
  }
  %v56 = llvm.load %v18 : !llvm.ptr -> i64
  func.return %v56 : i64
}
func.func private @"slarp.infer-apply"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.tm-find"(%v2) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.ts-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  llvm.store %v3, %v9 : i64, !llvm.ptr
  %v10 = arith.constant 0 : i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.is-var"(%v12) : (i64) -> i1
  scf.if %v13 {
  scf.while : () -> () {
  %v14 = llvm.load %v9 : !llvm.ptr -> i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi ne, %v14, %v15 : i64
  scf.condition(%v16)
  } do {
  %v17 = llvm.load %v9 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.infer"(%v17) : (i64) -> i64
  func.call @"slarp.ts-push"(%v18) : (i64) -> ()
  %v19 = llvm.load %v9 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.next"(%v19) : (i64) -> i64
  llvm.store %v20, %v9 : i64, !llvm.ptr
  scf.yield
  }
  %v21 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = llvm.load %v8 : !llvm.ptr -> i64
  %v24 = llvm.load %v22 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.tm-make-fn"(%v23, %v24) : (i64, i64) -> i64
  %v26 = llvm.load %v5 : !llvm.ptr -> i64
  %v27 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v25, %v26, %v27) : (i64, i64, i64) -> ()
  %v28 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v28, %v29 : i64, !llvm.ptr
  } else {
  %v30 = llvm.load %v5 : !llvm.ptr -> i64
  %v31 = func.call @"slarp.tm-kind-of"(%v30) : (i64) -> i64
  %v32 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = arith.cmpi ne, %v31, %v33 : i64
  scf.if %v34 {
  %v35 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v36 = llvm.mlir.addressof @".str430" : !llvm.ptr
  func.call @"slarp.ifail"(%v35, %v36) : (i64, !llvm.ptr) -> ()
  %v37 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v37, %v38 : i64, !llvm.ptr
  } else {
  %v39 = llvm.load %v5 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.tm-params"(%v39) : (i64) -> i64
  %v41 = func.call @"slarp.iarity"(%v1, %v40) : (i64, i64) -> i1
  %v42 = arith.constant 1 : i1
  %v43 = arith.xori %v41, %v42 : i1
  scf.if %v43 {
  %v44 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v44, %v45 : i64, !llvm.ptr
  } else {
  scf.while : () -> () {
  %v46 = llvm.load %v9 : !llvm.ptr -> i64
  %v47 = arith.constant 0 : i64
  %v48 = arith.cmpi ne, %v46, %v47 : i64
  scf.condition(%v48)
  } do {
  %v49 = llvm.load %v9 : !llvm.ptr -> i64
  %v50 = func.call @"slarp.infer"(%v49) : (i64) -> i64
  %v51 = llvm.load %v5 : !llvm.ptr -> i64
  %v52 = llvm.load %v11 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.tm-param"(%v51, %v52) : (i64, i64) -> i64
  %v54 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-term"(%v50, %v53, %v54) : (i64, i64, i64) -> ()
  %v55 = llvm.load %v9 : !llvm.ptr -> i64
  %v56 = func.call @"slarp.next"(%v55) : (i64) -> i64
  llvm.store %v56, %v9 : i64, !llvm.ptr
  %v57 = llvm.load %v11 : !llvm.ptr -> i64
  %v58 = arith.constant 1 : i64
  %v59 = arith.addi %v57, %v58 : i64
  llvm.store %v59, %v11 : i64, !llvm.ptr
  scf.yield
  }
  %v60 = llvm.load %v5 : !llvm.ptr -> i64
  %v61 = func.call @"slarp.tm-arg"(%v60) : (i64) -> i64
  llvm.store %v61, %v45 : i64, !llvm.ptr
  }
  %v62 = llvm.load %v45 : !llvm.ptr -> i64
  llvm.store %v62, %v38 : i64, !llvm.ptr
  }
  %v63 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v63, %v29 : i64, !llvm.ptr
  }
  %v64 = llvm.load %v29 : !llvm.ptr -> i64
  func.return %v64 : i64
}
func.func private @"slarp.callee"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.tm-find"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.tm-kind-of"(%v4) : (i64) -> i64
  %v6 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi eq, %v5, %v7 : i64
  scf.if %v8 {
  %v9 = llvm.load %v3 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.tm-arg"(%v9) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v12, %v11 : i64, !llvm.ptr
  }
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.infer-call"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.ienv-lookup"(%v2) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi sge, %v6, %v7 : i64
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @"slarp.ienv-term" : !llvm.ptr
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v9[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.callee"(%v12) : (i64) -> i64
  %v14 = func.call @"slarp.infer-apply"(%v1, %v13, %v3) : (i64, i64, i64) -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  } else {
  %v16 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v17 = llvm.getelementptr %v16[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi eq, %v18, %v20 : i64
  scf.if %v21 {
  %v22 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v23 = func.call @"slarp.fn-ref"(%v22, %v2) : (i64, i64) -> i64
  %v24 = func.call @"slarp.infer-apply"(%v1, %v23, %v3) : (i64, i64, i64) -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  } else {
  %v26 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v27 = llvm.mlir.addressof @".str431" : !llvm.ptr
  func.call @"slarp.ifail-sym"(%v26, %v27, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v28 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v28, %v25 : i64, !llvm.ptr
  }
  %v29 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v29, %v15 : i64, !llvm.ptr
  }
  %v30 = llvm.load %v15 : !llvm.ptr -> i64
  func.return %v30 : i64
}
func.func private @"slarp.infer-form"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v52 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v60 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v65 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v70 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v74 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v82 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v94 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v99 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v114 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v124 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v129 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v134 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v144 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v154 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v159 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v165 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v170 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v179 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v184 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v190 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v196 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v202 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v209 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v214 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v224 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v229 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v232 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v238 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v244 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v250 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v258 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v263 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 10 : i64
  %v8 = arith.cmpi slt, %v4, %v7 : i64
  scf.if %v8 {
  %v9 = arith.constant -1 : i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  } else {
  %v11 = arith.constant 20 : i64
  %v12 = arith.cmpi slt, %v4, %v11 : i64
  scf.if %v12 {
  %v13 = arith.constant 1 : i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  } else {
  %v15 = arith.constant 40 : i64
  %v16 = arith.cmpi slt, %v4, %v15 : i64
  scf.if %v16 {
  %v17 = arith.constant 2 : i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  %v19 = arith.constant 3 : i64
  llvm.store %v19, %v18 : i64, !llvm.ptr
  }
  %v20 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v20, %v14 : i64, !llvm.ptr
  }
  %v21 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v21, %v10 : i64, !llvm.ptr
  }
  %v22 = llvm.load %v10 : !llvm.ptr -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.constant 0 : i64
  %v26 = arith.cmpi sge, %v24, %v25 : i64
  llvm.store %v26, %v27 : i1, !llvm.ptr
  scf.if %v26 {
  %v28 = func.call @"slarp.chain-len"(%v3) : (i64) -> i64
  %v29 = llvm.load %v23 : !llvm.ptr -> i64
  %v30 = arith.cmpi ne, %v28, %v29 : i64
  llvm.store %v30, %v27 : i1, !llvm.ptr
  }
  %v31 = llvm.load %v27 : !llvm.ptr -> i1
  scf.if %v31 {
  %v32 = llvm.load %v6 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @".str432" : !llvm.ptr
  func.call @"slarp.ifail-sym"(%v32, %v33, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v34 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v34, %v35 : i64, !llvm.ptr
  } else {
  %v36 = llvm.mlir.addressof @"slarp.f-call" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = arith.cmpi eq, %v4, %v37 : i64
  llvm.store %v38, %v39 : i1, !llvm.ptr
  %v40 = arith.constant 1 : i1
  %v41 = arith.xori %v38, %v40 : i1
  scf.if %v41 {
  %v42 = llvm.mlir.addressof @"slarp.f-member" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = arith.cmpi eq, %v4, %v43 : i64
  llvm.store %v44, %v45 : i1, !llvm.ptr
  scf.if %v44 {
  %v46 = func.call @"slarp.ienv-lookup"(%v2) : (i64) -> i64
  %v47 = arith.constant 0 : i64
  %v48 = arith.cmpi sge, %v46, %v47 : i64
  llvm.store %v48, %v45 : i1, !llvm.ptr
  }
  %v49 = llvm.load %v45 : !llvm.ptr -> i1
  llvm.store %v49, %v39 : i1, !llvm.ptr
  }
  %v50 = llvm.load %v39 : !llvm.ptr -> i1
  scf.if %v50 {
  %v51 = func.call @"slarp.infer-call"(%v1, %v2, %v3) : (i64, i64, i64) -> i64
  llvm.store %v51, %v52 : i64, !llvm.ptr
  } else {
  %v53 = llvm.mlir.addressof @"slarp.f-member" : !llvm.ptr
  %v54 = llvm.load %v53 : !llvm.ptr -> i64
  %v55 = arith.cmpi eq, %v4, %v54 : i64
  scf.if %v55 {
  %v56 = llvm.mlir.addressof @"slarp.sym-owner" : !llvm.ptr
  %v57 = llvm.getelementptr %v56[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v58 = llvm.load %v57 : !llvm.ptr -> i64
  %v59 = func.call @"slarp.infer-member"(%v1, %v2, %v58, %v3) : (i64, i64, i64, i64) -> i64
  llvm.store %v59, %v60 : i64, !llvm.ptr
  } else {
  %v61 = llvm.mlir.addressof @"slarp.f-do" : !llvm.ptr
  %v62 = llvm.load %v61 : !llvm.ptr -> i64
  %v63 = arith.cmpi eq, %v4, %v62 : i64
  scf.if %v63 {
  %v64 = func.call @"slarp.infer-do"(%v3) : (i64) -> i64
  llvm.store %v64, %v65 : i64, !llvm.ptr
  } else {
  %v66 = llvm.mlir.addressof @"slarp.f-let" : !llvm.ptr
  %v67 = llvm.load %v66 : !llvm.ptr -> i64
  %v68 = arith.cmpi eq, %v4, %v67 : i64
  scf.if %v68 {
  %v69 = func.call @"slarp.infer-let"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v69, %v70 : i64, !llvm.ptr
  } else {
  %v71 = llvm.mlir.addressof @"slarp.f-if" : !llvm.ptr
  %v72 = llvm.load %v71 : !llvm.ptr -> i64
  %v73 = arith.cmpi eq, %v4, %v72 : i64
  llvm.store %v73, %v74 : i1, !llvm.ptr
  %v75 = arith.constant 1 : i1
  %v76 = arith.xori %v73, %v75 : i1
  scf.if %v76 {
  %v77 = llvm.mlir.addressof @"slarp.f-cond" : !llvm.ptr
  %v78 = llvm.load %v77 : !llvm.ptr -> i64
  %v79 = arith.cmpi eq, %v4, %v78 : i64
  llvm.store %v79, %v74 : i1, !llvm.ptr
  }
  %v80 = llvm.load %v74 : !llvm.ptr -> i1
  scf.if %v80 {
  %v81 = func.call @"slarp.infer-cond"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v81, %v82 : i64, !llvm.ptr
  } else {
  %v83 = llvm.mlir.addressof @"slarp.f-loop" : !llvm.ptr
  %v84 = llvm.load %v83 : !llvm.ptr -> i64
  %v85 = arith.cmpi eq, %v4, %v84 : i64
  scf.if %v85 {
  %v86 = func.call @"slarp.infer"(%v3) : (i64) -> i64
  %v87 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v88 = llvm.load %v87 : !llvm.ptr -> i64
  %v89 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v86, %v88, %v89) : (i64, i64, i64) -> ()
  %v90 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v91 = func.call @"slarp.infer"(%v90) : (i64) -> i64
  %v92 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v93 = llvm.load %v92 : !llvm.ptr -> i64
  llvm.store %v93, %v94 : i64, !llvm.ptr
  } else {
  %v95 = llvm.mlir.addressof @"slarp.f-set" : !llvm.ptr
  %v96 = llvm.load %v95 : !llvm.ptr -> i64
  %v97 = arith.cmpi eq, %v4, %v96 : i64
  scf.if %v97 {
  %v98 = func.call @"slarp.infer-set"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v98, %v99 : i64, !llvm.ptr
  } else {
  %v100 = llvm.mlir.addressof @"slarp.f-and-or" : !llvm.ptr
  %v101 = llvm.load %v100 : !llvm.ptr -> i64
  %v102 = arith.cmpi eq, %v4, %v101 : i64
  scf.if %v102 {
  %v103 = func.call @"slarp.infer"(%v3) : (i64) -> i64
  %v104 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v105 = llvm.load %v104 : !llvm.ptr -> i64
  %v106 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v103, %v105, %v106) : (i64, i64, i64) -> ()
  %v107 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v108 = func.call @"slarp.infer"(%v107) : (i64) -> i64
  %v109 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v110 = llvm.load %v109 : !llvm.ptr -> i64
  %v111 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v108, %v110, %v111) : (i64, i64, i64) -> ()
  %v112 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v113 = llvm.load %v112 : !llvm.ptr -> i64
  llvm.store %v113, %v114 : i64, !llvm.ptr
  } else {
  %v115 = llvm.mlir.addressof @"slarp.f-not" : !llvm.ptr
  %v116 = llvm.load %v115 : !llvm.ptr -> i64
  %v117 = arith.cmpi eq, %v4, %v116 : i64
  scf.if %v117 {
  %v118 = func.call @"slarp.infer"(%v3) : (i64) -> i64
  %v119 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v120 = llvm.load %v119 : !llvm.ptr -> i64
  %v121 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v118, %v120, %v121) : (i64, i64, i64) -> ()
  %v122 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v123 = llvm.load %v122 : !llvm.ptr -> i64
  llvm.store %v123, %v124 : i64, !llvm.ptr
  } else {
  %v125 = llvm.mlir.addressof @"slarp.f-arith" : !llvm.ptr
  %v126 = llvm.load %v125 : !llvm.ptr -> i64
  %v127 = arith.cmpi eq, %v4, %v126 : i64
  scf.if %v127 {
  %v128 = func.call @"slarp.infer-arith"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v128, %v129 : i64, !llvm.ptr
  } else {
  %v130 = llvm.mlir.addressof @"slarp.f-compare" : !llvm.ptr
  %v131 = llvm.load %v130 : !llvm.ptr -> i64
  %v132 = arith.cmpi eq, %v4, %v131 : i64
  scf.if %v132 {
  %v133 = func.call @"slarp.infer-compare"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v133, %v134 : i64, !llvm.ptr
  } else {
  %v135 = llvm.mlir.addressof @"slarp.f-to-int" : !llvm.ptr
  %v136 = llvm.load %v135 : !llvm.ptr -> i64
  %v137 = arith.cmpi eq, %v4, %v136 : i64
  scf.if %v137 {
  %v138 = func.call @"slarp.infer"(%v3) : (i64) -> i64
  %v139 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v140 = llvm.load %v139 : !llvm.ptr -> i64
  %v141 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v138, %v140, %v141) : (i64, i64, i64) -> ()
  %v142 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v143 = llvm.load %v142 : !llvm.ptr -> i64
  llvm.store %v143, %v144 : i64, !llvm.ptr
  } else {
  %v145 = llvm.mlir.addressof @"slarp.f-to-byte" : !llvm.ptr
  %v146 = llvm.load %v145 : !llvm.ptr -> i64
  %v147 = arith.cmpi eq, %v4, %v146 : i64
  scf.if %v147 {
  %v148 = func.call @"slarp.infer"(%v3) : (i64) -> i64
  %v149 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v150 = llvm.load %v149 : !llvm.ptr -> i64
  %v151 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v148, %v150, %v151) : (i64, i64, i64) -> ()
  %v152 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v153 = llvm.load %v152 : !llvm.ptr -> i64
  llvm.store %v153, %v154 : i64, !llvm.ptr
  } else {
  %v155 = llvm.mlir.addressof @"slarp.f-offset" : !llvm.ptr
  %v156 = llvm.load %v155 : !llvm.ptr -> i64
  %v157 = arith.cmpi eq, %v4, %v156 : i64
  scf.if %v157 {
  %v158 = func.call @"slarp.infer-offset"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v158, %v159 : i64, !llvm.ptr
  } else {
  %v160 = llvm.mlir.addressof @"slarp.f-pointer-get" : !llvm.ptr
  %v161 = llvm.load %v160 : !llvm.ptr -> i64
  %v162 = arith.cmpi eq, %v4, %v161 : i64
  scf.if %v162 {
  %v163 = func.call @"slarp.infer-offset"(%v1, %v3) : (i64, i64) -> i64
  %v164 = func.call @"slarp.pointee"(%v163) : (i64) -> i64
  llvm.store %v164, %v165 : i64, !llvm.ptr
  } else {
  %v166 = llvm.mlir.addressof @"slarp.f-pointer-set" : !llvm.ptr
  %v167 = llvm.load %v166 : !llvm.ptr -> i64
  %v168 = arith.cmpi eq, %v4, %v167 : i64
  scf.if %v168 {
  %v169 = func.call @"slarp.infer-offset"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v169, %v170 : i64, !llvm.ptr
  %v171 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v172 = func.call @"slarp.next"(%v171) : (i64) -> i64
  %v173 = func.call @"slarp.infer"(%v172) : (i64) -> i64
  %v174 = llvm.load %v170 : !llvm.ptr -> i64
  %v175 = func.call @"slarp.pointee"(%v174) : (i64) -> i64
  %v176 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v173, %v175, %v176) : (i64, i64, i64) -> ()
  %v177 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v178 = llvm.load %v177 : !llvm.ptr -> i64
  llvm.store %v178, %v179 : i64, !llvm.ptr
  } else {
  %v180 = llvm.mlir.addressof @"slarp.f-the" : !llvm.ptr
  %v181 = llvm.load %v180 : !llvm.ptr -> i64
  %v182 = arith.cmpi eq, %v4, %v181 : i64
  scf.if %v182 {
  %v183 = func.call @"slarp.parse-term"(%v3) : (i64) -> i64
  llvm.store %v183, %v184 : i64, !llvm.ptr
  %v185 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v186 = func.call @"slarp.infer"(%v185) : (i64) -> i64
  %v187 = llvm.load %v184 : !llvm.ptr -> i64
  %v188 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v186, %v187, %v188) : (i64, i64, i64) -> ()
  %v189 = llvm.load %v184 : !llvm.ptr -> i64
  llvm.store %v189, %v190 : i64, !llvm.ptr
  } else {
  %v191 = llvm.mlir.addressof @"slarp.f-match" : !llvm.ptr
  %v192 = llvm.load %v191 : !llvm.ptr -> i64
  %v193 = arith.cmpi eq, %v4, %v192 : i64
  scf.if %v193 {
  %v194 = arith.constant 0 : i1
  %v195 = func.call @"slarp.infer-match"(%v1, %v3, %v194) : (i64, i64, i1) -> i64
  llvm.store %v195, %v196 : i64, !llvm.ptr
  } else {
  %v197 = llvm.mlir.addressof @"slarp.f-match-ref" : !llvm.ptr
  %v198 = llvm.load %v197 : !llvm.ptr -> i64
  %v199 = arith.cmpi eq, %v4, %v198 : i64
  scf.if %v199 {
  %v200 = arith.constant 1 : i1
  %v201 = func.call @"slarp.infer-match"(%v1, %v3, %v200) : (i64, i64, i1) -> i64
  llvm.store %v201, %v202 : i64, !llvm.ptr
  } else {
  %v203 = llvm.mlir.addressof @"slarp.f-length" : !llvm.ptr
  %v204 = llvm.load %v203 : !llvm.ptr -> i64
  %v205 = arith.cmpi eq, %v4, %v204 : i64
  scf.if %v205 {
  %v206 = func.call @"slarp.infer-array-ref"(%v1, %v3) : (i64, i64) -> i64
  %v207 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v208 = llvm.load %v207 : !llvm.ptr -> i64
  llvm.store %v208, %v209 : i64, !llvm.ptr
  } else {
  %v210 = llvm.mlir.addressof @"slarp.f-nth" : !llvm.ptr
  %v211 = llvm.load %v210 : !llvm.ptr -> i64
  %v212 = arith.cmpi eq, %v4, %v211 : i64
  scf.if %v212 {
  %v213 = func.call @"slarp.infer-array-ref"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v213, %v214 : i64, !llvm.ptr
  %v215 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v216 = func.call @"slarp.infer"(%v215) : (i64) -> i64
  %v217 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v218 = llvm.load %v217 : !llvm.ptr -> i64
  %v219 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v216, %v218, %v219) : (i64, i64, i64) -> ()
  %v220 = llvm.mlir.addressof @"slarp.ty-ref" : !llvm.ptr
  %v221 = llvm.load %v220 : !llvm.ptr -> i64
  %v222 = llvm.load %v214 : !llvm.ptr -> i64
  %v223 = func.call @"slarp.tm-make"(%v221, %v222) : (i64, i64) -> i64
  llvm.store %v223, %v224 : i64, !llvm.ptr
  } else {
  %v225 = llvm.mlir.addressof @"slarp.f-push-back" : !llvm.ptr
  %v226 = llvm.load %v225 : !llvm.ptr -> i64
  %v227 = arith.cmpi eq, %v4, %v226 : i64
  scf.if %v227 {
  %v228 = func.call @"slarp.infer"(%v3) : (i64) -> i64
  llvm.store %v228, %v229 : i64, !llvm.ptr
  %v230 = llvm.load %v229 : !llvm.ptr -> i64
  %v231 = func.call @"slarp.array-element"(%v1, %v230) : (i64, i64) -> i64
  llvm.store %v231, %v232 : i64, !llvm.ptr
  %v233 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v234 = func.call @"slarp.infer"(%v233) : (i64) -> i64
  %v235 = llvm.load %v232 : !llvm.ptr -> i64
  %v236 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.expect-term"(%v234, %v235, %v236) : (i64, i64, i64) -> ()
  %v237 = llvm.load %v229 : !llvm.ptr -> i64
  llvm.store %v237, %v238 : i64, !llvm.ptr
  } else {
  %v239 = llvm.mlir.addressof @"slarp.f-aset" : !llvm.ptr
  %v240 = llvm.load %v239 : !llvm.ptr -> i64
  %v241 = arith.cmpi eq, %v4, %v240 : i64
  scf.if %v241 {
  %v242 = arith.constant 0 : i1
  %v243 = func.call @"slarp.infer-aset"(%v1, %v3, %v242) : (i64, i64, i1) -> i64
  llvm.store %v243, %v244 : i64, !llvm.ptr
  } else {
  %v245 = llvm.mlir.addressof @"slarp.f-aset-ref" : !llvm.ptr
  %v246 = llvm.load %v245 : !llvm.ptr -> i64
  %v247 = arith.cmpi eq, %v4, %v246 : i64
  scf.if %v247 {
  %v248 = arith.constant 1 : i1
  %v249 = func.call @"slarp.infer-aset"(%v1, %v3, %v248) : (i64, i64, i1) -> i64
  llvm.store %v249, %v250 : i64, !llvm.ptr
  } else {
  %v251 = llvm.mlir.addressof @"slarp.f-raw" : !llvm.ptr
  %v252 = llvm.load %v251 : !llvm.ptr -> i64
  %v253 = arith.cmpi eq, %v4, %v252 : i64
  scf.if %v253 {
  %v254 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v255 = llvm.load %v254 : !llvm.ptr -> i64
  %v256 = func.call @"slarp.infer-array-ref"(%v1, %v3) : (i64, i64) -> i64
  %v257 = func.call @"slarp.tm-make"(%v255, %v256) : (i64, i64) -> i64
  llvm.store %v257, %v258 : i64, !llvm.ptr
  } else {
  %v259 = llvm.mlir.addressof @"slarp.f-fn" : !llvm.ptr
  %v260 = llvm.load %v259 : !llvm.ptr -> i64
  %v261 = arith.cmpi eq, %v4, %v260 : i64
  scf.if %v261 {
  %v262 = func.call @"slarp.infer-fn"(%v1, %v3) : (i64, i64) -> i64
  llvm.store %v262, %v263 : i64, !llvm.ptr
  } else {
  %v264 = func.call @"slarp.infer-call"(%v1, %v2, %v3) : (i64, i64, i64) -> i64
  llvm.store %v264, %v263 : i64, !llvm.ptr
  }
  %v265 = llvm.load %v263 : !llvm.ptr -> i64
  llvm.store %v265, %v258 : i64, !llvm.ptr
  }
  %v266 = llvm.load %v258 : !llvm.ptr -> i64
  llvm.store %v266, %v250 : i64, !llvm.ptr
  }
  %v267 = llvm.load %v250 : !llvm.ptr -> i64
  llvm.store %v267, %v244 : i64, !llvm.ptr
  }
  %v268 = llvm.load %v244 : !llvm.ptr -> i64
  llvm.store %v268, %v238 : i64, !llvm.ptr
  }
  %v269 = llvm.load %v238 : !llvm.ptr -> i64
  llvm.store %v269, %v224 : i64, !llvm.ptr
  }
  %v270 = llvm.load %v224 : !llvm.ptr -> i64
  llvm.store %v270, %v209 : i64, !llvm.ptr
  }
  %v271 = llvm.load %v209 : !llvm.ptr -> i64
  llvm.store %v271, %v202 : i64, !llvm.ptr
  }
  %v272 = llvm.load %v202 : !llvm.ptr -> i64
  llvm.store %v272, %v196 : i64, !llvm.ptr
  }
  %v273 = llvm.load %v196 : !llvm.ptr -> i64
  llvm.store %v273, %v190 : i64, !llvm.ptr
  }
  %v274 = llvm.load %v190 : !llvm.ptr -> i64
  llvm.store %v274, %v179 : i64, !llvm.ptr
  }
  %v275 = llvm.load %v179 : !llvm.ptr -> i64
  llvm.store %v275, %v165 : i64, !llvm.ptr
  }
  %v276 = llvm.load %v165 : !llvm.ptr -> i64
  llvm.store %v276, %v159 : i64, !llvm.ptr
  }
  %v277 = llvm.load %v159 : !llvm.ptr -> i64
  llvm.store %v277, %v154 : i64, !llvm.ptr
  }
  %v278 = llvm.load %v154 : !llvm.ptr -> i64
  llvm.store %v278, %v144 : i64, !llvm.ptr
  }
  %v279 = llvm.load %v144 : !llvm.ptr -> i64
  llvm.store %v279, %v134 : i64, !llvm.ptr
  }
  %v280 = llvm.load %v134 : !llvm.ptr -> i64
  llvm.store %v280, %v129 : i64, !llvm.ptr
  }
  %v281 = llvm.load %v129 : !llvm.ptr -> i64
  llvm.store %v281, %v124 : i64, !llvm.ptr
  }
  %v282 = llvm.load %v124 : !llvm.ptr -> i64
  llvm.store %v282, %v114 : i64, !llvm.ptr
  }
  %v283 = llvm.load %v114 : !llvm.ptr -> i64
  llvm.store %v283, %v99 : i64, !llvm.ptr
  }
  %v284 = llvm.load %v99 : !llvm.ptr -> i64
  llvm.store %v284, %v94 : i64, !llvm.ptr
  }
  %v285 = llvm.load %v94 : !llvm.ptr -> i64
  llvm.store %v285, %v82 : i64, !llvm.ptr
  }
  %v286 = llvm.load %v82 : !llvm.ptr -> i64
  llvm.store %v286, %v70 : i64, !llvm.ptr
  }
  %v287 = llvm.load %v70 : !llvm.ptr -> i64
  llvm.store %v287, %v65 : i64, !llvm.ptr
  }
  %v288 = llvm.load %v65 : !llvm.ptr -> i64
  llvm.store %v288, %v60 : i64, !llvm.ptr
  }
  %v289 = llvm.load %v60 : !llvm.ptr -> i64
  llvm.store %v289, %v52 : i64, !llvm.ptr
  }
  %v290 = llvm.load %v52 : !llvm.ptr -> i64
  llvm.store %v290, %v35 : i64, !llvm.ptr
  }
  %v291 = llvm.load %v35 : !llvm.ptr -> i64
  func.return %v291 : i64
}
func.func private @"slarp.infer-list"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v5 = llvm.mlir.addressof @"slarp.inf-line" : !llvm.ptr
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v3 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.kind"(%v6) : (i64) -> i64
  %v8 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi eq, %v7, %v9 : i64
  scf.if %v10 {
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.value"(%v11) : (i64) -> i64
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.next"(%v13) : (i64) -> i64
  %v15 = llvm.load %v3 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.value"(%v15) : (i64) -> i64
  %v17 = func.call @"slarp.form-of"(%v16) : (i64) -> i64
  %v18 = func.call @"slarp.infer-form"(%v1, %v12, %v14, %v17) : (i64, i64, i64, i64) -> i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  } else {
  %v20 = llvm.load %v3 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.kind"(%v20) : (i64) -> i64
  %v22 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.cmpi eq, %v21, %v23 : i64
  llvm.store %v24, %v25 : i1, !llvm.ptr
  %v26 = arith.constant 1 : i1
  %v27 = arith.xori %v24, %v26 : i1
  scf.if %v27 {
  %v28 = llvm.load %v3 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.kind"(%v28) : (i64) -> i64
  %v30 = llvm.mlir.addressof @"slarp.k-ref" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = arith.cmpi eq, %v29, %v31 : i64
  llvm.store %v32, %v33 : i1, !llvm.ptr
  %v34 = arith.constant 1 : i1
  %v35 = arith.xori %v32, %v34 : i1
  scf.if %v35 {
  %v36 = llvm.load %v3 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.kind"(%v36) : (i64) -> i64
  %v38 = llvm.mlir.addressof @"slarp.k-copy" : !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  %v40 = arith.cmpi eq, %v37, %v39 : i64
  llvm.store %v40, %v33 : i1, !llvm.ptr
  }
  %v41 = llvm.load %v33 : !llvm.ptr -> i1
  llvm.store %v41, %v25 : i1, !llvm.ptr
  }
  %v42 = llvm.load %v25 : !llvm.ptr -> i1
  scf.if %v42 {
  %v43 = llvm.load %v3 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.infer"(%v43) : (i64) -> i64
  %v45 = func.call @"slarp.callee"(%v44) : (i64) -> i64
  %v46 = llvm.load %v3 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.next"(%v46) : (i64) -> i64
  %v48 = func.call @"slarp.infer-apply"(%v1, %v45, %v47) : (i64, i64, i64) -> i64
  llvm.store %v48, %v49 : i64, !llvm.ptr
  } else {
  %v50 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v51 = llvm.mlir.addressof @".str433" : !llvm.ptr
  func.call @"slarp.ifail"(%v50, %v51) : (i64, !llvm.ptr) -> ()
  %v52 = func.call @"slarp.new-var"() : () -> i64
  llvm.store %v52, %v49 : i64, !llvm.ptr
  }
  %v53 = llvm.load %v49 : !llvm.ptr -> i64
  llvm.store %v53, %v19 : i64, !llvm.ptr
  }
  %v54 = llvm.load %v19 : !llvm.ptr -> i64
  func.return %v54 : i64
}
func.func private @"slarp.check-depth"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = arith.constant 0 : i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  scf.while : () -> () {
  %v8 = llvm.load %v5 : !llvm.ptr -> i64
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi ne, %v8, %v9 : i64
  scf.condition(%v10)
  } do {
  %v11 = llvm.mlir.addressof @"slarp.inst-fn" : !llvm.ptr
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v11[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.cmpi eq, %v14, %v1 : i64
  scf.if %v15 {
  %v16 = llvm.load %v7 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  llvm.store %v18, %v7 : i64, !llvm.ptr
  }
  %v19 = llvm.mlir.addressof @"slarp.inst-parent" : !llvm.ptr
  %v20 = llvm.load %v5 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v22, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v23 = llvm.load %v7 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.max-depth" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = arith.cmpi sge, %v23, %v25 : i64
  scf.if %v26 {
  %v27 = arith.constant 0 : i64
  %v28 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.mlir.addressof @".str434" : !llvm.ptr
  %v30 = llvm.mlir.addressof @"slarp.fn-sym" : !llvm.ptr
  %v31 = llvm.getelementptr %v30[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v2, %v29, %v32) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.instance"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.fn-insts" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  scf.while : () -> () {
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi ne, %v8, %v9 : i64
  llvm.store %v10, %v11 : i1, !llvm.ptr
  scf.if %v10 {
  %v12 = llvm.mlir.addressof @"slarp.inst-type" : !llvm.ptr
  %v13 = llvm.load %v7 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi ne, %v15, %v2 : i64
  llvm.store %v16, %v11 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v11 : !llvm.ptr -> i1
  scf.condition(%v17)
  } do {
  %v18 = llvm.mlir.addressof @"slarp.inst-next" : !llvm.ptr
  %v19 = llvm.load %v7 : !llvm.ptr -> i64
  %v20 = llvm.getelementptr %v18[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  llvm.store %v21, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v22 = llvm.load %v7 : !llvm.ptr -> i64
  %v23 = arith.constant 0 : i64
  %v24 = arith.cmpi eq, %v22, %v23 : i64
  scf.if %v24 {
  %v25 = llvm.mlir.addressof @"slarp.inst-count" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v26, %v7 : i64, !llvm.ptr
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.max-insts" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v27, %v29) : (i64, i64) -> ()
  %v30 = llvm.load %v7 : !llvm.ptr -> i64
  %v31 = arith.constant 1 : i64
  %v32 = arith.addi %v30, %v31 : i64
  %v33 = llvm.mlir.addressof @"slarp.inst-count" : !llvm.ptr
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = llvm.mlir.addressof @"slarp.inst-fn" : !llvm.ptr
  %v35 = llvm.load %v7 : !llvm.ptr -> i64
  %v36 = llvm.getelementptr %v34[%v35] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v36 : i64, !llvm.ptr
  %v37 = llvm.mlir.addressof @"slarp.inst-type" : !llvm.ptr
  %v38 = llvm.load %v7 : !llvm.ptr -> i64
  %v39 = llvm.getelementptr %v37[%v38] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v39 : i64, !llvm.ptr
  %v40 = llvm.mlir.addressof @"slarp.inst-line" : !llvm.ptr
  %v41 = llvm.load %v7 : !llvm.ptr -> i64
  %v42 = llvm.getelementptr %v40[%v41] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v42 : i64, !llvm.ptr
  %v43 = llvm.mlir.addressof @"slarp.inst-next" : !llvm.ptr
  %v44 = llvm.load %v7 : !llvm.ptr -> i64
  %v45 = llvm.getelementptr %v43[%v44] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v46 = llvm.mlir.addressof @"slarp.fn-insts" : !llvm.ptr
  %v47 = llvm.getelementptr %v46[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  llvm.store %v48, %v45 : i64, !llvm.ptr
  %v49 = llvm.mlir.addressof @"slarp.fn-insts" : !llvm.ptr
  %v50 = llvm.getelementptr %v49[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v51 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v51, %v50 : i64, !llvm.ptr
  %v52 = llvm.mlir.addressof @"slarp.inst-parent" : !llvm.ptr
  %v53 = llvm.load %v7 : !llvm.ptr -> i64
  %v54 = llvm.getelementptr %v52[%v53] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v55 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v56 = llvm.load %v55 : !llvm.ptr -> i64
  llvm.store %v56, %v54 : i64, !llvm.ptr
  func.call @"slarp.check-depth"(%v1, %v3) : (i64, i64) -> ()
  }
  %v57 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v57 : i64
}
func.func private @"slarp.emit-instance-link"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.fn-sym" : !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.inst-fn" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.getelementptr %v2[%v5] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @".str435" : !llvm.ptr
  func.call @"slarp.emit"(%v9) : (!llvm.ptr) -> ()
  %v10 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v11 = llvm.load %v8 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v10[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v15 = llvm.load %v8 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.emit-escaped-source"(%v13, %v17) : (i64, i64) -> ()
  %v18 = arith.constant 46 : i8
  func.call @"slarp.put"(%v18) : (i8) -> ()
  func.call @"slarp.emit-int"(%v1) : (i64) -> ()
  %v19 = arith.constant 34 : i8
  func.call @"slarp.put"(%v19) : (i8) -> ()
  func.return
}
func.func private @"slarp.fn-type-at"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.sym-fn" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.getelementptr %v3[%v6] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v8 = llvm.load %v7 : !llvm.ptr -> i1
  scf.if %v8 {
  %v9 = func.call @"slarp.node-type-of"(%v1) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  } else {
  %v11 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  llvm.store %v13, %v10 : i64, !llvm.ptr
  }
  %v14 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v14 : i64
}
func.func private @"slarp.emit-fn-link"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.sym-fn" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v9 = llvm.load %v7 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v8[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v11 = llvm.load %v10 : !llvm.ptr -> i1
  scf.if %v11 {
  %v12 = llvm.load %v7 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.instance"(%v12, %v2, %v3) : (i64, i64, i64) -> i64
  func.call @"slarp.emit-instance-link"(%v13) : (i64) -> ()
  } else {
  func.call @"slarp.emit-link"(%v1) : (i64) -> ()
  }
  func.return
}
func.func private @"slarp.defining-type"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi eq, %v3, %v4 : i64
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = llvm.mlir.addressof @"slarp.inst-type" : !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v10[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  llvm.store %v14, %v9 : i64, !llvm.ptr
  }
  %v15 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v15 : i64
}
func.func private @"slarp.emit-defining-link"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi eq, %v3, %v4 : i64
  scf.if %v5 {
  func.call @"slarp.emit-link"(%v1) : (i64) -> ()
  } else {
  %v6 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.emit-instance-link"(%v7) : (i64) -> ()
  }
  func.return
}
func.func private @"slarp.emit-instance-note"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi ne, %v2, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @".str436" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  %v6 = llvm.mlir.addressof @"slarp.fn-sym" : !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.inst-fn" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v6[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-sym"(%v13) : (i64) -> ()
  %v14 = arith.constant 32 : i8
  func.call @"slarp.put"(%v14) : (i8) -> ()
  %v15 = llvm.mlir.addressof @"slarp.inst-type" : !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v15[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.emit-type-name"(%v19) : (i64) -> ()
  %v20 = llvm.mlir.addressof @".str437" : !llvm.ptr
  func.call @"slarp.emit"(%v20) : (!llvm.ptr) -> ()
  %v21 = llvm.mlir.addressof @"slarp.inst-line" : !llvm.ptr
  %v22 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.getelementptr %v21[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  func.call @"slarp.emit-line"(%v25) : (i64) -> ()
  }
  func.return
}
func.func private @"slarp.gen-empty-array"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.node-type-of"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.constant 0 : i64
  %v7 = arith.cmpi eq, %v5, %v6 : i64
  scf.if %v7 {
  %v8 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v9 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  llvm.store %v8, %v9 : i64, !llvm.ptr
  }
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.emit-zero"(%v10) : (i64) -> i64
  func.return %v11 : i64
}
func.func private @"slarp.add-global"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"slarp.sym-line" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v4, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.sym-defined" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v13 = arith.constant 1 : i1
  llvm.store %v13, %v12 : i1, !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.global-sym" : !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.global-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v14[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v17 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.global-count" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.constant 1 : i64
  %v21 = arith.addi %v19, %v20 : i64
  %v22 = llvm.mlir.addressof @"slarp.global-count" : !llvm.ptr
  llvm.store %v21, %v22 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.declare-var"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.mlir.addressof @"slarp.g-var" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.add-global"(%v2, %v6, %v3, %v7) : (i64, i64, i64, i64) -> ()
  %v8 = llvm.mlir.addressof @".str438" : !llvm.ptr
  func.call @"slarp.emit"(%v8) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-link"(%v2) : (i64) -> ()
  %v9 = arith.constant 40 : i8
  func.call @"slarp.put"(%v9) : (i8) -> ()
  func.call @"slarp.emit-int"(%v4) : (i64) -> ()
  %v10 = llvm.mlir.addressof @".str439" : !llvm.ptr
  func.call @"slarp.emit"(%v10) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v3) : (i64) -> ()
  %v11 = llvm.mlir.addressof @".str440" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v3) : (i64) -> ()
  %v12 = arith.constant 10 : i8
  func.call @"slarp.put"(%v12) : (i8) -> ()
  func.return
}
func.func private @"slarp.emit-array-type"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @".str441" : !llvm.ptr
  func.call @"slarp.emit"(%v3) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v1) : (i64) -> ()
  %v4 = llvm.mlir.addressof @".str442" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v2) : (i64) -> ()
  %v5 = llvm.mlir.addressof @".str443" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.declare-static"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v3, %v6 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  %v9 = arith.constant 1 : i1
  %v10 = arith.xori %v7, %v9 : i1
  scf.if %v10 {
  %v11 = func.call @"slarp.is-ref"(%v3) : (i64) -> i1
  llvm.store %v11, %v8 : i1, !llvm.ptr
  }
  %v12 = llvm.load %v8 : !llvm.ptr -> i1
  llvm.store %v12, %v13 : i1, !llvm.ptr
  %v14 = arith.constant 1 : i1
  %v15 = arith.xori %v12, %v14 : i1
  scf.if %v15 {
  %v16 = arith.constant 0 : i64
  %v17 = arith.cmpi sle, %v4, %v16 : i64
  llvm.store %v17, %v13 : i1, !llvm.ptr
  }
  %v18 = llvm.load %v13 : !llvm.ptr -> i1
  scf.if %v18 {
  %v19 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v20 = llvm.mlir.addressof @".str444" : !llvm.ptr
  func.call @"slarp.die"(%v19, %v20) : (i64, !llvm.ptr) -> ()
  }
  %v21 = func.call @"slarp.managed"(%v3) : (i64) -> i1
  scf.if %v21 {
  %v22 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v23 = llvm.mlir.addressof @".str445" : !llvm.ptr
  func.call @"slarp.die-type"(%v22, %v23, %v3) : (i64, !llvm.ptr, i64) -> ()
  }
  %v24 = llvm.mlir.addressof @"slarp.g-static" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.make-type"(%v27, %v3) : (i64, i64) -> i64
  %v29 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.add-global"(%v2, %v25, %v28, %v29) : (i64, i64, i64, i64) -> ()
  %v30 = llvm.mlir.addressof @".str446" : !llvm.ptr
  func.call @"slarp.emit"(%v30) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-link"(%v2) : (i64) -> ()
  %v31 = llvm.mlir.addressof @".str447" : !llvm.ptr
  func.call @"slarp.emit"(%v31) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-array-type"(%v4, %v3) : (i64, i64) -> ()
  %v32 = llvm.mlir.addressof @".str448" : !llvm.ptr
  func.call @"slarp.emit"(%v32) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-array-type"(%v4, %v3) : (i64, i64) -> ()
  %v33 = llvm.mlir.addressof @".str449" : !llvm.ptr
  func.call @"slarp.emit"(%v33) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-array-type"(%v4, %v3) : (i64, i64) -> ()
  %v34 = llvm.mlir.addressof @".str450" : !llvm.ptr
  func.call @"slarp.emit"(%v34) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.declare-def"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.kind"(%v3) : (i64) -> i64
  %v5 = llvm.mlir.addressof @"slarp.k-int" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.value"(%v3) : (i64) -> i64
  func.call @"slarp.declare-var"(%v1, %v2, %v9, %v10) : (i64, i64, i64, i64) -> ()
  } else {
  %v11 = func.call @"slarp.kind"(%v3) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"slarp.k-byte" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v11, %v13 : i64
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = func.call @"slarp.value"(%v3) : (i64) -> i64
  func.call @"slarp.declare-var"(%v1, %v2, %v16, %v17) : (i64, i64, i64, i64) -> ()
  } else {
  %v18 = llvm.mlir.addressof @".str451" : !llvm.ptr
  %v19 = func.call @"slarp.node-is"(%v3, %v18) : (i64, !llvm.ptr) -> i1
  scf.if %v19 {
  %v20 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.constant 1 : i64
  func.call @"slarp.declare-var"(%v1, %v2, %v21, %v22) : (i64, i64, i64, i64) -> ()
  } else {
  %v23 = llvm.mlir.addressof @".str452" : !llvm.ptr
  %v24 = func.call @"slarp.node-is"(%v3, %v23) : (i64, !llvm.ptr) -> i1
  scf.if %v24 {
  %v25 = llvm.mlir.addressof @"slarp.t-bool" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 0 : i64
  func.call @"slarp.declare-var"(%v1, %v2, %v26, %v27) : (i64, i64, i64, i64) -> ()
  } else {
  %v28 = llvm.mlir.addressof @".str453" : !llvm.ptr
  %v29 = arith.constant 3 : i64
  %v30 = func.call @"slarp.form-is"(%v3, %v28, %v29) : (i64, !llvm.ptr, i64) -> i1
  llvm.store %v30, %v31 : i1, !llvm.ptr
  scf.if %v30 {
  %v32 = func.call @"slarp.value"(%v3) : (i64) -> i64
  %v33 = func.call @"slarp.next"(%v32) : (i64) -> i64
  %v34 = func.call @"slarp.next"(%v33) : (i64) -> i64
  %v35 = func.call @"slarp.kind"(%v34) : (i64) -> i64
  %v36 = llvm.mlir.addressof @"slarp.k-int" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = arith.cmpi eq, %v35, %v37 : i64
  llvm.store %v38, %v31 : i1, !llvm.ptr
  }
  %v39 = llvm.load %v31 : !llvm.ptr -> i1
  scf.if %v39 {
  %v40 = func.call @"slarp.value"(%v3) : (i64) -> i64
  %v41 = func.call @"slarp.next"(%v40) : (i64) -> i64
  %v42 = func.call @"slarp.parse-type"(%v41) : (i64) -> i64
  %v43 = func.call @"slarp.value"(%v3) : (i64) -> i64
  %v44 = func.call @"slarp.next"(%v43) : (i64) -> i64
  %v45 = func.call @"slarp.next"(%v44) : (i64) -> i64
  %v46 = func.call @"slarp.value"(%v45) : (i64) -> i64
  func.call @"slarp.declare-static"(%v1, %v2, %v42, %v46) : (i64, i64, i64, i64) -> ()
  } else {
  %v47 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v48 = llvm.mlir.addressof @".str454" : !llvm.ptr
  func.call @"slarp.die"(%v47, %v48) : (i64, !llvm.ptr) -> ()
  }
  }
  }
  }
  }
  func.return
}
func.func private @"slarp.declare-fn"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @".str455" : !llvm.ptr
  %v5 = arith.constant 3 : i64
  %v6 = func.call @"slarp.form-is"(%v3, %v4, %v5) : (i64, !llvm.ptr, i64) -> i1
  %v7 = arith.constant 1 : i1
  %v8 = arith.xori %v6, %v7 : i1
  scf.if %v8 {
  %v9 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v10 = llvm.mlir.addressof @".str456" : !llvm.ptr
  func.call @"slarp.die"(%v9, %v10) : (i64, !llvm.ptr) -> ()
  }
  %v11 = func.call @"slarp.declared-type"(%v1, %v2, %v3) : (i64, i64, i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = llvm.load %v12 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.add-global"(%v2, %v14, %v15, %v16) : (i64, i64, i64, i64) -> ()
  %v17 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v18 = llvm.mlir.addressof @".str457" : !llvm.ptr
  %v19 = func.call @"slarp.node-is"(%v17, %v18) : (i64, !llvm.ptr) -> i1
  scf.if %v19 {
  %v20 = llvm.mlir.addressof @"slarp.sym-defined" : !llvm.ptr
  %v21 = llvm.getelementptr %v20[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v22 = arith.constant 0 : i1
  llvm.store %v22, %v21 : i1, !llvm.ptr
  } else {
  %v23 = llvm.mlir.addressof @"slarp.sym-link" : !llvm.ptr
  %v24 = llvm.getelementptr %v23[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v25 = func.call @"slarp.next"(%v3) : (i64) -> i64
  %v26 = arith.constant 0 : i64
  %v27 = arith.cmpi eq, %v25, %v26 : i64
  scf.if %v27 {
  %v28 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v29 = func.call @"slarp.name-node"(%v2, %v28) : (i64, i64) -> i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  } else {
  %v31 = func.call @"slarp.next"(%v3) : (i64) -> i64
  llvm.store %v31, %v30 : i64, !llvm.ptr
  }
  %v32 = llvm.load %v30 : !llvm.ptr -> i64
  llvm.store %v32, %v24 : i64, !llvm.ptr
  %v33 = func.call @"slarp.declares-link"(%v1, %v2) : (i64, i64) -> i1
  scf.if %v33 {
  %v34 = llvm.mlir.addressof @".str458" : !llvm.ptr
  func.call @"slarp.emit"(%v34) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-link"(%v2) : (i64) -> ()
  %v35 = arith.constant 40 : i8
  func.call @"slarp.put"(%v35) : (i8) -> ()
  %v36 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-params"(%v36) : (i64) -> ()
  %v37 = llvm.mlir.addressof @".str459" : !llvm.ptr
  func.call @"slarp.emit"(%v37) : (!llvm.ptr) -> ()
  %v38 = llvm.load %v12 : !llvm.ptr -> i64
  %v39 = func.call @"slarp.ty-arg"(%v38) : (i64) -> i64
  func.call @"slarp.emit-type"(%v39) : (i64) -> ()
  %v40 = arith.constant 10 : i8
  func.call @"slarp.put"(%v40) : (i8) -> ()
  }
  }
  func.return
}
func.func private @"slarp.check-top"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v57 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v63 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi ne, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  %v7 = arith.constant 1 : i1
  %v8 = arith.xori %v5, %v7 : i1
  scf.if %v8 {
  %v9 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v10 = func.call @"slarp.kind"(%v9) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"slarp.k-sym" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi ne, %v10, %v12 : i64
  llvm.store %v13, %v6 : i1, !llvm.ptr
  }
  %v14 = llvm.load %v6 : !llvm.ptr -> i1
  scf.if %v14 {
  %v15 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v16 = llvm.mlir.addressof @".str460" : !llvm.ptr
  func.call @"slarp.die"(%v15, %v16) : (i64, !llvm.ptr) -> ()
  }
  %v17 = func.call @"slarp.value"(%v1) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.next"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v18 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @".str461" : !llvm.ptr
  %v24 = func.call @"slarp.node-is"(%v22, %v23) : (i64, !llvm.ptr) -> i1
  scf.if %v24 {
  %v25 = llvm.load %v18 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.chain-len"(%v25) : (i64) -> i64
  %v27 = arith.constant 3 : i64
  %v28 = arith.cmpi slt, %v26, %v27 : i64
  scf.if %v28 {
  %v29 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v29) : (i64, i64) -> ()
  }
  } else {
  %v30 = llvm.mlir.addressof @".str462" : !llvm.ptr
  %v31 = arith.constant 4 : i64
  %v32 = func.call @"slarp.form-is"(%v1, %v30, %v31) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v32 {
  %v33 = llvm.load %v21 : !llvm.ptr -> i64
  %v34 = func.call @"slarp.next"(%v33) : (i64) -> i64
  %v35 = func.call @"slarp.next"(%v34) : (i64) -> i64
  %v36 = func.call @"slarp.kind"(%v35) : (i64) -> i64
  %v37 = llvm.mlir.addressof @"slarp.k-str" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = arith.cmpi ne, %v36, %v38 : i64
  llvm.store %v39, %v40 : i1, !llvm.ptr
  %v41 = arith.constant 1 : i1
  %v42 = arith.xori %v39, %v41 : i1
  scf.if %v42 {
  %v43 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v44 = llvm.load %v21 : !llvm.ptr -> i64
  %v45 = func.call @"slarp.next"(%v44) : (i64) -> i64
  %v46 = func.call @"slarp.next"(%v45) : (i64) -> i64
  %v47 = llvm.getelementptr %v43[%v46] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  %v49 = arith.constant 0 : i64
  %v50 = arith.cmpi eq, %v48, %v49 : i64
  llvm.store %v50, %v40 : i1, !llvm.ptr
  }
  %v51 = llvm.load %v40 : !llvm.ptr -> i1
  scf.if %v51 {
  %v52 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v53 = llvm.mlir.addressof @".str463" : !llvm.ptr
  func.call @"slarp.die"(%v52, %v53) : (i64, !llvm.ptr) -> ()
  }
  } else {
  %v54 = llvm.load %v18 : !llvm.ptr -> i64
  %v55 = llvm.mlir.addressof @".str464" : !llvm.ptr
  %v56 = func.call @"slarp.node-is"(%v54, %v55) : (i64, !llvm.ptr) -> i1
  llvm.store %v56, %v57 : i1, !llvm.ptr
  %v58 = arith.constant 1 : i1
  %v59 = arith.xori %v56, %v58 : i1
  scf.if %v59 {
  %v60 = llvm.load %v18 : !llvm.ptr -> i64
  %v61 = llvm.mlir.addressof @".str465" : !llvm.ptr
  %v62 = func.call @"slarp.node-is"(%v60, %v61) : (i64, !llvm.ptr) -> i1
  llvm.store %v62, %v63 : i1, !llvm.ptr
  %v64 = arith.constant 1 : i1
  %v65 = arith.xori %v62, %v64 : i1
  scf.if %v65 {
  %v66 = llvm.load %v18 : !llvm.ptr -> i64
  %v67 = llvm.mlir.addressof @".str466" : !llvm.ptr
  %v68 = func.call @"slarp.node-is"(%v66, %v67) : (i64, !llvm.ptr) -> i1
  llvm.store %v68, %v63 : i1, !llvm.ptr
  }
  %v69 = llvm.load %v63 : !llvm.ptr -> i1
  llvm.store %v69, %v57 : i1, !llvm.ptr
  }
  %v70 = llvm.load %v57 : !llvm.ptr -> i1
  scf.if %v70 {
  %v71 = arith.constant 2 : i64
  func.call @"slarp.arity"(%v1, %v71) : (i64, i64) -> ()
  } else {
  %v72 = llvm.load %v18 : !llvm.ptr -> i64
  %v73 = llvm.mlir.addressof @".str467" : !llvm.ptr
  %v74 = func.call @"slarp.node-is"(%v72, %v73) : (i64, !llvm.ptr) -> i1
  scf.if %v74 {
  %v75 = arith.constant 3 : i64
  func.call @"slarp.arity"(%v1, %v75) : (i64, i64) -> ()
  } else {
  %v76 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v77 = llvm.mlir.addressof @".str468" : !llvm.ptr
  %v78 = llvm.load %v18 : !llvm.ptr -> i64
  %v79 = func.call @"slarp.value"(%v78) : (i64) -> i64
  func.call @"slarp.die-sym"(%v76, %v77, %v79) : (i64, !llvm.ptr, i64) -> ()
  }
  }
  }
  }
  %v80 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v81 = func.call @"slarp.next"(%v80) : (i64) -> i64
  %v82 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v81, %v82) : (i64, i64) -> ()
  func.return
}
func.func private @"slarp.declare"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.next"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v3 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @".str469" : !llvm.ptr
  %v9 = func.call @"slarp.node-is"(%v7, %v8) : (i64, !llvm.ptr) -> i1
  llvm.store %v9, %v10 : i1, !llvm.ptr
  %v11 = arith.constant 1 : i1
  %v12 = arith.xori %v9, %v11 : i1
  scf.if %v12 {
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @".str470" : !llvm.ptr
  %v15 = func.call @"slarp.node-is"(%v13, %v14) : (i64, !llvm.ptr) -> i1
  llvm.store %v15, %v10 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v10 : !llvm.ptr -> i1
  %v17 = arith.constant 1 : i1
  %v18 = arith.xori %v16, %v17 : i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v20 = llvm.load %v6 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.value"(%v20) : (i64) -> i64
  %v22 = llvm.getelementptr %v19[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @"slarp.g-none" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = arith.cmpi ne, %v23, %v25 : i64
  scf.if %v26 {
  %v27 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v28 = llvm.mlir.addressof @".str471" : !llvm.ptr
  %v29 = llvm.load %v6 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.value"(%v29) : (i64) -> i64
  func.call @"slarp.die-sym"(%v27, %v28, %v30) : (i64, !llvm.ptr, i64) -> ()
  }
  %v31 = llvm.load %v3 : !llvm.ptr -> i64
  %v32 = llvm.mlir.addressof @".str472" : !llvm.ptr
  %v33 = func.call @"slarp.node-is"(%v31, %v32) : (i64, !llvm.ptr) -> i1
  scf.if %v33 {
  %v34 = llvm.load %v6 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.value"(%v34) : (i64) -> i64
  %v36 = llvm.load %v6 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.next"(%v36) : (i64) -> i64
  func.call @"slarp.declare-def"(%v1, %v35, %v37) : (i64, i64, i64) -> ()
  } else {
  %v38 = llvm.load %v6 : !llvm.ptr -> i64
  %v39 = func.call @"slarp.value"(%v38) : (i64) -> i64
  %v40 = llvm.load %v6 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.next"(%v40) : (i64) -> i64
  func.call @"slarp.declare-fn"(%v1, %v39, %v41) : (i64, i64, i64) -> ()
  }
  }
  func.return
}
func.func private @"slarp.declare-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v70 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.value"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v9 = llvm.load %v7 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v8[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 0 : i64
  %v13 = arith.cmpi ne, %v11, %v12 : i64
  llvm.store %v13, %v14 : i1, !llvm.ptr
  %v15 = arith.constant 1 : i1
  %v16 = arith.xori %v13, %v15 : i1
  scf.if %v16 {
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @".str473" : !llvm.ptr
  %v19 = func.call @"slarp.node-is"(%v17, %v18) : (i64, !llvm.ptr) -> i1
  llvm.store %v19, %v20 : i1, !llvm.ptr
  %v21 = arith.constant 1 : i1
  %v22 = arith.xori %v19, %v21 : i1
  scf.if %v22 {
  %v23 = llvm.load %v4 : !llvm.ptr -> i64
  %v24 = llvm.mlir.addressof @".str474" : !llvm.ptr
  %v25 = func.call @"slarp.node-is"(%v23, %v24) : (i64, !llvm.ptr) -> i1
  llvm.store %v25, %v20 : i1, !llvm.ptr
  }
  %v26 = llvm.load %v20 : !llvm.ptr -> i1
  llvm.store %v26, %v27 : i1, !llvm.ptr
  %v28 = arith.constant 1 : i1
  %v29 = arith.xori %v26, %v28 : i1
  scf.if %v29 {
  %v30 = llvm.load %v4 : !llvm.ptr -> i64
  %v31 = llvm.mlir.addressof @".str475" : !llvm.ptr
  %v32 = func.call @"slarp.node-is"(%v30, %v31) : (i64, !llvm.ptr) -> i1
  llvm.store %v32, %v33 : i1, !llvm.ptr
  %v34 = arith.constant 1 : i1
  %v35 = arith.xori %v32, %v34 : i1
  scf.if %v35 {
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = llvm.mlir.addressof @".str476" : !llvm.ptr
  %v38 = func.call @"slarp.node-is"(%v36, %v37) : (i64, !llvm.ptr) -> i1
  llvm.store %v38, %v33 : i1, !llvm.ptr
  }
  %v39 = llvm.load %v33 : !llvm.ptr -> i1
  llvm.store %v39, %v40 : i1, !llvm.ptr
  %v41 = arith.constant 1 : i1
  %v42 = arith.xori %v39, %v41 : i1
  scf.if %v42 {
  %v43 = llvm.load %v4 : !llvm.ptr -> i64
  %v44 = llvm.mlir.addressof @".str477" : !llvm.ptr
  %v45 = func.call @"slarp.node-is"(%v43, %v44) : (i64, !llvm.ptr) -> i1
  llvm.store %v45, %v46 : i1, !llvm.ptr
  %v47 = arith.constant 1 : i1
  %v48 = arith.xori %v45, %v47 : i1
  scf.if %v48 {
  %v49 = llvm.load %v4 : !llvm.ptr -> i64
  %v50 = llvm.mlir.addressof @".str478" : !llvm.ptr
  %v51 = func.call @"slarp.node-is"(%v49, %v50) : (i64, !llvm.ptr) -> i1
  llvm.store %v51, %v46 : i1, !llvm.ptr
  }
  %v52 = llvm.load %v46 : !llvm.ptr -> i1
  llvm.store %v52, %v40 : i1, !llvm.ptr
  }
  %v53 = llvm.load %v40 : !llvm.ptr -> i1
  llvm.store %v53, %v27 : i1, !llvm.ptr
  }
  %v54 = llvm.load %v27 : !llvm.ptr -> i1
  llvm.store %v54, %v14 : i1, !llvm.ptr
  }
  %v55 = llvm.load %v14 : !llvm.ptr -> i1
  scf.if %v55 {
  %v56 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v57 = llvm.mlir.addressof @".str479" : !llvm.ptr
  %v58 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v56, %v57, %v58) : (i64, !llvm.ptr, i64) -> ()
  }
  %v59 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v60 = llvm.load %v7 : !llvm.ptr -> i64
  %v61 = llvm.getelementptr %v59[%v60] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v62 = llvm.load %v4 : !llvm.ptr -> i64
  %v63 = func.call @"slarp.next"(%v62) : (i64) -> i64
  %v64 = func.call @"slarp.kind"(%v63) : (i64) -> i64
  %v65 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v66 = llvm.load %v65 : !llvm.ptr -> i64
  %v67 = arith.cmpi eq, %v64, %v66 : i64
  scf.if %v67 {
  %v68 = llvm.mlir.addressof @"slarp.ty-struct" : !llvm.ptr
  %v69 = llvm.load %v68 : !llvm.ptr -> i64
  llvm.store %v69, %v70 : i64, !llvm.ptr
  } else {
  %v71 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v72 = llvm.load %v71 : !llvm.ptr -> i64
  llvm.store %v72, %v70 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v70 : !llvm.ptr -> i64
  %v74 = llvm.load %v7 : !llvm.ptr -> i64
  %v75 = func.call @"slarp.new-type"(%v73, %v74) : (i64, i64) -> i64
  llvm.store %v75, %v61 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.add-field"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.parse-element"(%v3) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.max-fields" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v7, %v9) : (i64, i64) -> ()
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.is-data"(%v10) : (i64) -> i1
  llvm.store %v11, %v12 : i1, !llvm.ptr
  scf.if %v11 {
  %v13 = llvm.mlir.addressof @"slarp.type-done" : !llvm.ptr
  %v14 = llvm.load %v5 : !llvm.ptr -> i64
  %v15 = llvm.getelementptr %v13[%v14] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v16 = llvm.load %v15 : !llvm.ptr -> i1
  %v17 = arith.constant 1 : i1
  %v18 = arith.xori %v16, %v17 : i1
  llvm.store %v18, %v12 : i1, !llvm.ptr
  }
  %v19 = llvm.load %v12 : !llvm.ptr -> i1
  scf.if %v19 {
  %v20 = func.call @"slarp.line-of"(%v3) : (i64) -> i64
  %v21 = llvm.mlir.addressof @".str480" : !llvm.ptr
  %v22 = llvm.load %v5 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.ty-arg"(%v22) : (i64) -> i64
  func.call @"slarp.die-sym"(%v20, %v21, %v23) : (i64, !llvm.ptr, i64) -> ()
  }
  %v24 = llvm.mlir.addressof @"slarp.field-type" : !llvm.ptr
  %v25 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v24[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v28, %v27 : i64, !llvm.ptr
  %v29 = llvm.mlir.addressof @"slarp.field-sym" : !llvm.ptr
  %v30 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v29[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v32 : i64, !llvm.ptr
  %v33 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.constant 1 : i64
  %v36 = arith.addi %v34, %v35 : i64
  %v37 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  llvm.store %v36, %v37 : i64, !llvm.ptr
  %v38 = llvm.mlir.addressof @"slarp.type-fields" : !llvm.ptr
  %v39 = llvm.getelementptr %v38[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v40 = llvm.mlir.addressof @"slarp.type-fields" : !llvm.ptr
  %v41 = llvm.getelementptr %v40[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v42 = llvm.load %v41 : !llvm.ptr -> i64
  %v43 = arith.constant 1 : i64
  %v44 = arith.addi %v42, %v43 : i64
  llvm.store %v44, %v39 : i64, !llvm.ptr
  %v45 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v46 = llvm.mlir.addressof @"slarp.ty-sum" : !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = arith.cmpi eq, %v45, %v47 : i64
  llvm.store %v48, %v49 : i1, !llvm.ptr
  %v50 = arith.constant 1 : i1
  %v51 = arith.xori %v48, %v50 : i1
  scf.if %v51 {
  %v52 = llvm.load %v5 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.overlaps"(%v52) : (i64) -> i1
  llvm.store %v53, %v49 : i1, !llvm.ptr
  }
  %v54 = llvm.load %v49 : !llvm.ptr -> i1
  scf.if %v54 {
  %v55 = llvm.mlir.addressof @"slarp.type-overlaps" : !llvm.ptr
  %v56 = llvm.getelementptr %v55[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v57 = arith.constant 1 : i1
  llvm.store %v57, %v56 : i1, !llvm.ptr
  }
  %v58 = llvm.load %v5 : !llvm.ptr -> i64
  %v59 = func.call @"slarp.managed"(%v58) : (i64) -> i1
  scf.if %v59 {
  %v60 = llvm.mlir.addressof @"slarp.type-managed" : !llvm.ptr
  %v61 = llvm.getelementptr %v60[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v62 = arith.constant 1 : i1
  llvm.store %v62, %v61 : i1, !llvm.ptr
  }
  func.return
}
func.func private @"slarp.add-variant"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"slarp.variant-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.max-variants" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v4, %v6) : (i64, i64) -> ()
  %v7 = llvm.mlir.addressof @"slarp.variant-sym" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.variant-count" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.variant-count" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  llvm.store %v16, %v14 : i64, !llvm.ptr
  %v17 = llvm.mlir.addressof @"slarp.variant-count" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.constant 1 : i64
  %v20 = arith.addi %v18, %v19 : i64
  %v21 = llvm.mlir.addressof @"slarp.variant-count" : !llvm.ptr
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.mlir.addressof @"slarp.type-variants" : !llvm.ptr
  %v23 = llvm.getelementptr %v22[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.mlir.addressof @"slarp.type-variants" : !llvm.ptr
  %v25 = llvm.getelementptr %v24[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 1 : i64
  %v28 = arith.addi %v26, %v27 : i64
  llvm.store %v28, %v23 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.end-variant"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.variant-count" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = arith.constant 1 : i64
  %v4 = arith.subi %v2, %v3 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.variant-fields" : !llvm.ptr
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  %v8 = llvm.getelementptr %v6[%v7] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = llvm.mlir.addressof @"slarp.variant-field" : !llvm.ptr
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v11[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = arith.subi %v10, %v14 : i64
  llvm.store %v15, %v8 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.define-struct"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v6 = func.call @"slarp.chain-len"(%v5) : (i64) -> i64
  %v7 = arith.constant 3 : i64
  %v8 = arith.cmpi ne, %v6, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  %v10 = arith.constant 1 : i1
  %v11 = arith.xori %v8, %v10 : i1
  scf.if %v11 {
  %v12 = func.call @"slarp.chain-len"(%v3) : (i64) -> i64
  %v13 = arith.constant 2 : i64
  %v14 = arith.remsi %v12, %v13 : i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi ne, %v14, %v15 : i64
  llvm.store %v16, %v9 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v9 : !llvm.ptr -> i1
  scf.if %v17 {
  %v18 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v19 = llvm.mlir.addressof @".str481" : !llvm.ptr
  func.call @"slarp.die"(%v18, %v19) : (i64, !llvm.ptr) -> ()
  }
  %v20 = arith.constant 0 : i64
  func.call @"slarp.add-variant"(%v2, %v20) : (i64, i64) -> ()
  scf.while : () -> () {
  %v21 = llvm.load %v4 : !llvm.ptr -> i64
  %v22 = arith.constant 0 : i64
  %v23 = arith.cmpi ne, %v21, %v22 : i64
  scf.condition(%v23)
  } do {
  %v24 = llvm.load %v4 : !llvm.ptr -> i64
  %v25 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v24, %v25) : (i64, i64) -> ()
  %v26 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v27 = llvm.load %v4 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.value"(%v27) : (i64) -> i64
  %v29 = llvm.getelementptr %v26[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v32 = llvm.load %v4 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.value"(%v32) : (i64) -> i64
  %v34 = llvm.getelementptr %v31[%v33] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v35 = llvm.load %v34 : !llvm.ptr -> i64
  %v36 = func.call @"slarp.find-field"(%v2, %v30, %v35) : (i64, i64, i64) -> i64
  %v37 = arith.constant 0 : i64
  %v38 = arith.cmpi sge, %v36, %v37 : i64
  scf.if %v38 {
  %v39 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v40 = llvm.mlir.addressof @".str482" : !llvm.ptr
  %v41 = llvm.load %v4 : !llvm.ptr -> i64
  %v42 = func.call @"slarp.value"(%v41) : (i64) -> i64
  func.call @"slarp.die-sym"(%v39, %v40, %v42) : (i64, !llvm.ptr, i64) -> ()
  }
  %v43 = llvm.load %v4 : !llvm.ptr -> i64
  %v44 = func.call @"slarp.value"(%v43) : (i64) -> i64
  %v45 = llvm.load %v4 : !llvm.ptr -> i64
  %v46 = func.call @"slarp.next"(%v45) : (i64) -> i64
  func.call @"slarp.add-field"(%v2, %v44, %v46) : (i64, i64, i64) -> ()
  %v47 = llvm.load %v4 : !llvm.ptr -> i64
  %v48 = func.call @"slarp.next"(%v47) : (i64) -> i64
  %v49 = func.call @"slarp.next"(%v48) : (i64) -> i64
  llvm.store %v49, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.call @"slarp.end-variant"() : () -> ()
  func.return
}
func.func private @"slarp.define-sum"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v71 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.constant 0 : i64
  %v7 = arith.cmpi ne, %v5, %v6 : i64
  scf.condition(%v7)
  } do {
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = func.call @"slarp.kind"(%v8) : (i64) -> i64
  %v10 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi eq, %v9, %v11 : i64
  scf.if %v12 {
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.value"(%v13) : (i64) -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  } else {
  %v16 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v16, %v15 : i64, !llvm.ptr
  }
  %v17 = llvm.load %v15 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v19, %v20) : (i64, i64) -> ()
  %v21 = llvm.load %v4 : !llvm.ptr -> i64
  %v22 = func.call @"slarp.kind"(%v21) : (i64) -> i64
  %v23 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.cmpi eq, %v22, %v24 : i64
  llvm.store %v25, %v26 : i1, !llvm.ptr
  scf.if %v25 {
  %v27 = llvm.load %v18 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.chain-len"(%v27) : (i64) -> i64
  %v29 = arith.constant 2 : i64
  %v30 = arith.cmpi ne, %v28, %v29 : i64
  llvm.store %v30, %v31 : i1, !llvm.ptr
  %v32 = arith.constant 1 : i1
  %v33 = arith.xori %v30, %v32 : i1
  scf.if %v33 {
  %v34 = llvm.load %v18 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.next"(%v34) : (i64) -> i64
  %v36 = func.call @"slarp.kind"(%v35) : (i64) -> i64
  %v37 = llvm.mlir.addressof @"slarp.k-arr" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = arith.cmpi ne, %v36, %v38 : i64
  llvm.store %v39, %v31 : i1, !llvm.ptr
  }
  %v40 = llvm.load %v31 : !llvm.ptr -> i1
  llvm.store %v40, %v26 : i1, !llvm.ptr
  }
  %v41 = llvm.load %v26 : !llvm.ptr -> i1
  scf.if %v41 {
  %v42 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v43 = llvm.mlir.addressof @".str483" : !llvm.ptr
  func.call @"slarp.die"(%v42, %v43) : (i64, !llvm.ptr) -> ()
  }
  %v44 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v45 = llvm.load %v18 : !llvm.ptr -> i64
  %v46 = func.call @"slarp.value"(%v45) : (i64) -> i64
  %v47 = llvm.getelementptr %v44[%v46] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  %v49 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v50 = llvm.load %v18 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.value"(%v50) : (i64) -> i64
  %v52 = llvm.getelementptr %v49[%v51] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v53 = llvm.load %v52 : !llvm.ptr -> i64
  %v54 = func.call @"slarp.find-variant"(%v2, %v48, %v53) : (i64, i64, i64) -> i64
  %v55 = arith.constant 0 : i64
  %v56 = arith.cmpi sge, %v54, %v55 : i64
  scf.if %v56 {
  %v57 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v58 = llvm.mlir.addressof @".str484" : !llvm.ptr
  %v59 = llvm.load %v18 : !llvm.ptr -> i64
  %v60 = func.call @"slarp.value"(%v59) : (i64) -> i64
  func.call @"slarp.die-sym"(%v57, %v58, %v60) : (i64, !llvm.ptr, i64) -> ()
  }
  %v61 = llvm.load %v18 : !llvm.ptr -> i64
  %v62 = func.call @"slarp.value"(%v61) : (i64) -> i64
  func.call @"slarp.add-variant"(%v2, %v62) : (i64, i64) -> ()
  %v63 = llvm.load %v4 : !llvm.ptr -> i64
  %v64 = func.call @"slarp.kind"(%v63) : (i64) -> i64
  %v65 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v66 = llvm.load %v65 : !llvm.ptr -> i64
  %v67 = arith.cmpi eq, %v64, %v66 : i64
  scf.if %v67 {
  %v68 = llvm.load %v18 : !llvm.ptr -> i64
  %v69 = func.call @"slarp.next"(%v68) : (i64) -> i64
  %v70 = func.call @"slarp.value"(%v69) : (i64) -> i64
  llvm.store %v70, %v71 : i64, !llvm.ptr
  scf.while : () -> () {
  %v72 = llvm.load %v71 : !llvm.ptr -> i64
  %v73 = arith.constant 0 : i64
  %v74 = arith.cmpi ne, %v72, %v73 : i64
  scf.condition(%v74)
  } do {
  %v75 = arith.constant 0 : i64
  %v76 = llvm.load %v71 : !llvm.ptr -> i64
  func.call @"slarp.add-field"(%v2, %v75, %v76) : (i64, i64, i64) -> ()
  %v77 = llvm.load %v71 : !llvm.ptr -> i64
  %v78 = func.call @"slarp.next"(%v77) : (i64) -> i64
  llvm.store %v78, %v71 : i64, !llvm.ptr
  scf.yield
  }
  }
  func.call @"slarp.end-variant"() : () -> ()
  %v79 = llvm.load %v4 : !llvm.ptr -> i64
  %v80 = func.call @"slarp.next"(%v79) : (i64) -> i64
  llvm.store %v80, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.define-type"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.sym-typedef" : !llvm.ptr
  %v6 = llvm.load %v4 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.value"(%v6) : (i64) -> i64
  %v8 = llvm.getelementptr %v5[%v7] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.type-variant" : !llvm.ptr
  %v12 = llvm.load %v10 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v11[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.mlir.addressof @"slarp.variant-count" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v13 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.type-field" : !llvm.ptr
  %v17 = llvm.load %v10 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v16[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v19 = llvm.mlir.addressof @"slarp.field-count" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v18 : i64, !llvm.ptr
  %v21 = llvm.load %v10 : !llvm.ptr -> i64
  %v22 = func.call @"slarp.ty-kind"(%v21) : (i64) -> i64
  %v23 = llvm.mlir.addressof @"slarp.ty-struct" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.cmpi eq, %v22, %v24 : i64
  scf.if %v25 {
  %v26 = llvm.load %v10 : !llvm.ptr -> i64
  %v27 = llvm.load %v4 : !llvm.ptr -> i64
  %v28 = func.call @"slarp.next"(%v27) : (i64) -> i64
  %v29 = func.call @"slarp.value"(%v28) : (i64) -> i64
  func.call @"slarp.define-struct"(%v1, %v26, %v29) : (i64, i64, i64) -> ()
  } else {
  %v30 = llvm.load %v10 : !llvm.ptr -> i64
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  %v32 = func.call @"slarp.next"(%v31) : (i64) -> i64
  func.call @"slarp.define-sum"(%v1, %v30, %v32) : (i64, i64, i64) -> ()
  }
  %v33 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.layout-type"(%v33) : (i64) -> ()
  %v34 = llvm.mlir.addressof @"slarp.type-done" : !llvm.ptr
  %v35 = llvm.load %v10 : !llvm.ptr -> i64
  %v36 = llvm.getelementptr %v34[%v35] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v37 = arith.constant 1 : i1
  llvm.store %v37, %v36 : i1, !llvm.ptr
  func.return
}
func.func private @"slarp.define"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v48 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v73 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v75 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v81 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v84 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v114 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v138 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.value"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = func.call @"slarp.next"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v7 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.defining-type"(%v11) : (i64) -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.ty-arg"(%v14) : (i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = arith.constant 0 : i64
  %v18 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = arith.constant 0 : i64
  %v20 = llvm.mlir.addressof @"slarp.arg-count" : !llvm.ptr
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = arith.constant 1 : i64
  %v22 = llvm.mlir.addressof @"slarp.val-count" : !llvm.ptr
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = arith.constant 0 : i64
  %v24 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v7 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @".str485" : !llvm.ptr
  %v27 = func.call @"slarp.sym-is"(%v25, %v26) : (i64, !llvm.ptr) -> i1
  scf.if %v27 {
  %v28 = llvm.mlir.addressof @".str486" : !llvm.ptr
  llvm.store %v28, %v29 : !llvm.ptr, !llvm.ptr
  } else {
  %v30 = llvm.mlir.addressof @".str487" : !llvm.ptr
  llvm.store %v30, %v29 : !llvm.ptr, !llvm.ptr
  }
  %v31 = llvm.load %v29 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.emit"(%v31) : (!llvm.ptr) -> ()
  %v32 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.emit-defining-link"(%v32) : (i64) -> ()
  %v33 = arith.constant 40 : i8
  func.call @"slarp.put"(%v33) : (i8) -> ()
  %v34 = llvm.load %v10 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.value"(%v34) : (i64) -> i64
  llvm.store %v35, %v36 : i64, !llvm.ptr
  %v37 = arith.constant 0 : i64
  llvm.store %v37, %v38 : i64, !llvm.ptr
  scf.while : () -> () {
  %v39 = llvm.load %v36 : !llvm.ptr -> i64
  %v40 = arith.constant 0 : i64
  %v41 = arith.cmpi ne, %v39, %v40 : i64
  scf.condition(%v41)
  } do {
  %v42 = llvm.load %v36 : !llvm.ptr -> i64
  %v43 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect-name"(%v42, %v43) : (i64, i64) -> ()
  %v44 = llvm.load %v13 : !llvm.ptr -> i64
  %v45 = llvm.load %v38 : !llvm.ptr -> i64
  %v46 = func.call @"slarp.param-of"(%v44, %v45) : (i64, i64) -> i64
  %v47 = func.call @"slarp.new-val"(%v46) : (i64) -> i64
  llvm.store %v47, %v48 : i64, !llvm.ptr
  %v49 = llvm.load %v48 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v49) : (i64) -> ()
  %v50 = llvm.mlir.addressof @".str488" : !llvm.ptr
  func.call @"slarp.emit"(%v50) : (!llvm.ptr) -> ()
  %v51 = llvm.load %v48 : !llvm.ptr -> i64
  %v52 = func.call @"slarp.type-of"(%v51) : (i64) -> i64
  func.call @"slarp.emit-type"(%v52) : (i64) -> ()
  %v53 = llvm.load %v36 : !llvm.ptr -> i64
  %v54 = func.call @"slarp.next"(%v53) : (i64) -> i64
  llvm.store %v54, %v36 : i64, !llvm.ptr
  %v55 = llvm.load %v38 : !llvm.ptr -> i64
  %v56 = arith.constant 1 : i64
  %v57 = arith.addi %v55, %v56 : i64
  llvm.store %v57, %v38 : i64, !llvm.ptr
  %v58 = llvm.load %v36 : !llvm.ptr -> i64
  %v59 = arith.constant 0 : i64
  %v60 = arith.cmpi ne, %v58, %v59 : i64
  scf.if %v60 {
  %v61 = llvm.mlir.addressof @".str489" : !llvm.ptr
  func.call @"slarp.emit"(%v61) : (!llvm.ptr) -> ()
  }
  scf.yield
  }
  %v62 = llvm.mlir.addressof @".str490" : !llvm.ptr
  func.call @"slarp.emit"(%v62) : (!llvm.ptr) -> ()
  %v63 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v63) : (i64) -> ()
  %v64 = llvm.load %v7 : !llvm.ptr -> i64
  %v65 = llvm.mlir.addressof @".str491" : !llvm.ptr
  %v66 = func.call @"slarp.sym-is"(%v64, %v65) : (i64, !llvm.ptr) -> i1
  scf.if %v66 {
  %v67 = llvm.mlir.addressof @".str492" : !llvm.ptr
  func.call @"slarp.emit"(%v67) : (!llvm.ptr) -> ()
  } else {
  func.call @"slarp.emit-internal"() : () -> ()
  }
  %v68 = llvm.mlir.addressof @".str493" : !llvm.ptr
  func.call @"slarp.emit"(%v68) : (!llvm.ptr) -> ()
  %v69 = arith.constant 1 : i1
  %v70 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v69, %v70 : i1, !llvm.ptr
  %v71 = llvm.load %v10 : !llvm.ptr -> i64
  %v72 = func.call @"slarp.value"(%v71) : (i64) -> i64
  llvm.store %v72, %v73 : i64, !llvm.ptr
  %v74 = arith.constant 1 : i64
  llvm.store %v74, %v75 : i64, !llvm.ptr
  scf.while : () -> () {
  %v76 = llvm.load %v73 : !llvm.ptr -> i64
  %v77 = arith.constant 0 : i64
  %v78 = arith.cmpi ne, %v76, %v77 : i64
  scf.condition(%v78)
  } do {
  %v79 = llvm.load %v75 : !llvm.ptr -> i64
  %v80 = func.call @"slarp.type-of"(%v79) : (i64) -> i64
  llvm.store %v80, %v81 : i64, !llvm.ptr
  %v82 = llvm.load %v81 : !llvm.ptr -> i64
  %v83 = func.call @"slarp.managed"(%v82) : (i64) -> i1
  llvm.store %v83, %v84 : i1, !llvm.ptr
  %v85 = arith.constant 1 : i1
  %v86 = arith.xori %v83, %v85 : i1
  scf.if %v86 {
  %v87 = llvm.load %v81 : !llvm.ptr -> i64
  %v88 = func.call @"slarp.is-data"(%v87) : (i64) -> i1
  llvm.store %v88, %v84 : i1, !llvm.ptr
  }
  %v89 = llvm.load %v84 : !llvm.ptr -> i1
  scf.if %v89 {
  %v90 = llvm.load %v73 : !llvm.ptr -> i64
  %v91 = func.call @"slarp.value"(%v90) : (i64) -> i64
  %v92 = llvm.load %v75 : !llvm.ptr -> i64
  func.call @"slarp.bind-value"(%v91, %v92) : (i64, i64) -> ()
  %v93 = llvm.mlir.addressof @"slarp.env-mut" : !llvm.ptr
  %v94 = llvm.mlir.addressof @"slarp.env-count" : !llvm.ptr
  %v95 = llvm.load %v94 : !llvm.ptr -> i64
  %v96 = arith.constant 1 : i64
  %v97 = arith.subi %v95, %v96 : i64
  %v98 = llvm.getelementptr %v93[%v97] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v99 = arith.constant 0 : i1
  llvm.store %v99, %v98 : i1, !llvm.ptr
  } else {
  %v100 = llvm.load %v73 : !llvm.ptr -> i64
  %v101 = func.call @"slarp.value"(%v100) : (i64) -> i64
  %v102 = llvm.load %v75 : !llvm.ptr -> i64
  %v103 = llvm.load %v81 : !llvm.ptr -> i64
  %v104 = arith.constant 0 : i1
  %v105 = arith.constant 0 : i1
  func.call @"slarp.push-env"(%v101, %v102, %v103, %v104, %v105) : (i64, i64, i64, i1, i1) -> ()
  }
  %v106 = llvm.load %v73 : !llvm.ptr -> i64
  %v107 = func.call @"slarp.next"(%v106) : (i64) -> i64
  llvm.store %v107, %v73 : i64, !llvm.ptr
  %v108 = llvm.load %v75 : !llvm.ptr -> i64
  %v109 = arith.constant 1 : i64
  %v110 = arith.addi %v108, %v109 : i64
  llvm.store %v110, %v75 : i64, !llvm.ptr
  scf.yield
  }
  %v111 = llvm.load %v10 : !llvm.ptr -> i64
  %v112 = func.call @"slarp.next"(%v111) : (i64) -> i64
  %v113 = func.call @"slarp.gen"(%v112) : (i64) -> i64
  llvm.store %v113, %v114 : i64, !llvm.ptr
  %v115 = llvm.load %v16 : !llvm.ptr -> i64
  %v116 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v117 = llvm.load %v116 : !llvm.ptr -> i64
  %v118 = arith.cmpi eq, %v115, %v117 : i64
  scf.if %v118 {
  %v119 = llvm.load %v114 : !llvm.ptr -> i64
  func.call @"slarp.drop-value"(%v119) : (i64) -> ()
  %v120 = arith.constant 0 : i64
  %v121 = arith.constant 0 : i64
  %v122 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v120, %v121, %v122) : (i64, i64, i64) -> ()
  %v123 = llvm.mlir.addressof @".str494" : !llvm.ptr
  func.call @"slarp.emit"(%v123) : (!llvm.ptr) -> ()
  } else {
  %v124 = llvm.load %v114 : !llvm.ptr -> i64
  %v125 = llvm.load %v16 : !llvm.ptr -> i64
  %v126 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.expect"(%v124, %v125, %v126) : (i64, i64, i64) -> ()
  %v127 = arith.constant 0 : i64
  %v128 = llvm.load %v114 : !llvm.ptr -> i64
  %v129 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  func.call @"slarp.scope-end"(%v127, %v128, %v129) : (i64, i64, i64) -> ()
  %v130 = llvm.mlir.addressof @".str495" : !llvm.ptr
  func.call @"slarp.emit"(%v130) : (!llvm.ptr) -> ()
  %v131 = llvm.load %v114 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v131) : (i64) -> ()
  %v132 = llvm.mlir.addressof @".str496" : !llvm.ptr
  func.call @"slarp.emit"(%v132) : (!llvm.ptr) -> ()
  %v133 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.emit-type"(%v133) : (i64) -> ()
  %v134 = llvm.mlir.addressof @".str497" : !llvm.ptr
  func.call @"slarp.emit"(%v134) : (!llvm.ptr) -> ()
  }
  %v135 = arith.constant 0 : i1
  %v136 = llvm.mlir.addressof @"slarp.to-body" : !llvm.ptr
  llvm.store %v135, %v136 : i1, !llvm.ptr
  %v137 = arith.constant 0 : i64
  llvm.store %v137, %v138 : i64, !llvm.ptr
  scf.while : () -> () {
  %v139 = llvm.load %v138 : !llvm.ptr -> i64
  %v140 = llvm.mlir.addressof @"slarp.body-len" : !llvm.ptr
  %v141 = llvm.load %v140 : !llvm.ptr -> i64
  %v142 = arith.cmpi slt, %v139, %v141 : i64
  scf.condition(%v142)
  } do {
  %v143 = llvm.mlir.addressof @"slarp.body" : !llvm.ptr
  %v144 = llvm.load %v138 : !llvm.ptr -> i64
  %v145 = llvm.getelementptr %v143[%v144] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v146 = llvm.load %v145 : !llvm.ptr -> i8
  func.call @"slarp.put"(%v146) : (i8) -> ()
  %v147 = llvm.load %v138 : !llvm.ptr -> i64
  %v148 = arith.constant 1 : i64
  %v149 = arith.addi %v147, %v148 : i64
  llvm.store %v149, %v138 : i64, !llvm.ptr
  scf.yield
  }
  func.call @"slarp.emit-lambdas"() : () -> ()
  func.return
}
func.func private @"slarp.define-top"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"slarp.value"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.sym-fn" : !llvm.ptr
  %v9 = llvm.load %v7 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v8[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.constant 0 : i64
  %v15 = arith.cmpi eq, %v13, %v14 : i64
  llvm.store %v15, %v16 : i1, !llvm.ptr
  %v17 = arith.constant 1 : i1
  %v18 = arith.xori %v15, %v17 : i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v20 = llvm.load %v12 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = arith.cmpi ne, %v22, %v1 : i64
  llvm.store %v23, %v16 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v16 : !llvm.ptr -> i1
  scf.if %v24 {
  %v25 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v26 = llvm.mlir.addressof @".str498" : !llvm.ptr
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v25, %v26, %v27) : (i64, !llvm.ptr, i64) -> ()
  }
  %v28 = llvm.load %v12 : !llvm.ptr -> i64
  %v29 = llvm.load %v4 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.next"(%v29) : (i64) -> i64
  func.call @"slarp.check-params"(%v1, %v28, %v30) : (i64, i64, i64) -> ()
  %v31 = llvm.mlir.addressof @"slarp.fn-state" : !llvm.ptr
  %v32 = llvm.load %v12 : !llvm.ptr -> i64
  %v33 = llvm.getelementptr %v31[%v32] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.constant 0 : i64
  %v36 = arith.cmpi eq, %v34, %v35 : i64
  scf.if %v36 {
  %v37 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.infer-scheme"(%v37) : (i64) -> ()
  }
  %v38 = llvm.mlir.addressof @"slarp.fn-generic" : !llvm.ptr
  %v39 = llvm.load %v12 : !llvm.ptr -> i64
  %v40 = llvm.getelementptr %v38[%v39] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v41 = llvm.load %v40 : !llvm.ptr -> i1
  scf.if %v41 {
  %v42 = llvm.load %v7 : !llvm.ptr -> i64
  %v43 = llvm.mlir.addressof @".str499" : !llvm.ptr
  %v44 = func.call @"slarp.sym-is"(%v42, %v43) : (i64, !llvm.ptr) -> i1
  scf.if %v44 {
  %v45 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v46 = llvm.mlir.addressof @".str500" : !llvm.ptr
  func.call @"slarp.die"(%v45, %v46) : (i64, !llvm.ptr) -> ()
  }
  %v47 = llvm.mlir.addressof @"slarp.fn-sigged" : !llvm.ptr
  %v48 = llvm.load %v12 : !llvm.ptr -> i64
  %v49 = llvm.getelementptr %v47[%v48] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v50 = llvm.load %v49 : !llvm.ptr -> i1
  scf.if %v50 {
  %v51 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.infer-check"(%v51) : (i64) -> ()
  }
  } else {
  %v52 = llvm.load %v12 : !llvm.ptr -> i64
  %v53 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v54 = llvm.load %v7 : !llvm.ptr -> i64
  %v55 = llvm.getelementptr %v53[%v54] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v56 = llvm.load %v55 : !llvm.ptr -> i64
  func.call @"slarp.infer-instance"(%v52, %v56) : (i64, i64) -> ()
  func.call @"slarp.define"(%v1) : (i64) -> ()
  func.call @"slarp.report-deferred"() : () -> ()
  }
  func.return
}
func.func private @"slarp.define-instances"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  scf.while : () -> () {
  %v1 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.inst-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 1 : i64
  %v6 = arith.subi %v4, %v5 : i64
  %v7 = arith.cmpi slt, %v2, %v6 : i64
  scf.condition(%v7)
  } do {
  %v8 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.constant 1 : i64
  %v11 = arith.addi %v9, %v10 : i64
  %v12 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.inst-fn" : !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v13[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"slarp.inst-type" : !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v18[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  func.call @"slarp.infer-instance"(%v17, %v22) : (i64, i64) -> ()
  %v23 = llvm.mlir.addressof @"slarp.fn-node" : !llvm.ptr
  %v24 = llvm.mlir.addressof @"slarp.inst-fn" : !llvm.ptr
  %v25 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v24[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v23[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  func.call @"slarp.define"(%v30) : (i64) -> ()
  func.call @"slarp.report-deferred"() : () -> ()
  scf.yield
  }
  %v31 = arith.constant 0 : i64
  %v32 = llvm.mlir.addressof @"slarp.cur-inst" : !llvm.ptr
  llvm.store %v31, %v32 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.check-defined"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v1 = arith.constant 0 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  scf.while : () -> () {
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"slarp.global-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v3, %v5 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"slarp.global-sym" : !llvm.ptr
  %v8 = llvm.load %v2 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.sym-defined" : !llvm.ptr
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v15 = llvm.load %v14 : !llvm.ptr -> i1
  %v16 = arith.constant 1 : i1
  %v17 = arith.xori %v15, %v16 : i1
  scf.if %v17 {
  %v18 = llvm.mlir.addressof @"slarp.sym-line" : !llvm.ptr
  %v19 = llvm.load %v11 : !llvm.ptr -> i64
  %v20 = llvm.getelementptr %v18[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @".str501" : !llvm.ptr
  %v23 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v21, %v22, %v23) : (i64, !llvm.ptr, i64) -> ()
  }
  %v24 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v25 = llvm.load %v11 : !llvm.ptr -> i64
  %v26 = llvm.getelementptr %v24[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = arith.cmpi eq, %v27, %v29 : i64
  llvm.store %v30, %v31 : i1, !llvm.ptr
  scf.if %v30 {
  %v32 = llvm.load %v11 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @".str502" : !llvm.ptr
  %v34 = func.call @"slarp.sym-is"(%v32, %v33) : (i64, !llvm.ptr) -> i1
  llvm.store %v34, %v31 : i1, !llvm.ptr
  }
  %v35 = llvm.load %v31 : !llvm.ptr -> i1
  scf.if %v35 {
  %v36 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.check-main"(%v36) : (i64) -> ()
  }
  %v37 = llvm.load %v2 : !llvm.ptr -> i64
  %v38 = arith.constant 1 : i64
  %v39 = arith.addi %v37, %v38 : i64
  llvm.store %v39, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.check-main"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v41 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.params-of"(%v6) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v5 : !llvm.ptr -> i64
  %v10 = func.call @"slarp.ty-arg"(%v9) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi ne, %v10, %v12 : i64
  llvm.store %v13, %v14 : i1, !llvm.ptr
  %v15 = arith.constant 1 : i1
  %v16 = arith.xori %v13, %v15 : i1
  scf.if %v16 {
  %v17 = llvm.load %v8 : !llvm.ptr -> i64
  %v18 = arith.constant 2 : i64
  %v19 = arith.cmpi sgt, %v17, %v18 : i64
  llvm.store %v19, %v14 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v14 : !llvm.ptr -> i1
  llvm.store %v20, %v21 : i1, !llvm.ptr
  %v22 = arith.constant 1 : i1
  %v23 = arith.xori %v20, %v22 : i1
  scf.if %v23 {
  %v24 = llvm.load %v8 : !llvm.ptr -> i64
  %v25 = arith.constant 0 : i64
  %v26 = arith.cmpi sgt, %v24, %v25 : i64
  llvm.store %v26, %v27 : i1, !llvm.ptr
  scf.if %v26 {
  %v28 = llvm.load %v5 : !llvm.ptr -> i64
  %v29 = arith.constant 0 : i64
  %v30 = func.call @"slarp.param-of"(%v28, %v29) : (i64, i64) -> i64
  %v31 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = arith.cmpi ne, %v30, %v32 : i64
  llvm.store %v33, %v27 : i1, !llvm.ptr
  }
  %v34 = llvm.load %v27 : !llvm.ptr -> i1
  llvm.store %v34, %v35 : i1, !llvm.ptr
  %v36 = arith.constant 1 : i1
  %v37 = arith.xori %v34, %v36 : i1
  scf.if %v37 {
  %v38 = llvm.load %v8 : !llvm.ptr -> i64
  %v39 = arith.constant 1 : i64
  %v40 = arith.cmpi sgt, %v38, %v39 : i64
  llvm.store %v40, %v41 : i1, !llvm.ptr
  scf.if %v40 {
  %v42 = llvm.load %v5 : !llvm.ptr -> i64
  %v43 = arith.constant 1 : i64
  %v44 = func.call @"slarp.param-of"(%v42, %v43) : (i64, i64) -> i64
  %v45 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v48 = llvm.load %v47 : !llvm.ptr -> i64
  %v49 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = func.call @"slarp.make-type"(%v48, %v50) : (i64, i64) -> i64
  %v52 = func.call @"slarp.make-type"(%v46, %v51) : (i64, i64) -> i64
  %v53 = arith.cmpi ne, %v44, %v52 : i64
  llvm.store %v53, %v41 : i1, !llvm.ptr
  }
  %v54 = llvm.load %v41 : !llvm.ptr -> i1
  llvm.store %v54, %v35 : i1, !llvm.ptr
  }
  %v55 = llvm.load %v35 : !llvm.ptr -> i1
  llvm.store %v55, %v21 : i1, !llvm.ptr
  }
  %v56 = llvm.load %v21 : !llvm.ptr -> i1
  scf.if %v56 {
  %v57 = llvm.mlir.addressof @"slarp.sym-line" : !llvm.ptr
  %v58 = llvm.getelementptr %v57[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v59 = llvm.load %v58 : !llvm.ptr -> i64
  %v60 = llvm.mlir.addressof @".str503" : !llvm.ptr
  %v61 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.die-type"(%v59, %v60, %v61) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func private @"slarp.emit-internal"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @".str504" : !llvm.ptr
  func.call @"slarp.emit"(%v1) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.begin-helper"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.val-count" : !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.make-type"(%v4, %v6) : (i64, i64) -> i64
  %v8 = func.call @"slarp.new-val"(%v7) : (i64) -> i64
  func.return %v8 : i64
}
func.func private @"slarp.emit-for-elements"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 0 : i64
  %v5 = func.call @"slarp.emit-const"(%v3, %v4) : (i64, i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.constant 1 : i64
  %v10 = func.call @"slarp.emit-const"(%v8, %v9) : (i64, i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = func.call @"slarp.new-val"(%v13) : (i64) -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @".str505" : !llvm.ptr
  func.call @"slarp.emit"(%v16) : (!llvm.ptr) -> ()
  %v17 = llvm.load %v15 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v17) : (i64) -> ()
  %v18 = llvm.mlir.addressof @".str506" : !llvm.ptr
  func.call @"slarp.emit"(%v18) : (!llvm.ptr) -> ()
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v19) : (i64) -> ()
  %v20 = llvm.mlir.addressof @".str507" : !llvm.ptr
  func.call @"slarp.emit"(%v20) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-val"(%v1) : (i64) -> ()
  %v21 = llvm.mlir.addressof @".str508" : !llvm.ptr
  func.call @"slarp.emit"(%v21) : (!llvm.ptr) -> ()
  %v22 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v22) : (i64) -> ()
  %v23 = llvm.mlir.addressof @".str509" : !llvm.ptr
  func.call @"slarp.emit"(%v23) : (!llvm.ptr) -> ()
  %v24 = llvm.load %v15 : !llvm.ptr -> i64
  func.return %v24 : i64
}
func.func private @"slarp.emit-drop-fn"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.begin-helper"() : () -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str510" : !llvm.ptr
  func.call @"slarp.emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v1) : (i64) -> ()
  %v5 = llvm.mlir.addressof @".str511" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v6 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v7 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.cmpi eq, %v6, %v8 : i64
  scf.if %v9 {
  %v10 = func.call @"slarp.ty-arg"(%v1) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.load %v11 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.make-type"(%v13, %v14) : (i64, i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.emit-load"(%v17, %v1) : (i64, i64) -> i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.constant 0 : i64
  %v22 = llvm.load %v16 : !llvm.ptr -> i64
  %v23 = func.call @"slarp.emit-extract"(%v20, %v21, %v22) : (i64, i64, i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  %v25 = llvm.load %v11 : !llvm.ptr -> i64
  %v26 = func.call @"slarp.managed"(%v25) : (i64) -> i1
  scf.if %v26 {
  %v27 = llvm.load %v19 : !llvm.ptr -> i64
  %v28 = arith.constant 1 : i64
  %v29 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = func.call @"slarp.emit-extract"(%v27, %v28, %v30) : (i64, i64, i64) -> i64
  %v32 = func.call @"slarp.emit-for-elements"(%v31) : (i64) -> i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  %v34 = llvm.load %v24 : !llvm.ptr -> i64
  %v35 = llvm.load %v33 : !llvm.ptr -> i64
  %v36 = llvm.load %v11 : !llvm.ptr -> i64
  %v37 = llvm.load %v16 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.emit-element"(%v34, %v35, %v36, %v37) : (i64, i64, i64, i64) -> i64
  %v39 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop"(%v38, %v39) : (i64, i64) -> ()
  %v40 = llvm.mlir.addressof @".str512" : !llvm.ptr
  func.call @"slarp.emit"(%v40) : (!llvm.ptr) -> ()
  }
  %v41 = llvm.mlir.addressof @".str513" : !llvm.ptr
  func.call @"slarp.emit"(%v41) : (!llvm.ptr) -> ()
  %v42 = llvm.load %v24 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v42) : (i64) -> ()
  %v43 = llvm.mlir.addressof @".str514" : !llvm.ptr
  func.call @"slarp.emit"(%v43) : (!llvm.ptr) -> ()
  } else {
  %v44 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop-data"(%v44, %v1) : (i64, i64) -> ()
  }
  %v45 = llvm.mlir.addressof @".str515" : !llvm.ptr
  func.call @"slarp.emit"(%v45) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-copy-array"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.ty-arg"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.make-type"(%v6, %v7) : (i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"slarp.emit-load"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.constant 0 : i64
  %v14 = llvm.load %v9 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.emit-extract"(%v12, %v13, %v14) : (i64, i64, i64) -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.load %v11 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = func.call @"slarp.emit-extract"(%v17, %v18, %v20) : (i64, i64, i64) -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = llvm.mlir.addressof @".str516" : !llvm.ptr
  %v26 = llvm.mlir.addressof @".str517" : !llvm.ptr
  %v27 = llvm.load %v22 : !llvm.ptr -> i64
  %v28 = llvm.load %v4 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.emit-size"(%v28) : (i64) -> i64
  %v30 = func.call @"slarp.emit-binary"(%v24, %v25, %v26, %v27, %v29) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  llvm.store %v30, %v31 : i64, !llvm.ptr
  %v32 = llvm.load %v9 : !llvm.ptr -> i64
  %v33 = func.call @"slarp.fresh"(%v32) : (i64) -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  %v35 = llvm.mlir.addressof @".str518" : !llvm.ptr
  func.call @"slarp.emit"(%v35) : (!llvm.ptr) -> ()
  %v36 = llvm.load %v31 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v36) : (i64) -> ()
  %v37 = llvm.mlir.addressof @".str519" : !llvm.ptr
  func.call @"slarp.emit"(%v37) : (!llvm.ptr) -> ()
  %v38 = llvm.load %v22 : !llvm.ptr -> i64
  %v39 = func.call @"slarp.emit-for-elements"(%v38) : (i64) -> i64
  llvm.store %v39, %v40 : i64, !llvm.ptr
  %v41 = llvm.load %v16 : !llvm.ptr -> i64
  %v42 = llvm.load %v40 : !llvm.ptr -> i64
  %v43 = llvm.load %v4 : !llvm.ptr -> i64
  %v44 = llvm.load %v9 : !llvm.ptr -> i64
  %v45 = func.call @"slarp.emit-element"(%v41, %v42, %v43, %v44) : (i64, i64, i64, i64) -> i64
  %v46 = llvm.load %v4 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.emit-copy"(%v45, %v46) : (i64, i64) -> i64
  %v48 = llvm.load %v34 : !llvm.ptr -> i64
  %v49 = llvm.load %v40 : !llvm.ptr -> i64
  %v50 = llvm.load %v4 : !llvm.ptr -> i64
  %v51 = llvm.load %v9 : !llvm.ptr -> i64
  %v52 = func.call @"slarp.emit-element"(%v48, %v49, %v50, %v51) : (i64, i64, i64, i64) -> i64
  func.call @"slarp.emit-store"(%v47, %v52) : (i64, i64) -> ()
  %v53 = llvm.mlir.addressof @".str520" : !llvm.ptr
  func.call @"slarp.emit"(%v53) : (!llvm.ptr) -> ()
  %v54 = llvm.load %v11 : !llvm.ptr -> i64
  %v55 = llvm.load %v34 : !llvm.ptr -> i64
  %v56 = arith.constant 0 : i64
  %v57 = func.call @"slarp.emit-insert"(%v54, %v55, %v56) : (i64, i64, i64) -> i64
  %v58 = llvm.load %v22 : !llvm.ptr -> i64
  %v59 = arith.constant 2 : i64
  %v60 = func.call @"slarp.emit-insert"(%v57, %v58, %v59) : (i64, i64, i64) -> i64
  func.return %v60 : i64
}
func.func private @"slarp.emit-copy-fn"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.begin-helper"() : () -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = arith.constant 0 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str521" : !llvm.ptr
  func.call @"slarp.emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v1) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str522" : !llvm.ptr
  func.call @"slarp.emit"(%v7) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v1) : (i64) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v8 = func.call @"slarp.ty-kind"(%v1) : (i64) -> i64
  %v9 = llvm.mlir.addressof @"slarp.ty-array" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi eq, %v8, %v10 : i64
  scf.if %v11 {
  %v12 = llvm.load %v3 : !llvm.ptr -> i64
  %v13 = func.call @"slarp.emit-copy-array"(%v12, %v1) : (i64, i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  } else {
  %v15 = llvm.load %v3 : !llvm.ptr -> i64
  %v16 = func.call @"slarp.emit-copy-data"(%v15, %v1) : (i64, i64) -> i64
  llvm.store %v16, %v14 : i64, !llvm.ptr
  }
  %v17 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v17, %v5 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @".str523" : !llvm.ptr
  func.call @"slarp.emit"(%v18) : (!llvm.ptr) -> ()
  %v19 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"slarp.emit-val"(%v19) : (i64) -> ()
  %v20 = llvm.mlir.addressof @".str524" : !llvm.ptr
  func.call @"slarp.emit"(%v20) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-type"(%v1) : (i64) -> ()
  %v21 = llvm.mlir.addressof @".str525" : !llvm.ptr
  func.call @"slarp.emit"(%v21) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.find-hook"(%v1: !llvm.ptr, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v33 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v51 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v59 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = arith.constant 0 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  scf.while : () -> () {
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.sym-count" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.cmpi slt, %v6, %v8 : i64
  llvm.store %v9, %v10 : i1, !llvm.ptr
  scf.if %v9 {
  %v11 = llvm.load %v5 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.sym-is"(%v11, %v1) : (i64, !llvm.ptr) -> i1
  %v13 = arith.constant 1 : i1
  %v14 = arith.xori %v12, %v13 : i1
  llvm.store %v14, %v10 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v10 : !llvm.ptr -> i1
  scf.condition(%v15)
  } do {
  %v16 = llvm.load %v5 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  llvm.store %v18, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v19 = llvm.load %v5 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @"slarp.sym-count" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.cmpi eq, %v19, %v21 : i64
  scf.if %v22 {
  %v23 = arith.constant -1 : i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  } else {
  %v25 = llvm.mlir.addressof @"slarp.sym-kind" : !llvm.ptr
  %v26 = llvm.load %v5 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = llvm.mlir.addressof @"slarp.g-fn" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = arith.cmpi ne, %v28, %v30 : i64
  scf.if %v31 {
  %v32 = arith.constant -1 : i64
  llvm.store %v32, %v33 : i64, !llvm.ptr
  } else {
  %v34 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v35 = llvm.load %v5 : !llvm.ptr -> i64
  %v36 = llvm.getelementptr %v34[%v35] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = func.call @"slarp.params-of"(%v37) : (i64) -> i64
  %v39 = arith.constant 1 : i64
  %v40 = arith.cmpi ne, %v38, %v39 : i64
  scf.if %v40 {
  %v41 = arith.constant -1 : i64
  llvm.store %v41, %v42 : i64, !llvm.ptr
  } else {
  %v43 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v44 = llvm.load %v5 : !llvm.ptr -> i64
  %v45 = llvm.getelementptr %v43[%v44] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = arith.constant 0 : i64
  %v48 = func.call @"slarp.param-of"(%v46, %v47) : (i64, i64) -> i64
  %v49 = arith.cmpi ne, %v48, %v2 : i64
  scf.if %v49 {
  %v50 = arith.constant -1 : i64
  llvm.store %v50, %v51 : i64, !llvm.ptr
  } else {
  %v52 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v53 = llvm.load %v5 : !llvm.ptr -> i64
  %v54 = llvm.getelementptr %v52[%v53] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v55 = llvm.load %v54 : !llvm.ptr -> i64
  %v56 = func.call @"slarp.ty-arg"(%v55) : (i64) -> i64
  %v57 = arith.cmpi ne, %v56, %v3 : i64
  scf.if %v57 {
  %v58 = arith.constant -1 : i64
  llvm.store %v58, %v59 : i64, !llvm.ptr
  } else {
  %v60 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v60, %v59 : i64, !llvm.ptr
  }
  %v61 = llvm.load %v59 : !llvm.ptr -> i64
  llvm.store %v61, %v51 : i64, !llvm.ptr
  }
  %v62 = llvm.load %v51 : !llvm.ptr -> i64
  llvm.store %v62, %v42 : i64, !llvm.ptr
  }
  %v63 = llvm.load %v42 : !llvm.ptr -> i64
  llvm.store %v63, %v33 : i64, !llvm.ptr
  }
  %v64 = llvm.load %v33 : !llvm.ptr -> i64
  llvm.store %v64, %v24 : i64, !llvm.ptr
  }
  %v65 = llvm.load %v24 : !llvm.ptr -> i64
  func.return %v65 : i64
}
func.func private @"slarp.emit-array-support"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.ty-ptr" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.t-byte" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"slarp.make-type"(%v2, %v4) : (i64, i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @".str526" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.t-int" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  %v11 = func.call @"slarp.find-hook"(%v7, %v9, %v10) : (!llvm.ptr, i64, i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @".str527" : !llvm.ptr
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.t-unit" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = func.call @"slarp.find-hook"(%v13, %v14, %v16) : (!llvm.ptr, i64, i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v12 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi slt, %v19, %v20 : i64
  llvm.store %v21, %v22 : i1, !llvm.ptr
  %v23 = arith.constant 1 : i1
  %v24 = arith.xori %v21, %v23 : i1
  scf.if %v24 {
  %v25 = llvm.load %v18 : !llvm.ptr -> i64
  %v26 = arith.constant 0 : i64
  %v27 = arith.cmpi slt, %v25, %v26 : i64
  llvm.store %v27, %v22 : i1, !llvm.ptr
  }
  %v28 = llvm.load %v22 : !llvm.ptr -> i1
  scf.if %v28 {
  %v29 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = llvm.mlir.addressof @".str528" : !llvm.ptr
  func.call @"slarp.die"(%v30, %v31) : (i64, !llvm.ptr) -> ()
  }
  %v32 = llvm.mlir.addressof @".str529" : !llvm.ptr
  func.call @"slarp.emit"(%v32) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v33 = llvm.mlir.addressof @".str530" : !llvm.ptr
  func.call @"slarp.emit"(%v33) : (!llvm.ptr) -> ()
  %v34 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.emit-link"(%v34) : (i64) -> ()
  %v35 = llvm.mlir.addressof @".str531" : !llvm.ptr
  func.call @"slarp.emit"(%v35) : (!llvm.ptr) -> ()
  %v36 = llvm.mlir.addressof @".str532" : !llvm.ptr
  func.call @"slarp.emit"(%v36) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v37 = llvm.mlir.addressof @".str533" : !llvm.ptr
  func.call @"slarp.emit"(%v37) : (!llvm.ptr) -> ()
  %v38 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.emit-link"(%v38) : (i64) -> ()
  %v39 = llvm.mlir.addressof @".str534" : !llvm.ptr
  func.call @"slarp.emit"(%v39) : (!llvm.ptr) -> ()
  %v40 = llvm.mlir.addressof @".str535" : !llvm.ptr
  func.call @"slarp.emit"(%v40) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v41 = llvm.mlir.addressof @".str536" : !llvm.ptr
  func.call @"slarp.emit"(%v41) : (!llvm.ptr) -> ()
  %v42 = llvm.mlir.addressof @".str537" : !llvm.ptr
  func.call @"slarp.emit"(%v42) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-internal"() : () -> ()
  %v43 = llvm.mlir.addressof @".str538" : !llvm.ptr
  func.call @"slarp.emit"(%v43) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.emit-type-functions"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v1 = arith.constant 4 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.first-array-line" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 0 : i64
  %v6 = arith.cmpi ne, %v4, %v5 : i64
  scf.if %v6 {
  func.call @"slarp.emit-array-support"() : () -> ()
  }
  scf.while : () -> () {
  %v7 = llvm.load %v2 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"slarp.type-count" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.cmpi slt, %v7, %v9 : i64
  scf.condition(%v10)
  } do {
  %v11 = llvm.load %v2 : !llvm.ptr -> i64
  %v12 = func.call @"slarp.managed"(%v11) : (i64) -> i1
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = llvm.load %v2 : !llvm.ptr -> i64
  %v15 = func.call @"slarp.ty-kind"(%v14) : (i64) -> i64
  %v16 = llvm.mlir.addressof @"slarp.ty-fn" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = arith.cmpi ne, %v15, %v17 : i64
  llvm.store %v18, %v13 : i1, !llvm.ptr
  }
  %v19 = llvm.load %v13 : !llvm.ptr -> i1
  scf.if %v19 {
  %v20 = llvm.load %v2 : !llvm.ptr -> i64
  func.call @"slarp.emit-drop-fn"(%v20) : (i64) -> ()
  %v21 = llvm.load %v2 : !llvm.ptr -> i64
  func.call @"slarp.emit-copy-fn"(%v21) : (i64) -> ()
  }
  %v22 = llvm.load %v2 : !llvm.ptr -> i64
  %v23 = arith.constant 1 : i64
  %v24 = arith.addi %v22, %v23 : i64
  llvm.store %v24, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.call @"slarp.emit-fn-support"() : () -> ()
  func.return
}
func.func private @"slarp.unescape"(%v1: i8, %v2: i64) -> i8 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i8 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i8 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i8 : (i64) -> !llvm.ptr
  %v3 = arith.constant 110 : i8
  %v4 = arith.cmpi eq, %v1, %v3 : i8
  scf.if %v4 {
  %v5 = arith.constant 10 : i8
  llvm.store %v5, %v6 : i8, !llvm.ptr
  } else {
  %v7 = arith.constant 116 : i8
  %v8 = arith.cmpi eq, %v1, %v7 : i8
  scf.if %v8 {
  %v9 = arith.constant 9 : i8
  llvm.store %v9, %v10 : i8, !llvm.ptr
  } else {
  %v11 = arith.constant 34 : i8
  %v12 = arith.cmpi eq, %v1, %v11 : i8
  llvm.store %v12, %v13 : i1, !llvm.ptr
  %v14 = arith.constant 1 : i1
  %v15 = arith.xori %v12, %v14 : i1
  scf.if %v15 {
  %v16 = arith.constant 92 : i8
  %v17 = arith.cmpi eq, %v1, %v16 : i8
  llvm.store %v17, %v13 : i1, !llvm.ptr
  }
  %v18 = llvm.load %v13 : !llvm.ptr -> i1
  scf.if %v18 {
  llvm.store %v1, %v19 : i8, !llvm.ptr
  } else {
  %v20 = llvm.mlir.addressof @".str539" : !llvm.ptr
  func.call @"slarp.die"(%v2, %v20) : (i64, !llvm.ptr) -> ()
  llvm.store %v1, %v19 : i8, !llvm.ptr
  }
  %v21 = llvm.load %v19 : !llvm.ptr -> i8
  llvm.store %v21, %v10 : i8, !llvm.ptr
  }
  %v22 = llvm.load %v10 : !llvm.ptr -> i8
  llvm.store %v22, %v6 : i8, !llvm.ptr
  }
  %v23 = llvm.load %v6 : !llvm.ptr -> i8
  func.return %v23 : i8
}
func.func private @"slarp.emit-string-global"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.value"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.addi %v5, %v8 : i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @".str540" : !llvm.ptr
  func.call @"slarp.emit"(%v11) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-int"(%v1) : (i64) -> ()
  %v12 = llvm.mlir.addressof @".str541" : !llvm.ptr
  func.call @"slarp.emit"(%v12) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = llvm.load %v10 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v13, %v14 : i64
  scf.condition(%v15)
  } do {
  %v16 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v16[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v19 = llvm.load %v18 : !llvm.ptr -> i8
  %v20 = arith.constant 92 : i8
  %v21 = arith.cmpi eq, %v19, %v20 : i8
  scf.if %v21 {
  %v22 = llvm.load %v4 : !llvm.ptr -> i64
  %v23 = arith.constant 1 : i64
  %v24 = arith.addi %v22, %v23 : i64
  llvm.store %v24, %v4 : i64, !llvm.ptr
  %v25 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v26 = llvm.load %v4 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v28 = llvm.load %v27 : !llvm.ptr -> i8
  %v29 = func.call @"slarp.line-of"(%v2) : (i64) -> i64
  %v30 = func.call @"slarp.unescape"(%v28, %v29) : (i8, i64) -> i8
  func.call @"slarp.emit-escaped"(%v30) : (i8) -> ()
  } else {
  %v31 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v32 = llvm.load %v4 : !llvm.ptr -> i64
  %v33 = llvm.getelementptr %v31[%v32] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v34 = llvm.load %v33 : !llvm.ptr -> i8
  func.call @"slarp.emit-escaped"(%v34) : (i8) -> ()
  }
  %v35 = llvm.load %v4 : !llvm.ptr -> i64
  %v36 = arith.constant 1 : i64
  %v37 = arith.addi %v35, %v36 : i64
  llvm.store %v37, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v38 = llvm.mlir.addressof @".str542" : !llvm.ptr
  func.call @"slarp.emit"(%v38) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.read-source"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = arith.constant 1 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  scf.while : () -> () {
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi sgt, %v3, %v4 : i64
  scf.condition(%v5)
  } do {
  %v6 = arith.constant 0 : i64
  %v7 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.mlir.addressof @"slarp.max-src" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.constant 1 : i64
  %v14 = arith.addi %v12, %v13 : i64
  %v15 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.subi %v14, %v16 : i64
  %v18 = func.call @"read"(%v6, %v10, %v17) : (i64, !llvm.ptr, i64) -> i64
  llvm.store %v18, %v2 : i64, !llvm.ptr
  %v19 = llvm.load %v2 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi slt, %v19, %v20 : i64
  scf.if %v21 {
  %v22 = llvm.mlir.addressof @".str543" : !llvm.ptr
  func.call @"slarp.fatal"(%v22) : (!llvm.ptr) -> ()
  }
  %v23 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = llvm.load %v2 : !llvm.ptr -> i64
  %v26 = arith.addi %v24, %v25 : i64
  %v27 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  llvm.store %v26, %v27 : i64, !llvm.ptr
  %v28 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = llvm.mlir.addressof @"slarp.max-src" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = arith.constant 1 : i64
  %v33 = arith.addi %v31, %v32 : i64
  func.call @"slarp.check-room"(%v29, %v33) : (i64, i64) -> ()
  scf.yield
  }
  func.return
}
func.func private @"slarp.name-node"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.k-str" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.sym-off" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.new-node"(%v4, %v7, %v2) : (i64, i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v11 = llvm.load %v9 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v10[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.mlir.addressof @"slarp.sym-len" : !llvm.ptr
  %v14 = llvm.getelementptr %v13[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v12 : i64, !llvm.ptr
  %v16 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v16 : i64
}
func.func private @"slarp.link-is"(%v1: i64, %v2: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.source-is"(%v3, %v6, %v2) : (i64, i64, !llvm.ptr) -> i1
  func.return %v7 : i1
}
func.func private @"slarp.source-starts"(%v1: i64, %v2: i64, %v3: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"slarp.str-len"(%v3) : (!llvm.ptr) -> i64
  %v5 = arith.cmpi sge, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  scf.if %v5 {
  %v7 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v9 = func.call @"slarp.str-len"(%v3) : (!llvm.ptr) -> i64
  %v10 = func.call @"slarp.same-bytes"(%v8, %v3, %v9) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v10, %v6 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v6 : !llvm.ptr -> i1
  func.return %v11 : i1
}
func.func private @"slarp.link-starts"(%v1: i64, %v2: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"slarp.source-starts"(%v3, %v6, %v2) : (i64, i64, !llvm.ptr) -> i1
  func.return %v7 : i1
}
func.func private @"slarp.find-link"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.sym-link" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = arith.constant 0 : i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant -1 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  scf.while : () -> () {
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi slt, %v10, %v11 : i64
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = llvm.load %v7 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"slarp.global-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.cmpi slt, %v14, %v16 : i64
  llvm.store %v17, %v13 : i1, !llvm.ptr
  }
  %v18 = llvm.load %v13 : !llvm.ptr -> i1
  scf.condition(%v18)
  } do {
  %v19 = llvm.mlir.addressof @"slarp.global-sym" : !llvm.ptr
  %v20 = llvm.load %v7 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.mlir.addressof @"slarp.sym-link" : !llvm.ptr
  %v25 = llvm.load %v23 : !llvm.ptr -> i64
  %v26 = llvm.getelementptr %v24[%v25] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v23 : !llvm.ptr -> i64
  %v30 = arith.cmpi ne, %v29, %v1 : i64
  llvm.store %v30, %v31 : i1, !llvm.ptr
  scf.if %v30 {
  %v32 = llvm.load %v28 : !llvm.ptr -> i64
  %v33 = arith.constant 0 : i64
  %v34 = arith.cmpi ne, %v32, %v33 : i64
  llvm.store %v34, %v31 : i1, !llvm.ptr
  }
  %v35 = llvm.load %v31 : !llvm.ptr -> i1
  llvm.store %v35, %v36 : i1, !llvm.ptr
  scf.if %v35 {
  %v37 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v38 = llvm.load %v28 : !llvm.ptr -> i64
  %v39 = llvm.getelementptr %v37[%v38] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  %v41 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v42 = llvm.load %v5 : !llvm.ptr -> i64
  %v43 = llvm.getelementptr %v41[%v42] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = arith.cmpi eq, %v40, %v44 : i64
  llvm.store %v45, %v46 : i1, !llvm.ptr
  scf.if %v45 {
  %v47 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v48 = llvm.load %v28 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.value"(%v48) : (i64) -> i64
  %v50 = llvm.getelementptr %v47[%v49] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v51 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v52 = llvm.load %v5 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.value"(%v52) : (i64) -> i64
  %v54 = llvm.getelementptr %v51[%v53] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v55 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v56 = llvm.load %v28 : !llvm.ptr -> i64
  %v57 = llvm.getelementptr %v55[%v56] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v58 = llvm.load %v57 : !llvm.ptr -> i64
  %v59 = func.call @"slarp.same-bytes"(%v50, %v54, %v58) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v59, %v46 : i1, !llvm.ptr
  }
  %v60 = llvm.load %v46 : !llvm.ptr -> i1
  llvm.store %v60, %v36 : i1, !llvm.ptr
  }
  %v61 = llvm.load %v36 : !llvm.ptr -> i1
  scf.if %v61 {
  %v62 = llvm.load %v23 : !llvm.ptr -> i64
  llvm.store %v62, %v9 : i64, !llvm.ptr
  }
  %v63 = llvm.load %v7 : !llvm.ptr -> i64
  %v64 = arith.constant 1 : i64
  %v65 = arith.addi %v63, %v64 : i64
  llvm.store %v65, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v66 = llvm.load %v9 : !llvm.ptr -> i64
  func.return %v66 : i64
}
func.func private @"slarp.declares-link"(%v1: i64, %v2: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.sym-link" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = func.call @"slarp.find-link"(%v2) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v6 : !llvm.ptr -> i64
  %v10 = llvm.mlir.addressof @".str544" : !llvm.ptr
  %v11 = func.call @"slarp.link-is"(%v9, %v10) : (i64, !llvm.ptr) -> i1
  llvm.store %v11, %v12 : i1, !llvm.ptr
  %v13 = arith.constant 1 : i1
  %v14 = arith.xori %v11, %v13 : i1
  scf.if %v14 {
  %v15 = llvm.load %v6 : !llvm.ptr -> i64
  %v16 = llvm.mlir.addressof @".str545" : !llvm.ptr
  %v17 = func.call @"slarp.link-starts"(%v15, %v16) : (i64, !llvm.ptr) -> i1
  llvm.store %v17, %v18 : i1, !llvm.ptr
  %v19 = arith.constant 1 : i1
  %v20 = arith.xori %v17, %v19 : i1
  scf.if %v20 {
  %v21 = llvm.load %v6 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @".str546" : !llvm.ptr
  %v23 = func.call @"slarp.link-starts"(%v21, %v22) : (i64, !llvm.ptr) -> i1
  llvm.store %v23, %v18 : i1, !llvm.ptr
  }
  %v24 = llvm.load %v18 : !llvm.ptr -> i1
  llvm.store %v24, %v12 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v12 : !llvm.ptr -> i1
  scf.if %v25 {
  %v26 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v27 = llvm.mlir.addressof @".str547" : !llvm.ptr
  %v28 = llvm.load %v6 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.value"(%v28) : (i64) -> i64
  %v30 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v31 = llvm.load %v6 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  func.call @"slarp.die-source"(%v26, %v27, %v29, %v33) : (i64, !llvm.ptr, i64, i64) -> ()
  }
  %v34 = llvm.load %v8 : !llvm.ptr -> i64
  %v35 = arith.constant 0 : i64
  %v36 = arith.cmpi sge, %v34, %v35 : i64
  llvm.store %v36, %v37 : i1, !llvm.ptr
  scf.if %v36 {
  %v38 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v39 = llvm.load %v8 : !llvm.ptr -> i64
  %v40 = llvm.getelementptr %v38[%v39] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  %v42 = llvm.mlir.addressof @"slarp.sym-type" : !llvm.ptr
  %v43 = llvm.getelementptr %v42[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = arith.cmpi ne, %v41, %v44 : i64
  llvm.store %v45, %v37 : i1, !llvm.ptr
  }
  %v46 = llvm.load %v37 : !llvm.ptr -> i1
  scf.if %v46 {
  %v47 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v48 = llvm.mlir.addressof @".str548" : !llvm.ptr
  %v49 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.die-sym"(%v47, %v48, %v49) : (i64, !llvm.ptr, i64) -> ()
  }
  %v50 = llvm.load %v8 : !llvm.ptr -> i64
  %v51 = arith.constant 0 : i64
  %v52 = arith.cmpi slt, %v50, %v51 : i64
  func.return %v52 : i1
}
func.func private @"slarp.emit-file"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 0 : i64
  %v3 = arith.cmpi sgt, %v1, %v2 : i64
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"slarp.file-path" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"slarp.file-path-len" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"slarp.emit-source"(%v6, %v9) : (i64, i64) -> ()
  %v10 = arith.constant 58 : i8
  func.call @"slarp.put"(%v10) : (i8) -> ()
  }
  func.return
}
func.func private @"slarp.die-source"(%v1: i64, %v2: !llvm.ptr, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.error-begin"(%v1) : (i64) -> ()
  func.call @"slarp.emit"(%v2) : (!llvm.ptr) -> ()
  %v5 = llvm.mlir.addressof @".str549" : !llvm.ptr
  func.call @"slarp.emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.emit-source"(%v3, %v4) : (i64, i64) -> ()
  func.call @"slarp.error-end"() : () -> ()
  func.return
}
func.func private @"slarp.from-c-int"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 4294967296 : i64
  %v3 = arith.remsi %v1, %v2 : i64
  %v4 = arith.constant 4294967296 : i64
  %v5 = arith.addi %v3, %v4 : i64
  %v6 = arith.constant 4294967296 : i64
  %v7 = arith.remsi %v5, %v6 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.constant 2147483648 : i64
  %v11 = arith.cmpi slt, %v9, %v10 : i64
  scf.if %v11 {
  %v12 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = llvm.load %v8 : !llvm.ptr -> i64
  %v15 = arith.constant 4294967296 : i64
  %v16 = arith.subi %v14, %v15 : i64
  llvm.store %v16, %v13 : i64, !llvm.ptr
  }
  %v17 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v17 : i64
}
func.func private @"slarp.text-begin"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = arith.constant 1 : i64
  %v4 = arith.addi %v2, %v3 : i64
  %v5 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func private @"slarp.text-put"(%v1: i8) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"slarp.max-src" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v3, %v5) : (i64, i64) -> ()
  %v6 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v6[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  llvm.store %v1, %v9 : i8, !llvm.ptr
  %v10 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 1 : i64
  %v13 = arith.addi %v11, %v12 : i64
  %v14 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.text-end"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.max-src" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 1 : i64
  %v6 = arith.addi %v4, %v5 : i64
  func.call @"slarp.check-room"(%v2, %v6) : (i64, i64) -> ()
  %v7 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = arith.constant 0 : i64
  %v12 = arith.trunci %v11 : i64 to i8
  llvm.store %v12, %v10 : i8, !llvm.ptr
  func.return
}
func.func private @"slarp.text-drop"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 1 : i64
  %v3 = arith.subi %v1, %v2 : i64
  %v4 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  llvm.store %v3, %v4 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.text-source"(%v1: i64, %v2: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v5, %v2 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.addi %v1, %v8 : i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  func.call @"slarp.text-put"(%v11) : (i8) -> ()
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = arith.constant 1 : i64
  %v14 = arith.addi %v12, %v13 : i64
  llvm.store %v14, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.text-cstr"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.getelementptr %v1[%v4] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v6 = llvm.load %v5 : !llvm.ptr -> i8
  %v7 = arith.constant 0 : i64
  %v8 = arith.trunci %v7 : i64 to i8
  %v9 = arith.cmpi ne, %v6, %v8 : i8
  scf.condition(%v9)
  } do {
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v1[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v12 = llvm.load %v11 : !llvm.ptr -> i8
  func.call @"slarp.text-put"(%v12) : (i8) -> ()
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = arith.constant 1 : i64
  %v15 = arith.addi %v13, %v14 : i64
  llvm.store %v15, %v3 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.text-read"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 1 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 0 : i64
  %v6 = arith.cmpi sgt, %v4, %v5 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = llvm.mlir.addressof @"slarp.max-src" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v8, %v10) : (i64, i64) -> ()
  %v11 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v15 = llvm.mlir.addressof @"slarp.max-src" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.subi %v16, %v18 : i64
  %v20 = func.call @"read"(%v1, %v14, %v19) : (i64, !llvm.ptr, i64) -> i64
  llvm.store %v20, %v3 : i64, !llvm.ptr
  %v21 = llvm.load %v3 : !llvm.ptr -> i64
  %v22 = arith.constant 0 : i64
  %v23 = arith.cmpi sgt, %v21, %v22 : i64
  scf.if %v23 {
  %v24 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = llvm.load %v3 : !llvm.ptr -> i64
  %v27 = arith.addi %v25, %v26 : i64
  %v28 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  llvm.store %v27, %v28 : i64, !llvm.ptr
  }
  scf.yield
  }
  %v29 = llvm.load %v3 : !llvm.ptr -> i64
  %v30 = arith.constant 0 : i64
  %v31 = arith.cmpi eq, %v29, %v30 : i64
  func.return %v31 : i1
}
func.func private @"slarp.dir-len"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.file-path-len" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  scf.while : () -> () {
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi sgt, %v6, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.file-path" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.load %v5 : !llvm.ptr -> i64
  %v15 = arith.constant 1 : i64
  %v16 = arith.subi %v14, %v15 : i64
  %v17 = arith.addi %v13, %v16 : i64
  %v18 = llvm.getelementptr %v10[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v19 = llvm.load %v18 : !llvm.ptr -> i8
  %v20 = arith.constant 47 : i8
  %v21 = arith.cmpi ne, %v19, %v20 : i8
  llvm.store %v21, %v9 : i1, !llvm.ptr
  }
  %v22 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v22)
  } do {
  %v23 = llvm.load %v5 : !llvm.ptr -> i64
  %v24 = arith.constant 1 : i64
  %v25 = arith.subi %v23, %v24 : i64
  llvm.store %v25, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v26 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v26 : i64
}
func.func private @"slarp.is-absolute"(%v1: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v3 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v4 = llvm.getelementptr %v2[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v5 = llvm.load %v4 : !llvm.ptr -> i8
  %v6 = arith.constant 47 : i8
  %v7 = arith.cmpi eq, %v5, %v6 : i8
  func.return %v7 : i1
}
func.func private @"slarp.parent-len"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v45 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v57 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 1 : i64
  %v4 = arith.subi %v2, %v3 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  scf.while : () -> () {
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi sgt, %v6, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v11 = llvm.load %v5 : !llvm.ptr -> i64
  %v12 = arith.constant 1 : i64
  %v13 = arith.subi %v11, %v12 : i64
  %v14 = arith.addi %v1, %v13 : i64
  %v15 = llvm.getelementptr %v10[%v14] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v16 = llvm.load %v15 : !llvm.ptr -> i8
  %v17 = arith.constant 47 : i8
  %v18 = arith.cmpi ne, %v16, %v17 : i8
  llvm.store %v18, %v9 : i1, !llvm.ptr
  }
  %v19 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v19)
  } do {
  %v20 = llvm.load %v5 : !llvm.ptr -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.subi %v20, %v21 : i64
  llvm.store %v22, %v5 : i64, !llvm.ptr
  scf.yield
  }
  %v23 = llvm.load %v5 : !llvm.ptr -> i64
  %v24 = arith.constant 0 : i64
  %v25 = arith.cmpi slt, %v23, %v24 : i64
  llvm.store %v25, %v26 : i1, !llvm.ptr
  %v27 = arith.constant 1 : i1
  %v28 = arith.xori %v25, %v27 : i1
  scf.if %v28 {
  %v29 = llvm.load %v5 : !llvm.ptr -> i64
  %v30 = arith.addi %v1, %v29 : i64
  %v31 = llvm.load %v5 : !llvm.ptr -> i64
  %v32 = arith.subi %v2, %v31 : i64
  %v33 = llvm.mlir.addressof @".str550" : !llvm.ptr
  %v34 = func.call @"slarp.source-is"(%v30, %v32, %v33) : (i64, i64, !llvm.ptr) -> i1
  llvm.store %v34, %v26 : i1, !llvm.ptr
  }
  %v35 = llvm.load %v26 : !llvm.ptr -> i1
  llvm.store %v35, %v36 : i1, !llvm.ptr
  %v37 = arith.constant 1 : i1
  %v38 = arith.xori %v35, %v37 : i1
  scf.if %v38 {
  %v39 = llvm.load %v5 : !llvm.ptr -> i64
  %v40 = arith.addi %v1, %v39 : i64
  %v41 = llvm.load %v5 : !llvm.ptr -> i64
  %v42 = arith.subi %v2, %v41 : i64
  %v43 = llvm.mlir.addressof @".str551" : !llvm.ptr
  %v44 = func.call @"slarp.source-is"(%v40, %v42, %v43) : (i64, i64, !llvm.ptr) -> i1
  llvm.store %v44, %v45 : i1, !llvm.ptr
  %v46 = arith.constant 1 : i1
  %v47 = arith.xori %v44, %v46 : i1
  scf.if %v47 {
  %v48 = llvm.load %v5 : !llvm.ptr -> i64
  %v49 = arith.addi %v1, %v48 : i64
  %v50 = llvm.load %v5 : !llvm.ptr -> i64
  %v51 = arith.subi %v2, %v50 : i64
  %v52 = llvm.mlir.addressof @".str552" : !llvm.ptr
  %v53 = func.call @"slarp.source-is"(%v49, %v51, %v52) : (i64, i64, !llvm.ptr) -> i1
  llvm.store %v53, %v45 : i1, !llvm.ptr
  }
  %v54 = llvm.load %v45 : !llvm.ptr -> i1
  llvm.store %v54, %v36 : i1, !llvm.ptr
  }
  %v55 = llvm.load %v36 : !llvm.ptr -> i1
  scf.if %v55 {
  %v56 = arith.constant -1 : i64
  llvm.store %v56, %v57 : i64, !llvm.ptr
  } else {
  %v58 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v58, %v57 : i64, !llvm.ptr
  }
  %v59 = llvm.load %v57 : !llvm.ptr -> i64
  func.return %v59 : i64
}
func.func private @"slarp.path-beside"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.text-begin"() : () -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.file-path" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = func.call @"slarp.dir-len"(%v1) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = func.call @"slarp.value"(%v2) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v14 = llvm.getelementptr %v13[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = func.call @"slarp.is-absolute"(%v2) : (i64) -> i1
  %v18 = arith.constant 1 : i1
  %v19 = arith.xori %v17, %v18 : i1
  llvm.store %v19, %v20 : i1, !llvm.ptr
  %v21 = func.call @"slarp.is-absolute"(%v2) : (i64) -> i1
  scf.if %v21 {
  %v22 = arith.constant 0 : i64
  llvm.store %v22, %v10 : i64, !llvm.ptr
  }
  scf.while : () -> () {
  %v23 = llvm.load %v20 : !llvm.ptr -> i1
  scf.condition(%v23)
  } do {
  %v24 = llvm.load %v12 : !llvm.ptr -> i64
  %v25 = llvm.load %v16 : !llvm.ptr -> i64
  %v26 = llvm.mlir.addressof @".str553" : !llvm.ptr
  %v27 = func.call @"slarp.source-starts"(%v24, %v25, %v26) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v27 {
  %v28 = llvm.load %v12 : !llvm.ptr -> i64
  %v29 = arith.constant 2 : i64
  %v30 = arith.addi %v28, %v29 : i64
  llvm.store %v30, %v12 : i64, !llvm.ptr
  %v31 = llvm.load %v16 : !llvm.ptr -> i64
  %v32 = arith.constant 2 : i64
  %v33 = arith.subi %v31, %v32 : i64
  llvm.store %v33, %v16 : i64, !llvm.ptr
  } else {
  %v34 = llvm.load %v12 : !llvm.ptr -> i64
  %v35 = llvm.load %v16 : !llvm.ptr -> i64
  %v36 = llvm.mlir.addressof @".str554" : !llvm.ptr
  %v37 = func.call @"slarp.source-starts"(%v34, %v35, %v36) : (i64, i64, !llvm.ptr) -> i1
  llvm.store %v37, %v38 : i1, !llvm.ptr
  scf.if %v37 {
  %v39 = llvm.load %v8 : !llvm.ptr -> i64
  %v40 = llvm.load %v10 : !llvm.ptr -> i64
  %v41 = func.call @"slarp.parent-len"(%v39, %v40) : (i64, i64) -> i64
  %v42 = arith.constant 0 : i64
  %v43 = arith.cmpi sge, %v41, %v42 : i64
  llvm.store %v43, %v38 : i1, !llvm.ptr
  }
  %v44 = llvm.load %v38 : !llvm.ptr -> i1
  scf.if %v44 {
  %v45 = llvm.load %v8 : !llvm.ptr -> i64
  %v46 = llvm.load %v10 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.parent-len"(%v45, %v46) : (i64, i64) -> i64
  llvm.store %v47, %v10 : i64, !llvm.ptr
  %v48 = llvm.load %v12 : !llvm.ptr -> i64
  %v49 = arith.constant 3 : i64
  %v50 = arith.addi %v48, %v49 : i64
  llvm.store %v50, %v12 : i64, !llvm.ptr
  %v51 = llvm.load %v16 : !llvm.ptr -> i64
  %v52 = arith.constant 3 : i64
  %v53 = arith.subi %v51, %v52 : i64
  llvm.store %v53, %v16 : i64, !llvm.ptr
  } else {
  %v54 = arith.constant 0 : i1
  llvm.store %v54, %v20 : i1, !llvm.ptr
  }
  }
  scf.yield
  }
  %v55 = llvm.load %v8 : !llvm.ptr -> i64
  %v56 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"slarp.text-source"(%v55, %v56) : (i64, i64) -> ()
  %v57 = llvm.load %v12 : !llvm.ptr -> i64
  %v58 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"slarp.text-source"(%v57, %v58) : (i64, i64) -> ()
  %v59 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v59 : i64
}
func.func private @"slarp.path-in-std"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.text-begin"() : () -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = func.call @"slarp.is-absolute"(%v1) : (i64) -> i1
  %v5 = arith.constant 1 : i1
  %v6 = arith.xori %v4, %v5 : i1
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @".str555" : !llvm.ptr
  %v8 = func.call @"getenv"(%v7) : (!llvm.ptr) -> !llvm.ptr
  func.call @"slarp.text-cstr"(%v8) : (!llvm.ptr) -> ()
  %v9 = arith.constant 47 : i8
  func.call @"slarp.text-put"(%v9) : (i8) -> ()
  }
  %v10 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"slarp.text-source"(%v10, %v13) : (i64, i64) -> ()
  %v14 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v14 : i64
}
func.func private @"slarp.find-file"(%v1: i64, %v2: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"slarp.file-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.mlir.addressof @"slarp.file-path-len" : !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v10[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v2, %v13 : i64
  llvm.store %v14, %v15 : i1, !llvm.ptr
  scf.if %v14 {
  %v16 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v17 = llvm.getelementptr %v16[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v18 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.file-path" : !llvm.ptr
  %v20 = llvm.load %v4 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v18[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v24 = func.call @"slarp.same-bytes"(%v17, %v23, %v2) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v24, %v15 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v15 : !llvm.ptr -> i1
  %v26 = arith.constant 1 : i1
  %v27 = arith.xori %v25, %v26 : i1
  llvm.store %v27, %v9 : i1, !llvm.ptr
  }
  %v28 = llvm.load %v9 : !llvm.ptr -> i1
  scf.condition(%v28)
  } do {
  %v29 = llvm.load %v4 : !llvm.ptr -> i64
  %v30 = arith.constant 1 : i64
  %v31 = arith.addi %v29, %v30 : i64
  llvm.store %v31, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v32 = llvm.load %v4 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"slarp.file-count" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi slt, %v32, %v34 : i64
  scf.if %v35 {
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v36, %v37 : i64, !llvm.ptr
  } else {
  %v38 = arith.constant -1 : i64
  llvm.store %v38, %v37 : i64, !llvm.ptr
  }
  %v39 = llvm.load %v37 : !llvm.ptr -> i64
  func.return %v39 : i64
}
func.func private @"slarp.include-file"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.file-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = func.call @"slarp.text-begin"() : () -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"slarp.text-read"(%v2) : (i64) -> i1
  llvm.store %v10, %v11 : i1, !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.src-end" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = func.call @"close"(%v2) : (i64) -> i64
  %v22 = llvm.load %v11 : !llvm.ptr -> i1
  %v23 = arith.constant 1 : i1
  %v24 = arith.xori %v22, %v23 : i1
  scf.if %v24 {
  %v25 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v26 = llvm.mlir.addressof @".str556" : !llvm.ptr
  func.call @"slarp.die-source"(%v25, %v26, %v3, %v4) : (i64, !llvm.ptr, i64, i64) -> ()
  }
  func.call @"slarp.text-end"() : () -> ()
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.max-files" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  func.call @"slarp.check-room"(%v27, %v29) : (i64, i64) -> ()
  %v30 = llvm.mlir.addressof @"slarp.file-path" : !llvm.ptr
  %v31 = llvm.load %v7 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v32 : i64, !llvm.ptr
  %v33 = llvm.mlir.addressof @"slarp.file-path-len" : !llvm.ptr
  %v34 = llvm.load %v7 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v4, %v35 : i64, !llvm.ptr
  %v36 = llvm.load %v7 : !llvm.ptr -> i64
  %v37 = arith.constant 1 : i64
  %v38 = arith.addi %v36, %v37 : i64
  %v39 = llvm.mlir.addressof @"slarp.file-count" : !llvm.ptr
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = llvm.load %v9 : !llvm.ptr -> i64
  %v41 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  llvm.store %v40, %v41 : i64, !llvm.ptr
  %v42 = llvm.load %v7 : !llvm.ptr -> i64
  %v43 = llvm.mlir.addressof @"slarp.line-base" : !llvm.ptr
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = arith.muli %v42, %v44 : i64
  %v46 = arith.constant 1 : i64
  %v47 = arith.addi %v45, %v46 : i64
  %v48 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  llvm.store %v47, %v48 : i64, !llvm.ptr
  %v49 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v50 = llvm.load %v49 : !llvm.ptr -> i64
  %v51 = llvm.mlir.addressof @"slarp.src-end" : !llvm.ptr
  llvm.store %v50, %v51 : i64, !llvm.ptr
  func.call @"slarp.read-top"() : () -> ()
  %v52 = llvm.load %v14 : !llvm.ptr -> i64
  %v53 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  llvm.store %v52, %v53 : i64, !llvm.ptr
  %v54 = llvm.load %v17 : !llvm.ptr -> i64
  %v55 = llvm.mlir.addressof @"slarp.line" : !llvm.ptr
  llvm.store %v54, %v55 : i64, !llvm.ptr
  %v56 = llvm.load %v20 : !llvm.ptr -> i64
  %v57 = llvm.mlir.addressof @"slarp.src-end" : !llvm.ptr
  llvm.store %v56, %v57 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.include-path"(%v1: i64, %v2: i64) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.subi %v4, %v2 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  func.call @"slarp.text-end"() : () -> ()
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = func.call @"slarp.find-file"(%v2, %v7) : (i64, i64) -> i64
  %v9 = arith.constant 0 : i64
  %v10 = arith.cmpi sge, %v8, %v9 : i64
  scf.if %v10 {
  func.call @"slarp.text-drop"(%v2) : (i64) -> ()
  %v11 = arith.constant 1 : i1
  llvm.store %v11, %v12 : i1, !llvm.ptr
  } else {
  %v13 = llvm.mlir.addressof @"slarp.src" : !llvm.ptr
  %v14 = llvm.getelementptr %v13[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v15 = arith.constant 0 : i64
  %v16 = func.call @"open"(%v14, %v15) : (!llvm.ptr, i64) -> i64
  %v17 = func.call @"slarp.from-c-int"(%v16) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi slt, %v19, %v20 : i64
  scf.if %v21 {
  func.call @"slarp.text-drop"(%v2) : (i64) -> ()
  %v22 = arith.constant 0 : i1
  llvm.store %v22, %v23 : i1, !llvm.ptr
  } else {
  %v24 = llvm.load %v18 : !llvm.ptr -> i64
  %v25 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.include-file"(%v1, %v24, %v2, %v25) : (i64, i64, i64, i64) -> ()
  %v26 = arith.constant 1 : i1
  llvm.store %v26, %v23 : i1, !llvm.ptr
  }
  %v27 = llvm.load %v23 : !llvm.ptr -> i1
  llvm.store %v27, %v12 : i1, !llvm.ptr
  }
  %v28 = llvm.load %v12 : !llvm.ptr -> i1
  func.return %v28 : i1
}
func.func private @"slarp.include"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v3 = func.call @"slarp.next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v6 = llvm.mlir.addressof @"slarp.line-base" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.divsi %v5, %v7 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"slarp.value"(%v1) : (i64) -> i64
  %v11 = func.call @"slarp.chain-len"(%v10) : (i64) -> i64
  %v12 = arith.constant 2 : i64
  %v13 = arith.cmpi ne, %v11, %v12 : i64
  llvm.store %v13, %v14 : i1, !llvm.ptr
  %v15 = arith.constant 1 : i1
  %v16 = arith.xori %v13, %v15 : i1
  scf.if %v16 {
  %v17 = llvm.load %v4 : !llvm.ptr -> i64
  %v18 = func.call @"slarp.kind"(%v17) : (i64) -> i64
  %v19 = llvm.mlir.addressof @"slarp.k-str" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.cmpi ne, %v18, %v20 : i64
  llvm.store %v21, %v22 : i1, !llvm.ptr
  %v23 = arith.constant 1 : i1
  %v24 = arith.xori %v21, %v23 : i1
  scf.if %v24 {
  %v25 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v26 = llvm.load %v4 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = arith.constant 0 : i64
  %v30 = arith.cmpi eq, %v28, %v29 : i64
  llvm.store %v30, %v22 : i1, !llvm.ptr
  }
  %v31 = llvm.load %v22 : !llvm.ptr -> i1
  llvm.store %v31, %v14 : i1, !llvm.ptr
  }
  %v32 = llvm.load %v14 : !llvm.ptr -> i1
  scf.if %v32 {
  %v33 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v34 = llvm.mlir.addressof @".str557" : !llvm.ptr
  func.call @"slarp.die"(%v33, %v34) : (i64, !llvm.ptr) -> ()
  }
  %v35 = llvm.load %v9 : !llvm.ptr -> i64
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = func.call @"slarp.path-beside"(%v35, %v36) : (i64, i64) -> i64
  %v38 = func.call @"slarp.include-path"(%v1, %v37) : (i64, i64) -> i1
  %v39 = arith.constant 1 : i1
  %v40 = arith.xori %v38, %v39 : i1
  scf.if %v40 {
  %v41 = llvm.load %v4 : !llvm.ptr -> i64
  %v42 = func.call @"slarp.path-in-std"(%v41) : (i64) -> i64
  %v43 = func.call @"slarp.include-path"(%v1, %v42) : (i64, i64) -> i1
  %v44 = arith.constant 1 : i1
  %v45 = arith.xori %v43, %v44 : i1
  scf.if %v45 {
  %v46 = func.call @"slarp.line-of"(%v1) : (i64) -> i64
  %v47 = llvm.mlir.addressof @".str558" : !llvm.ptr
  %v48 = llvm.load %v4 : !llvm.ptr -> i64
  %v49 = func.call @"slarp.value"(%v48) : (i64) -> i64
  %v50 = llvm.mlir.addressof @"slarp.node-len" : !llvm.ptr
  %v51 = llvm.load %v4 : !llvm.ptr -> i64
  %v52 = llvm.getelementptr %v50[%v51] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v53 = llvm.load %v52 : !llvm.ptr -> i64
  func.call @"slarp.die-source"(%v46, %v47, %v49, %v53) : (i64, !llvm.ptr, i64, i64) -> ()
  }
  }
  func.return
}
func.func private @"slarp.read-top"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v13 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.src-end" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"slarp.pos" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.subi %v4, %v6 : i64
  %v8 = llvm.mlir.addressof @".str559" : !llvm.ptr
  %v9 = func.call @"slarp.source-starts"(%v2, %v7, %v8) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v9 {
  scf.while : () -> () {
  %v10 = func.call @"slarp.at-end"() : () -> i1
  %v11 = arith.constant 1 : i1
  %v12 = arith.xori %v10, %v11 : i1
  llvm.store %v12, %v13 : i1, !llvm.ptr
  scf.if %v12 {
  %v14 = func.call @"slarp.peek"() : () -> i8
  %v15 = arith.constant 10 : i8
  %v16 = arith.cmpi ne, %v14, %v15 : i8
  llvm.store %v16, %v13 : i1, !llvm.ptr
  }
  %v17 = llvm.load %v13 : !llvm.ptr -> i1
  scf.condition(%v17)
  } do {
  func.call @"slarp.advance"() : () -> ()
  scf.yield
  }
  }
  func.call @"slarp.skip-blank"() : () -> ()
  scf.while : () -> () {
  %v18 = func.call @"slarp.at-end"() : () -> i1
  %v19 = arith.constant 1 : i1
  %v20 = arith.xori %v18, %v19 : i1
  scf.condition(%v20)
  } do {
  %v21 = func.call @"slarp.read-form"() : () -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.kind"(%v23) : (i64) -> i64
  %v25 = llvm.mlir.addressof @"slarp.k-list" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.cmpi eq, %v24, %v26 : i64
  llvm.store %v27, %v28 : i1, !llvm.ptr
  scf.if %v27 {
  %v29 = llvm.load %v22 : !llvm.ptr -> i64
  %v30 = func.call @"slarp.value"(%v29) : (i64) -> i64
  %v31 = llvm.mlir.addressof @".str560" : !llvm.ptr
  %v32 = func.call @"slarp.node-is"(%v30, %v31) : (i64, !llvm.ptr) -> i1
  llvm.store %v32, %v28 : i1, !llvm.ptr
  }
  %v33 = llvm.load %v28 : !llvm.ptr -> i1
  scf.if %v33 {
  %v34 = llvm.load %v22 : !llvm.ptr -> i64
  func.call @"slarp.include"(%v34) : (i64) -> ()
  } else {
  %v35 = llvm.mlir.addressof @"slarp.top-last" : !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = arith.constant 0 : i64
  %v38 = arith.cmpi eq, %v36, %v37 : i64
  scf.if %v38 {
  %v39 = llvm.load %v22 : !llvm.ptr -> i64
  %v40 = llvm.mlir.addressof @"slarp.top-first" : !llvm.ptr
  llvm.store %v39, %v40 : i64, !llvm.ptr
  } else {
  %v41 = llvm.mlir.addressof @"slarp.node-next" : !llvm.ptr
  %v42 = llvm.mlir.addressof @"slarp.top-last" : !llvm.ptr
  %v43 = llvm.load %v42 : !llvm.ptr -> i64
  %v44 = llvm.getelementptr %v41[%v43] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v45 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v45, %v44 : i64, !llvm.ptr
  }
  %v46 = llvm.load %v22 : !llvm.ptr -> i64
  %v47 = llvm.mlir.addressof @"slarp.top-last" : !llvm.ptr
  llvm.store %v46, %v47 : i64, !llvm.ptr
  }
  func.call @"slarp.skip-blank"() : () -> ()
  scf.yield
  }
  func.return
}
func.func private @"slarp.read-program"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"slarp.src-end" : !llvm.ptr
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str561" : !llvm.ptr
  %v5 = llvm.mlir.addressof @".str562" : !llvm.ptr
  %v6 = arith.constant 0 : i64
  %v7 = func.call @"setenv"(%v4, %v5, %v6) : (!llvm.ptr, !llvm.ptr, i64) -> i64
  %v8 = llvm.mlir.addressof @".str563" : !llvm.ptr
  %v9 = llvm.mlir.addressof @".str564" : !llvm.ptr
  %v10 = arith.constant 0 : i64
  %v11 = func.call @"setenv"(%v8, %v9, %v10) : (!llvm.ptr, !llvm.ptr, i64) -> i64
  %v12 = llvm.mlir.addressof @"slarp.file-path" : !llvm.ptr
  %v13 = arith.constant 0 : i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = func.call @"slarp.text-begin"() : () -> i64
  llvm.store %v15, %v14 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @".str565" : !llvm.ptr
  %v17 = func.call @"getenv"(%v16) : (!llvm.ptr) -> !llvm.ptr
  func.call @"slarp.text-cstr"(%v17) : (!llvm.ptr) -> ()
  %v18 = llvm.mlir.addressof @"slarp.file-path-len" : !llvm.ptr
  %v19 = arith.constant 0 : i64
  %v20 = llvm.getelementptr %v18[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.mlir.addressof @"slarp.src-len" : !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @"slarp.file-path" : !llvm.ptr
  %v24 = arith.constant 0 : i64
  %v25 = llvm.getelementptr %v23[%v24] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.subi %v22, %v26 : i64
  llvm.store %v27, %v20 : i64, !llvm.ptr
  func.call @"slarp.text-end"() : () -> ()
  func.call @"slarp.read-top"() : () -> ()
  func.return
}
func.func private @"slarp.compile"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v71 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"slarp.val-lo" : !llvm.ptr
  %v2 = arith.constant 0 : i64
  %v3 = llvm.getelementptr %v1[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.mlir.addressof @"slarp.no-lo" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v3 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @"slarp.val-hi" : !llvm.ptr
  %v7 = arith.constant 0 : i64
  %v8 = llvm.getelementptr %v6[%v7] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v9 = arith.constant -1 : i64
  llvm.store %v9, %v8 : i64, !llvm.ptr
  func.call @"slarp.read-source"() : () -> ()
  func.call @"slarp.read-program"() : () -> ()
  %v10 = llvm.mlir.addressof @"slarp.top-first" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 0 : i64
  %v13 = arith.cmpi ne, %v11, %v12 : i64
  scf.if %v13 {
  %v14 = llvm.mlir.addressof @"slarp.top-first" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  scf.while : () -> () {
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi ne, %v19, %v20 : i64
  scf.condition(%v21)
  } do {
  %v22 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.check-top"(%v22) : (i64) -> ()
  %v23 = llvm.load %v18 : !llvm.ptr -> i64
  %v24 = func.call @"slarp.value"(%v23) : (i64) -> i64
  %v25 = llvm.mlir.addressof @".str566" : !llvm.ptr
  %v26 = func.call @"slarp.node-is"(%v24, %v25) : (i64, !llvm.ptr) -> i1
  scf.if %v26 {
  %v27 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.declare-type"(%v27) : (i64) -> ()
  }
  %v28 = llvm.load %v18 : !llvm.ptr -> i64
  %v29 = func.call @"slarp.next"(%v28) : (i64) -> i64
  llvm.store %v29, %v18 : i64, !llvm.ptr
  scf.yield
  }
  %v30 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v30, %v18 : i64, !llvm.ptr
  scf.while : () -> () {
  %v31 = llvm.load %v18 : !llvm.ptr -> i64
  %v32 = arith.constant 0 : i64
  %v33 = arith.cmpi ne, %v31, %v32 : i64
  scf.condition(%v33)
  } do {
  %v34 = llvm.load %v18 : !llvm.ptr -> i64
  %v35 = func.call @"slarp.value"(%v34) : (i64) -> i64
  %v36 = llvm.mlir.addressof @".str567" : !llvm.ptr
  %v37 = func.call @"slarp.node-is"(%v35, %v36) : (i64, !llvm.ptr) -> i1
  scf.if %v37 {
  %v38 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.define-type"(%v38) : (i64) -> ()
  }
  %v39 = llvm.load %v18 : !llvm.ptr -> i64
  %v40 = func.call @"slarp.next"(%v39) : (i64) -> i64
  llvm.store %v40, %v18 : i64, !llvm.ptr
  scf.yield
  }
  %v41 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v41, %v18 : i64, !llvm.ptr
  scf.while : () -> () {
  %v42 = llvm.load %v18 : !llvm.ptr -> i64
  %v43 = arith.constant 0 : i64
  %v44 = arith.cmpi ne, %v42, %v43 : i64
  scf.condition(%v44)
  } do {
  %v45 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.declare"(%v45) : (i64) -> ()
  %v46 = llvm.load %v18 : !llvm.ptr -> i64
  %v47 = func.call @"slarp.next"(%v46) : (i64) -> i64
  llvm.store %v47, %v18 : i64, !llvm.ptr
  scf.yield
  }
  %v48 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v48, %v18 : i64, !llvm.ptr
  scf.while : () -> () {
  %v49 = llvm.load %v18 : !llvm.ptr -> i64
  %v50 = arith.constant 0 : i64
  %v51 = arith.cmpi ne, %v49, %v50 : i64
  scf.condition(%v51)
  } do {
  %v52 = llvm.load %v18 : !llvm.ptr -> i64
  %v53 = func.call @"slarp.value"(%v52) : (i64) -> i64
  %v54 = llvm.mlir.addressof @".str568" : !llvm.ptr
  %v55 = func.call @"slarp.node-is"(%v53, %v54) : (i64, !llvm.ptr) -> i1
  scf.if %v55 {
  %v56 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.register-defn"(%v56) : (i64) -> ()
  }
  %v57 = llvm.load %v18 : !llvm.ptr -> i64
  %v58 = func.call @"slarp.next"(%v57) : (i64) -> i64
  llvm.store %v58, %v18 : i64, !llvm.ptr
  scf.yield
  }
  %v59 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v59, %v18 : i64, !llvm.ptr
  scf.while : () -> () {
  %v60 = llvm.load %v18 : !llvm.ptr -> i64
  %v61 = arith.constant 0 : i64
  %v62 = arith.cmpi ne, %v60, %v61 : i64
  scf.condition(%v62)
  } do {
  %v63 = llvm.load %v18 : !llvm.ptr -> i64
  %v64 = func.call @"slarp.value"(%v63) : (i64) -> i64
  %v65 = llvm.mlir.addressof @".str569" : !llvm.ptr
  %v66 = func.call @"slarp.node-is"(%v64, %v65) : (i64, !llvm.ptr) -> i1
  scf.if %v66 {
  %v67 = llvm.load %v18 : !llvm.ptr -> i64
  func.call @"slarp.define-top"(%v67) : (i64) -> ()
  }
  %v68 = llvm.load %v18 : !llvm.ptr -> i64
  %v69 = func.call @"slarp.next"(%v68) : (i64) -> i64
  llvm.store %v69, %v18 : i64, !llvm.ptr
  scf.yield
  }
  }
  func.call @"slarp.check-defined"() : () -> ()
  func.call @"slarp.define-instances"() : () -> ()
  func.call @"slarp.emit-type-functions"() : () -> ()
  %v70 = arith.constant 0 : i64
  llvm.store %v70, %v71 : i64, !llvm.ptr
  scf.while : () -> () {
  %v72 = llvm.load %v71 : !llvm.ptr -> i64
  %v73 = llvm.mlir.addressof @"slarp.str-count" : !llvm.ptr
  %v74 = llvm.load %v73 : !llvm.ptr -> i64
  %v75 = arith.cmpi slt, %v72, %v74 : i64
  scf.condition(%v75)
  } do {
  %v76 = llvm.load %v71 : !llvm.ptr -> i64
  %v77 = llvm.mlir.addressof @"slarp.str-node" : !llvm.ptr
  %v78 = llvm.load %v71 : !llvm.ptr -> i64
  %v79 = llvm.getelementptr %v77[%v78] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v80 = llvm.load %v79 : !llvm.ptr -> i64
  func.call @"slarp.emit-string-global"(%v76, %v80) : (i64, i64) -> ()
  %v81 = llvm.load %v71 : !llvm.ptr -> i64
  %v82 = arith.constant 1 : i64
  %v83 = arith.addi %v81, %v82 : i64
  llvm.store %v83, %v71 : i64, !llvm.ptr
  scf.yield
  }
  %v84 = arith.constant 1 : i64
  %v85 = llvm.mlir.addressof @"slarp.out" : !llvm.ptr
  %v86 = llvm.mlir.addressof @"slarp.out-len" : !llvm.ptr
  %v87 = llvm.load %v86 : !llvm.ptr -> i64
  func.call @"slarp.write-all"(%v84, %v85, %v87) : (i64, !llvm.ptr, i64) -> ()
  func.return
}
func.func private @"slarp.cmd-int"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 4294967296 : i64
  %v3 = arith.remsi %v1, %v2 : i64
  %v4 = arith.constant 4294967296 : i64
  %v5 = arith.addi %v3, %v4 : i64
  %v6 = arith.constant 4294967296 : i64
  %v7 = arith.remsi %v5, %v6 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = arith.constant 2147483648 : i64
  %v11 = arith.cmpi slt, %v9, %v10 : i64
  scf.if %v11 {
  %v12 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = llvm.load %v8 : !llvm.ptr -> i64
  %v15 = arith.constant 4294967296 : i64
  %v16 = arith.subi %v14, %v15 : i64
  llvm.store %v16, %v13 : i64, !llvm.ptr
  }
  %v17 = llvm.load %v13 : !llvm.ptr -> i64
  func.return %v17 : i64
}
func.func private @"slarp.cstr="(%v1: !llvm.ptr, %v2: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.getelementptr %v1[%v5] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v7 = llvm.load %v6 : !llvm.ptr -> i8
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v2[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v10 = llvm.load %v9 : !llvm.ptr -> i8
  %v11 = arith.cmpi eq, %v7, %v10 : i8
  llvm.store %v11, %v12 : i1, !llvm.ptr
  scf.if %v11 {
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v1[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v15 = llvm.load %v14 : !llvm.ptr -> i8
  %v16 = arith.constant 0 : i64
  %v17 = arith.trunci %v16 : i64 to i8
  %v18 = arith.cmpi ne, %v15, %v17 : i8
  llvm.store %v18, %v12 : i1, !llvm.ptr
  }
  %v19 = llvm.load %v12 : !llvm.ptr -> i1
  scf.condition(%v19)
  } do {
  %v20 = llvm.load %v4 : !llvm.ptr -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.addi %v20, %v21 : i64
  llvm.store %v22, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v23 = llvm.load %v4 : !llvm.ptr -> i64
  %v24 = llvm.getelementptr %v1[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v25 = llvm.load %v24 : !llvm.ptr -> i8
  %v26 = llvm.load %v4 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v2[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v28 = llvm.load %v27 : !llvm.ptr -> i8
  %v29 = arith.cmpi eq, %v25, %v28 : i8
  func.return %v29 : i1
}
func.func private @"slarp.cstr-len"(%v1: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.getelementptr %v1[%v4] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v6 = llvm.load %v5 : !llvm.ptr -> i8
  %v7 = arith.constant 0 : i64
  %v8 = arith.trunci %v7 : i64 to i8
  %v9 = arith.cmpi ne, %v6, %v8 : i8
  scf.condition(%v9)
  } do {
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = arith.constant 1 : i64
  %v12 = arith.addi %v10, %v11 : i64
  llvm.store %v12, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func private @"slarp.env-get"(%v1: !llvm.ptr) -> !llvm.ptr attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @".str570" : !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = func.call @"setenv"(%v1, %v2, %v3) : (!llvm.ptr, !llvm.ptr, i64) -> i64
  %v5 = func.call @"getenv"(%v1) : (!llvm.ptr) -> !llvm.ptr
  llvm.store %v5, %v6 : !llvm.ptr, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> !llvm.ptr
  %v8 = arith.constant 0 : i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v10 = llvm.load %v9 : !llvm.ptr -> i8
  %v11 = arith.constant 0 : i64
  %v12 = arith.trunci %v11 : i64 to i8
  %v13 = arith.cmpi eq, %v10, %v12 : i8
  scf.if %v13 {
  %v14 = func.call @"unsetenv"(%v1) : (!llvm.ptr) -> i64
  %v15 = llvm.mlir.addressof @".str571" : !llvm.ptr
  llvm.store %v15, %v16 : !llvm.ptr, !llvm.ptr
  } else {
  %v17 = llvm.load %v6 : !llvm.ptr -> !llvm.ptr
  llvm.store %v17, %v16 : !llvm.ptr, !llvm.ptr
  }
  %v18 = llvm.load %v16 : !llvm.ptr -> !llvm.ptr
  func.return %v18 : !llvm.ptr
}
func.func private @"slarp.cmd-put"(%v1: i8) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 1000000 : i64
  %v5 = arith.cmpi sge, %v3, %v4 : i64
  scf.if %v5 {
  %v6 = arith.constant 2 : i64
  %v7 = llvm.mlir.addressof @".str572" : !llvm.ptr
  %v8 = arith.constant 22 : i64
  %v9 = func.call @"write"(%v6, %v7, %v8) : (i64, !llvm.ptr, i64) -> i64
  %v10 = arith.constant 1 : i64
  func.call @"_exit"(%v10) : (i64) -> ()
  }
  %v11 = llvm.mlir.addressof @"slarp.cmd-text" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  llvm.store %v1, %v14 : i8, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  %v19 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  llvm.store %v18, %v19 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.cmd-reset"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = arith.constant 0 : i64
  %v2 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  llvm.store %v1, %v2 : i64, !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = llvm.mlir.addressof @"slarp.cmd-argc" : !llvm.ptr
  llvm.store %v3, %v4 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.cmd-arg"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.cmd-argc" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.constant 10000 : i64
  %v5 = arith.cmpi sge, %v3, %v4 : i64
  scf.if %v5 {
  %v6 = arith.constant 2 : i64
  %v7 = llvm.mlir.addressof @".str573" : !llvm.ptr
  %v8 = arith.constant 24 : i64
  %v9 = func.call @"write"(%v6, %v7, %v8) : (i64, !llvm.ptr, i64) -> i64
  %v10 = arith.constant 1 : i64
  func.call @"_exit"(%v10) : (i64) -> ()
  }
  %v11 = llvm.mlir.addressof @"slarp.cmd-argv" : !llvm.ptr
  %v12 = llvm.mlir.addressof @"slarp.cmd-argc" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v11[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v15 = llvm.mlir.addressof @"slarp.cmd-text" : !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v15[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  llvm.store %v18, %v14 : !llvm.ptr, !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.cmd-argc" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.addi %v20, %v21 : i64
  %v23 = llvm.mlir.addressof @"slarp.cmd-argc" : !llvm.ptr
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = arith.constant 0 : i64
  %v25 = arith.trunci %v24 : i64 to i8
  func.call @"slarp.cmd-put"(%v25) : (i8) -> ()
  func.call @"slarp.cmd-more"(%v1) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.cmd-more"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.constant 1 : i64
  %v7 = arith.subi %v5, %v6 : i64
  %v8 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  llvm.store %v7, %v8 : i64, !llvm.ptr
  scf.while : () -> () {
  %v9 = llvm.load %v3 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v1[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  %v12 = arith.constant 0 : i64
  %v13 = arith.trunci %v12 : i64 to i8
  %v14 = arith.cmpi ne, %v11, %v13 : i8
  scf.condition(%v14)
  } do {
  %v15 = llvm.load %v3 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v1[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v17 = llvm.load %v16 : !llvm.ptr -> i8
  func.call @"slarp.cmd-put"(%v17) : (i8) -> ()
  %v18 = llvm.load %v3 : !llvm.ptr -> i64
  %v19 = arith.constant 1 : i64
  %v20 = arith.addi %v18, %v19 : i64
  llvm.store %v20, %v3 : i64, !llvm.ptr
  scf.yield
  }
  %v21 = arith.constant 0 : i64
  %v22 = arith.trunci %v21 : i64 to i8
  func.call @"slarp.cmd-put"(%v22) : (i8) -> ()
  func.return
}
func.func private @"slarp.cmd"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str574" : !llvm.ptr
  func.call @"slarp.cmd-arg"(%v4) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v5 = llvm.load %v3 : !llvm.ptr -> i64
  %v6 = llvm.getelementptr %v1[%v5] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v7 = llvm.load %v6 : !llvm.ptr -> i8
  %v8 = arith.constant 0 : i64
  %v9 = arith.trunci %v8 : i64 to i8
  %v10 = arith.cmpi ne, %v7, %v9 : i8
  scf.condition(%v10)
  } do {
  %v11 = llvm.load %v3 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v1[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v13 = llvm.load %v12 : !llvm.ptr -> i8
  %v14 = arith.constant 32 : i8
  %v15 = arith.cmpi eq, %v13, %v14 : i8
  scf.if %v15 {
  %v16 = llvm.mlir.addressof @".str575" : !llvm.ptr
  func.call @"slarp.cmd-arg"(%v16) : (!llvm.ptr) -> ()
  } else {
  %v17 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = arith.constant 1 : i64
  %v20 = arith.subi %v18, %v19 : i64
  %v21 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v1[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v24 = llvm.load %v23 : !llvm.ptr -> i8
  func.call @"slarp.cmd-put"(%v24) : (i8) -> ()
  %v25 = arith.constant 0 : i64
  %v26 = arith.trunci %v25 : i64 to i8
  func.call @"slarp.cmd-put"(%v26) : (i8) -> ()
  }
  %v27 = llvm.load %v3 : !llvm.ptr -> i64
  %v28 = arith.constant 1 : i64
  %v29 = arith.addi %v27, %v28 : i64
  llvm.store %v29, %v3 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.cmd-get"(%v1: i64) -> !llvm.ptr attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.cmd-argv" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> !llvm.ptr
  func.return %v4 : !llvm.ptr
}
func.func private @"slarp.cmd-log"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i8 : (i64) -> !llvm.ptr
  %v41 = llvm.alloca %one x i8 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @".str576" : !llvm.ptr
  llvm.store %v1, %v2 : !llvm.ptr, !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  scf.while : () -> () {
  %v7 = llvm.load %v2 : !llvm.ptr -> !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v10 = llvm.load %v9 : !llvm.ptr -> i8
  %v11 = arith.constant 0 : i64
  %v12 = arith.trunci %v11 : i64 to i8
  %v13 = arith.cmpi ne, %v10, %v12 : i8
  scf.condition(%v13)
  } do {
  %v14 = llvm.mlir.addressof @"slarp.cmd-line" : !llvm.ptr
  %v15 = llvm.load %v4 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v17 = llvm.load %v2 : !llvm.ptr -> !llvm.ptr
  %v18 = llvm.load %v4 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v20 = llvm.load %v19 : !llvm.ptr -> i8
  llvm.store %v20, %v16 : i8, !llvm.ptr
  %v21 = llvm.load %v4 : !llvm.ptr -> i64
  %v22 = arith.constant 1 : i64
  %v23 = arith.addi %v21, %v22 : i64
  llvm.store %v23, %v4 : i64, !llvm.ptr
  scf.yield
  }
  scf.while : () -> () {
  %v24 = llvm.load %v6 : !llvm.ptr -> i64
  %v25 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.cmpi slt, %v24, %v26 : i64
  scf.condition(%v27)
  } do {
  %v28 = llvm.mlir.addressof @"slarp.cmd-text" : !llvm.ptr
  %v29 = llvm.load %v6 : !llvm.ptr -> i64
  %v30 = llvm.getelementptr %v28[%v29] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v31 = llvm.load %v30 : !llvm.ptr -> i8
  llvm.store %v31, %v32 : i8, !llvm.ptr
  %v33 = llvm.mlir.addressof @"slarp.cmd-line" : !llvm.ptr
  %v34 = llvm.load %v4 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v36 = llvm.load %v32 : !llvm.ptr -> i8
  %v37 = arith.constant 0 : i64
  %v38 = arith.trunci %v37 : i64 to i8
  %v39 = arith.cmpi eq, %v36, %v38 : i8
  scf.if %v39 {
  %v40 = arith.constant 32 : i8
  llvm.store %v40, %v41 : i8, !llvm.ptr
  } else {
  %v42 = llvm.load %v32 : !llvm.ptr -> i8
  llvm.store %v42, %v41 : i8, !llvm.ptr
  }
  %v43 = llvm.load %v41 : !llvm.ptr -> i8
  llvm.store %v43, %v35 : i8, !llvm.ptr
  %v44 = llvm.load %v4 : !llvm.ptr -> i64
  %v45 = arith.constant 1 : i64
  %v46 = arith.addi %v44, %v45 : i64
  llvm.store %v46, %v4 : i64, !llvm.ptr
  %v47 = llvm.load %v6 : !llvm.ptr -> i64
  %v48 = arith.constant 1 : i64
  %v49 = arith.addi %v47, %v48 : i64
  llvm.store %v49, %v6 : i64, !llvm.ptr
  scf.yield
  }
  %v50 = llvm.mlir.addressof @"slarp.cmd-len" : !llvm.ptr
  %v51 = llvm.load %v50 : !llvm.ptr -> i64
  %v52 = arith.constant 0 : i64
  %v53 = arith.cmpi sgt, %v51, %v52 : i64
  scf.if %v53 {
  %v54 = llvm.mlir.addressof @"slarp.cmd-line" : !llvm.ptr
  %v55 = llvm.load %v4 : !llvm.ptr -> i64
  %v56 = arith.constant 1 : i64
  %v57 = arith.subi %v55, %v56 : i64
  %v58 = llvm.getelementptr %v54[%v57] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v59 = arith.constant 10 : i8
  llvm.store %v59, %v58 : i8, !llvm.ptr
  }
  %v60 = arith.constant 2 : i64
  %v61 = llvm.mlir.addressof @"slarp.cmd-line" : !llvm.ptr
  %v62 = llvm.load %v4 : !llvm.ptr -> i64
  %v63 = func.call @"write"(%v60, %v61, %v62) : (i64, !llvm.ptr, i64) -> i64
  func.return
}
func.func private @"slarp.cmd-streams"(%v1: i64, %v2: i64, %v3: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = arith.constant 3 : i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = arith.constant 0 : i64
  %v7 = func.call @"dup2"(%v1, %v6) : (i64, i64) -> i64
  %v8 = arith.constant 2 : i64
  %v9 = func.call @"dup2"(%v3, %v8) : (i64, i64) -> i64
  %v10 = arith.constant 1 : i64
  %v11 = func.call @"dup2"(%v2, %v10) : (i64, i64) -> i64
  scf.while : () -> () {
  %v12 = llvm.load %v5 : !llvm.ptr -> i64
  %v13 = arith.constant 64 : i64
  %v14 = arith.cmpi slt, %v12, %v13 : i64
  scf.condition(%v14)
  } do {
  %v15 = llvm.load %v5 : !llvm.ptr -> i64
  %v16 = func.call @"close"(%v15) : (i64) -> i64
  %v17 = llvm.load %v5 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = arith.addi %v17, %v18 : i64
  llvm.store %v19, %v5 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.cmd-exec"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.cmd-argv" : !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.cmd-argc" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.getelementptr %v1[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v5 = llvm.mlir.addressof @"slarp.cmd-null" : !llvm.ptr
  %v6 = arith.constant 0 : i64
  %v7 = llvm.getelementptr %v5[%v6] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> !llvm.ptr
  llvm.store %v8, %v4 : !llvm.ptr, !llvm.ptr
  %v9 = arith.constant 0 : i64
  %v10 = func.call @"slarp.cmd-get"(%v9) : (i64) -> !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.cmd-argv" : !llvm.ptr
  %v12 = func.call @"execvp"(%v10, %v11) : (!llvm.ptr, !llvm.ptr) -> i64
  %v13 = arith.constant 2 : i64
  %v14 = llvm.mlir.addressof @".str577" : !llvm.ptr
  %v15 = arith.constant 16 : i64
  %v16 = func.call @"write"(%v13, %v14, %v15) : (i64, !llvm.ptr, i64) -> i64
  %v17 = arith.constant 2 : i64
  %v18 = arith.constant 0 : i64
  %v19 = func.call @"slarp.cmd-get"(%v18) : (i64) -> !llvm.ptr
  %v20 = arith.constant 0 : i64
  %v21 = func.call @"slarp.cmd-get"(%v20) : (i64) -> !llvm.ptr
  %v22 = func.call @"slarp.cstr-len"(%v21) : (!llvm.ptr) -> i64
  %v23 = func.call @"write"(%v17, %v19, %v22) : (i64, !llvm.ptr, i64) -> i64
  %v24 = arith.constant 2 : i64
  %v25 = llvm.mlir.addressof @".str578" : !llvm.ptr
  %v26 = arith.constant 1 : i64
  %v27 = func.call @"write"(%v24, %v25, %v26) : (i64, !llvm.ptr, i64) -> i64
  func.return
}
func.func private @"slarp.cmd-start"(%v1: i64, %v2: i64, %v3: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"fork"() : () -> i64
  %v5 = func.call @"slarp.cmd-int"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi eq, %v7, %v8 : i64
  scf.if %v9 {
  func.call @"slarp.cmd-streams"(%v1, %v2, %v3) : (i64, i64, i64) -> ()
  %v10 = llvm.mlir.addressof @"slarp.cmd-timeout" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = func.call @"alarm"(%v11) : (i64) -> i64
  func.call @"slarp.cmd-exec"() : () -> ()
  %v13 = arith.constant 127 : i64
  func.call @"_exit"(%v13) : (i64) -> ()
  }
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi slt, %v14, %v15 : i64
  scf.if %v16 {
  %v17 = arith.constant 2 : i64
  %v18 = llvm.mlir.addressof @".str579" : !llvm.ptr
  %v19 = arith.constant 17 : i64
  %v20 = func.call @"write"(%v17, %v18, %v19) : (i64, !llvm.ptr, i64) -> i64
  %v21 = arith.constant 1 : i64
  func.call @"_exit"(%v21) : (i64) -> ()
  }
  func.call @"slarp.cmd-reset"() : () -> ()
  %v22 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v22 : i64
}
func.func private @"slarp.cmd-wait-pid"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"slarp.cmd-status" : !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = func.call @"waitpid"(%v1, %v2, %v3) : (i64, !llvm.ptr, i64) -> i64
  %v5 = func.call @"slarp.cmd-int"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"slarp.cmd-status" : !llvm.ptr
  %v8 = arith.constant 0 : i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v10 = llvm.load %v9 : !llvm.ptr -> i8
  %v11 = arith.extui %v10 : i8 to i64
  %v12 = arith.constant 128 : i64
  %v13 = arith.remsi %v11, %v12 : i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.constant 0 : i64
  %v17 = arith.cmpi eq, %v15, %v16 : i64
  scf.if %v17 {
  %v18 = llvm.mlir.addressof @"slarp.cmd-status" : !llvm.ptr
  %v19 = arith.constant 1 : i64
  %v20 = llvm.getelementptr %v18[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v21 = llvm.load %v20 : !llvm.ptr -> i8
  %v22 = arith.extui %v21 : i8 to i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  } else {
  %v24 = arith.constant 128 : i64
  %v25 = llvm.load %v14 : !llvm.ptr -> i64
  %v26 = arith.addi %v24, %v25 : i64
  llvm.store %v26, %v23 : i64, !llvm.ptr
  }
  %v27 = llvm.load %v23 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"slarp.cmd-code" : !llvm.ptr
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v29 : i64
}
func.func private @"slarp.cmd-wait"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = func.call @"slarp.cmd-wait-pid"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"slarp.cmd-code" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func private @"slarp.cmd-run"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  func.call @"slarp.cmd-log"() : () -> ()
  %v1 = arith.constant 0 : i64
  %v2 = arith.constant 1 : i64
  %v3 = arith.constant 2 : i64
  %v4 = func.call @"slarp.cmd-start"(%v1, %v2, %v3) : (i64, i64, i64) -> i64
  %v5 = func.call @"slarp.cmd-wait"(%v4) : (i64) -> i64
  func.return %v5 : i64
}
func.func private @"slarp.pipe-open"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"slarp.pipe-fds" : !llvm.ptr
  %v2 = func.call @"pipe"(%v1) : (!llvm.ptr) -> i64
  %v3 = func.call @"slarp.cmd-int"(%v2) : (i64) -> i64
  %v4 = arith.constant 0 : i64
  %v5 = arith.cmpi ne, %v3, %v4 : i64
  scf.if %v5 {
  %v6 = arith.constant 2 : i64
  %v7 = llvm.mlir.addressof @".str580" : !llvm.ptr
  %v8 = arith.constant 24 : i64
  %v9 = func.call @"write"(%v6, %v7, %v8) : (i64, !llvm.ptr, i64) -> i64
  %v10 = arith.constant 1 : i64
  func.call @"_exit"(%v10) : (i64) -> ()
  }
  %v11 = arith.constant 0 : i64
  %v12 = func.call @"slarp.pipe-fd"(%v11) : (i64) -> i64
  %v13 = llvm.mlir.addressof @"slarp.pipe-out" : !llvm.ptr
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = arith.constant 4 : i64
  %v15 = func.call @"slarp.pipe-fd"(%v14) : (i64) -> i64
  %v16 = llvm.mlir.addressof @"slarp.pipe-in" : !llvm.ptr
  llvm.store %v15, %v16 : i64, !llvm.ptr
  func.return
}
func.func private @"slarp.pipe-fd"(%v1: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"slarp.pipe-fds" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v4 = llvm.load %v3 : !llvm.ptr -> i8
  %v5 = arith.extui %v4 : i8 to i64
  %v6 = arith.constant 256 : i64
  %v7 = llvm.mlir.addressof @"slarp.pipe-fds" : !llvm.ptr
  %v8 = arith.constant 1 : i64
  %v9 = arith.addi %v1, %v8 : i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  %v12 = arith.extui %v11 : i8 to i64
  %v13 = arith.muli %v6, %v12 : i64
  %v14 = arith.addi %v5, %v13 : i64
  func.return %v14 : i64
}
func.func private @"slarp.file-open"(%v1: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 0 : i64
  %v3 = func.call @"open"(%v1, %v2) : (!llvm.ptr, i64) -> i64
  %v4 = func.call @"slarp.cmd-int"(%v3) : (i64) -> i64
  func.return %v4 : i64
}
func.func private @"slarp.file-create"(%v1: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 420 : i64
  %v3 = func.call @"creat"(%v1, %v2) : (!llvm.ptr, i64) -> i64
  %v4 = func.call @"slarp.cmd-int"(%v3) : (i64) -> i64
  func.return %v4 : i64
}
func.func private @"slarp.usage"() -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @".str581" : !llvm.ptr
  func.call @"slarp.fatal"(%v1) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.fatal-name"(%v1: !llvm.ptr, %v2: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = arith.constant 2 : i64
  %v4 = func.call @"slarp.str-len"(%v1) : (!llvm.ptr) -> i64
  %v5 = func.call @"write"(%v3, %v1, %v4) : (i64, !llvm.ptr, i64) -> i64
  %v6 = arith.constant 2 : i64
  %v7 = func.call @"slarp.str-len"(%v2) : (!llvm.ptr) -> i64
  %v8 = func.call @"write"(%v6, %v2, %v7) : (i64, !llvm.ptr, i64) -> i64
  %v9 = llvm.mlir.addressof @".str582" : !llvm.ptr
  func.call @"slarp.fatal"(%v9) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.is-empty"(%v1: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 0 : i64
  %v3 = llvm.getelementptr %v1[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v4 = llvm.load %v3 : !llvm.ptr -> i8
  %v5 = arith.constant 0 : i64
  %v6 = arith.trunci %v5 : i64 to i8
  %v7 = arith.cmpi eq, %v4, %v6 : i8
  func.return %v7 : i1
}
func.func private @"slarp.last-index"(%v1: !llvm.ptr, %v2: i8) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.str-len"(%v1) : (!llvm.ptr) -> i64
  %v4 = arith.constant 1 : i64
  %v5 = arith.subi %v3, %v4 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  scf.while : () -> () {
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi sge, %v7, %v8 : i64
  llvm.store %v9, %v10 : i1, !llvm.ptr
  scf.if %v9 {
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v1[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v13 = llvm.load %v12 : !llvm.ptr -> i8
  %v14 = arith.cmpi ne, %v13, %v2 : i8
  llvm.store %v14, %v10 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v10 : !llvm.ptr -> i1
  scf.condition(%v15)
  } do {
  %v16 = llvm.load %v6 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.subi %v16, %v17 : i64
  llvm.store %v18, %v6 : i64, !llvm.ptr
  scf.yield
  }
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v19 : i64
}
func.func private @"slarp.ends-in"(%v1: !llvm.ptr, %v2: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.str-len"(%v1) : (!llvm.ptr) -> i64
  %v4 = func.call @"slarp.str-len"(%v2) : (!llvm.ptr) -> i64
  %v5 = arith.subi %v3, %v4 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi sge, %v7, %v8 : i64
  llvm.store %v9, %v10 : i1, !llvm.ptr
  scf.if %v9 {
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v1[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v13 = func.call @"slarp.cstr="(%v12, %v2) : (!llvm.ptr, !llvm.ptr) -> i1
  llvm.store %v13, %v10 : i1, !llvm.ptr
  }
  %v14 = llvm.load %v10 : !llvm.ptr -> i1
  func.return %v14 : i1
}
func.func private @"slarp.copy-text"(%v1: !llvm.ptr, %v2: i64, %v3: !llvm.ptr, %v4: i64) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.addi %v2, %v4 : i64
  %v8 = arith.constant 4999 : i64
  func.call @"slarp.check-room"(%v7, %v8) : (i64, i64) -> ()
  scf.while : () -> () {
  %v9 = llvm.load %v6 : !llvm.ptr -> i64
  %v10 = arith.cmpi slt, %v9, %v4 : i64
  scf.condition(%v10)
  } do {
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  %v12 = arith.addi %v2, %v11 : i64
  %v13 = llvm.getelementptr %v1[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v14 = llvm.load %v6 : !llvm.ptr -> i64
  %v15 = llvm.getelementptr %v3[%v14] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v16 = llvm.load %v15 : !llvm.ptr -> i8
  llvm.store %v16, %v13 : i8, !llvm.ptr
  %v17 = llvm.load %v6 : !llvm.ptr -> i64
  %v18 = arith.constant 1 : i64
  %v19 = arith.addi %v17, %v18 : i64
  llvm.store %v19, %v6 : i64, !llvm.ptr
  scf.yield
  }
  %v20 = arith.addi %v2, %v4 : i64
  %v21 = llvm.getelementptr %v1[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v22 = arith.constant 0 : i64
  %v23 = arith.trunci %v22 : i64 to i8
  llvm.store %v23, %v21 : i8, !llvm.ptr
  %v24 = arith.addi %v2, %v4 : i64
  func.return %v24 : i64
}
func.func private @"slarp.is-program"(%v1: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 1 : i64
  %v3 = func.call @"access"(%v1, %v2) : (!llvm.ptr, i64) -> i64
  %v4 = func.call @"slarp.from-c-int"(%v3) : (i64) -> i64
  %v5 = arith.constant 0 : i64
  %v6 = arith.cmpi eq, %v4, %v5 : i64
  func.return %v6 : i1
}
func.func private @"slarp.search-path"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v39 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v52 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @".str583" : !llvm.ptr
  %v3 = func.call @"slarp.env-get"(%v2) : (!llvm.ptr) -> !llvm.ptr
  llvm.store %v3, %v4 : !llvm.ptr, !llvm.ptr
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 1 : i1
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.while : () -> () {
  %v9 = llvm.load %v8 : !llvm.ptr -> i1
  scf.condition(%v9)
  } do {
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  scf.while : () -> () {
  %v12 = llvm.load %v4 : !llvm.ptr -> !llvm.ptr
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v15 = llvm.load %v14 : !llvm.ptr -> i8
  %v16 = arith.constant 58 : i8
  %v17 = arith.cmpi ne, %v15, %v16 : i8
  llvm.store %v17, %v18 : i1, !llvm.ptr
  scf.if %v17 {
  %v19 = llvm.load %v4 : !llvm.ptr -> !llvm.ptr
  %v20 = llvm.load %v11 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v22 = llvm.load %v21 : !llvm.ptr -> i8
  %v23 = arith.constant 0 : i64
  %v24 = arith.trunci %v23 : i64 to i8
  %v25 = arith.cmpi ne, %v22, %v24 : i8
  llvm.store %v25, %v18 : i1, !llvm.ptr
  }
  %v26 = llvm.load %v18 : !llvm.ptr -> i1
  scf.condition(%v26)
  } do {
  %v27 = llvm.load %v11 : !llvm.ptr -> i64
  %v28 = arith.constant 1 : i64
  %v29 = arith.addi %v27, %v28 : i64
  llvm.store %v29, %v11 : i64, !llvm.ptr
  scf.yield
  }
  %v30 = llvm.mlir.addressof @"slarp.self-path" : !llvm.ptr
  %v31 = arith.constant 0 : i64
  %v32 = llvm.load %v4 : !llvm.ptr -> !llvm.ptr
  %v33 = llvm.load %v6 : !llvm.ptr -> i64
  %v34 = llvm.getelementptr %v32[%v33] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v35 = llvm.load %v11 : !llvm.ptr -> i64
  %v36 = llvm.load %v6 : !llvm.ptr -> i64
  %v37 = arith.subi %v35, %v36 : i64
  %v38 = func.call @"slarp.copy-text"(%v30, %v31, %v34, %v37) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  llvm.store %v38, %v39 : i64, !llvm.ptr
  %v40 = llvm.mlir.addressof @"slarp.self-path" : !llvm.ptr
  %v41 = llvm.mlir.addressof @"slarp.self-path" : !llvm.ptr
  %v42 = llvm.load %v39 : !llvm.ptr -> i64
  %v43 = llvm.mlir.addressof @".str584" : !llvm.ptr
  %v44 = arith.constant 1 : i64
  %v45 = func.call @"slarp.copy-text"(%v41, %v42, %v43, %v44) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  %v46 = func.call @"slarp.str-len"(%v1) : (!llvm.ptr) -> i64
  %v47 = func.call @"slarp.copy-text"(%v40, %v45, %v1, %v46) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  %v48 = llvm.mlir.addressof @"slarp.self-path" : !llvm.ptr
  %v49 = func.call @"slarp.is-program"(%v48) : (!llvm.ptr) -> i1
  %v50 = arith.constant 1 : i1
  %v51 = arith.xori %v49, %v50 : i1
  llvm.store %v51, %v52 : i1, !llvm.ptr
  scf.if %v51 {
  %v53 = llvm.load %v4 : !llvm.ptr -> !llvm.ptr
  %v54 = llvm.load %v11 : !llvm.ptr -> i64
  %v55 = llvm.getelementptr %v53[%v54] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v56 = llvm.load %v55 : !llvm.ptr -> i8
  %v57 = arith.constant 58 : i8
  %v58 = arith.cmpi eq, %v56, %v57 : i8
  llvm.store %v58, %v52 : i1, !llvm.ptr
  }
  %v59 = llvm.load %v52 : !llvm.ptr -> i1
  llvm.store %v59, %v8 : i1, !llvm.ptr
  %v60 = llvm.load %v11 : !llvm.ptr -> i64
  %v61 = arith.constant 1 : i64
  %v62 = arith.addi %v60, %v61 : i64
  llvm.store %v62, %v6 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func private @"slarp.find-std"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @".str585" : !llvm.ptr
  %v3 = func.call @"slarp.env-get"(%v2) : (!llvm.ptr) -> !llvm.ptr
  %v4 = func.call @"slarp.is-empty"(%v3) : (!llvm.ptr) -> i1
  scf.if %v4 {
  %v5 = arith.constant 47 : i8
  %v6 = func.call @"slarp.last-index"(%v1, %v5) : (!llvm.ptr, i8) -> i64
  %v7 = arith.constant 0 : i64
  %v8 = arith.cmpi slt, %v6, %v7 : i64
  scf.if %v8 {
  func.call @"slarp.search-path"(%v1) : (!llvm.ptr) -> ()
  } else {
  %v9 = llvm.mlir.addressof @"slarp.self-path" : !llvm.ptr
  %v10 = arith.constant 0 : i64
  %v11 = func.call @"slarp.str-len"(%v1) : (!llvm.ptr) -> i64
  %v12 = func.call @"slarp.copy-text"(%v9, %v10, %v1, %v11) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  }
  %v13 = llvm.mlir.addressof @"slarp.self-path" : !llvm.ptr
  %v14 = func.call @"slarp.is-program"(%v13) : (!llvm.ptr) -> i1
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"slarp.self-path" : !llvm.ptr
  %v16 = llvm.mlir.addressof @"slarp.std-path" : !llvm.ptr
  %v17 = func.call @"realpath"(%v15, %v16) : (!llvm.ptr, !llvm.ptr) -> !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.std-path" : !llvm.ptr
  %v19 = llvm.mlir.addressof @"slarp.std-path" : !llvm.ptr
  %v20 = arith.constant 47 : i8
  %v21 = func.call @"slarp.last-index"(%v19, %v20) : (!llvm.ptr, i8) -> i64
  %v22 = arith.constant 1 : i64
  %v23 = arith.addi %v21, %v22 : i64
  %v24 = llvm.mlir.addressof @".str586" : !llvm.ptr
  %v25 = arith.constant 3 : i64
  %v26 = func.call @"slarp.copy-text"(%v18, %v23, %v24, %v25) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  %v27 = llvm.mlir.addressof @".str587" : !llvm.ptr
  %v28 = llvm.mlir.addressof @"slarp.std-path" : !llvm.ptr
  %v29 = arith.constant 1 : i64
  %v30 = func.call @"setenv"(%v27, %v28, %v29) : (!llvm.ptr, !llvm.ptr, i64) -> i64
  }
  }
  func.return
}
func.func private @"slarp.has-mlir"(%v1: !llvm.ptr) -> i1 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  func.call @"slarp.cmd-arg"(%v1) : (!llvm.ptr) -> ()
  %v2 = llvm.mlir.addressof @".str588" : !llvm.ptr
  func.call @"slarp.cmd-more"(%v2) : (!llvm.ptr) -> ()
  %v3 = arith.constant 0 : i64
  %v4 = func.call @"slarp.cmd-get"(%v3) : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.is-program"(%v4) : (!llvm.ptr) -> i1
  llvm.store %v5, %v6 : i1, !llvm.ptr
  func.call @"slarp.cmd-reset"() : () -> ()
  %v7 = llvm.load %v6 : !llvm.ptr -> i1
  func.return %v7 : i1
}
func.func private @"slarp.llvm-prefix"() -> !llvm.ptr attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @".str589" : !llvm.ptr
  %v2 = func.call @"slarp.env-get"(%v1) : (!llvm.ptr) -> !llvm.ptr
  llvm.store %v2, %v3 : !llvm.ptr, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> !llvm.ptr
  %v5 = func.call @"slarp.is-empty"(%v4) : (!llvm.ptr) -> i1
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v5, %v6 : i1
  scf.if %v7 {
  %v8 = llvm.load %v3 : !llvm.ptr -> !llvm.ptr
  llvm.store %v8, %v9 : !llvm.ptr, !llvm.ptr
  } else {
  %v10 = llvm.mlir.addressof @".str590" : !llvm.ptr
  %v11 = func.call @"slarp.has-mlir"(%v10) : (!llvm.ptr) -> i1
  scf.if %v11 {
  %v12 = llvm.mlir.addressof @".str591" : !llvm.ptr
  llvm.store %v12, %v13 : !llvm.ptr, !llvm.ptr
  } else {
  %v14 = llvm.mlir.addressof @".str592" : !llvm.ptr
  %v15 = func.call @"slarp.has-mlir"(%v14) : (!llvm.ptr) -> i1
  scf.if %v15 {
  %v16 = llvm.mlir.addressof @".str593" : !llvm.ptr
  llvm.store %v16, %v17 : !llvm.ptr, !llvm.ptr
  } else {
  %v18 = llvm.mlir.addressof @".str594" : !llvm.ptr
  %v19 = func.call @"slarp.has-mlir"(%v18) : (!llvm.ptr) -> i1
  scf.if %v19 {
  %v20 = llvm.mlir.addressof @".str595" : !llvm.ptr
  llvm.store %v20, %v21 : !llvm.ptr, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @".str596" : !llvm.ptr
  %v23 = func.call @"slarp.has-mlir"(%v22) : (!llvm.ptr) -> i1
  scf.if %v23 {
  %v24 = llvm.mlir.addressof @".str597" : !llvm.ptr
  llvm.store %v24, %v25 : !llvm.ptr, !llvm.ptr
  } else {
  %v26 = llvm.mlir.addressof @".str598" : !llvm.ptr
  func.call @"slarp.fatal"(%v26) : (!llvm.ptr) -> ()
  %v27 = llvm.mlir.addressof @".str599" : !llvm.ptr
  llvm.store %v27, %v25 : !llvm.ptr, !llvm.ptr
  }
  %v28 = llvm.load %v25 : !llvm.ptr -> !llvm.ptr
  llvm.store %v28, %v21 : !llvm.ptr, !llvm.ptr
  }
  %v29 = llvm.load %v21 : !llvm.ptr -> !llvm.ptr
  llvm.store %v29, %v17 : !llvm.ptr, !llvm.ptr
  }
  %v30 = llvm.load %v17 : !llvm.ptr -> !llvm.ptr
  llvm.store %v30, %v13 : !llvm.ptr, !llvm.ptr
  }
  %v31 = llvm.load %v13 : !llvm.ptr -> !llvm.ptr
  llvm.store %v31, %v9 : !llvm.ptr, !llvm.ptr
  }
  %v32 = llvm.load %v9 : !llvm.ptr -> !llvm.ptr
  func.return %v32 : !llvm.ptr
}
func.func private @"slarp.llvm"(%v1: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.llvm-prefix"() : () -> !llvm.ptr
  llvm.store %v2, %v3 : !llvm.ptr, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.cmd-arg"(%v4) : (!llvm.ptr) -> ()
  %v5 = llvm.mlir.addressof @".str600" : !llvm.ptr
  func.call @"slarp.cmd-more"(%v5) : (!llvm.ptr) -> ()
  func.call @"slarp.cmd-more"(%v1) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.start-compile"(%v1: i64, %v2: i64, %v3: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"fork"() : () -> i64
  %v5 = func.call @"slarp.from-c-int"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi slt, %v7, %v8 : i64
  scf.if %v9 {
  %v10 = llvm.mlir.addressof @".str601" : !llvm.ptr
  func.call @"slarp.fatal"(%v10) : (!llvm.ptr) -> ()
  }
  %v11 = llvm.load %v6 : !llvm.ptr -> i64
  %v12 = arith.constant 0 : i64
  %v13 = arith.cmpi eq, %v11, %v12 : i64
  scf.if %v13 {
  %v14 = arith.constant 2 : i64
  func.call @"slarp.cmd-streams"(%v1, %v2, %v14) : (i64, i64, i64) -> ()
  %v15 = llvm.mlir.addressof @".str602" : !llvm.ptr
  %v16 = arith.constant 1 : i64
  %v17 = func.call @"setenv"(%v15, %v3, %v16) : (!llvm.ptr, !llvm.ptr, i64) -> i64
  func.call @"slarp.compile"() : () -> ()
  %v18 = arith.constant 0 : i64
  func.call @"exit"(%v18) : (i64) -> ()
  }
  %v19 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v19 : i64
}
func.func private @"slarp.open-source"(%v1: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.file-open"(%v1) : (!llvm.ptr) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 0 : i64
  %v6 = arith.cmpi slt, %v4, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @".str603" : !llvm.ptr
  func.call @"slarp.fatal-name"(%v7, %v1) : (!llvm.ptr, !llvm.ptr) -> ()
  }
  %v8 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v8 : i64
}
func.func private @"slarp.open-temp"() -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @".str604" : !llvm.ptr
  %v2 = func.call @"slarp.env-get"(%v1) : (!llvm.ptr) -> !llvm.ptr
  llvm.store %v2, %v3 : !llvm.ptr, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> !llvm.ptr
  %v5 = func.call @"slarp.is-empty"(%v4) : (!llvm.ptr) -> i1
  scf.if %v5 {
  %v6 = llvm.mlir.addressof @".str605" : !llvm.ptr
  llvm.store %v6, %v7 : !llvm.ptr, !llvm.ptr
  } else {
  %v8 = llvm.load %v3 : !llvm.ptr -> !llvm.ptr
  llvm.store %v8, %v7 : !llvm.ptr, !llvm.ptr
  }
  %v9 = llvm.load %v7 : !llvm.ptr -> !llvm.ptr
  llvm.store %v9, %v10 : !llvm.ptr, !llvm.ptr
  %v11 = llvm.mlir.addressof @"slarp.temp-path" : !llvm.ptr
  %v12 = arith.constant 0 : i64
  %v13 = llvm.load %v10 : !llvm.ptr -> !llvm.ptr
  %v14 = llvm.load %v10 : !llvm.ptr -> !llvm.ptr
  %v15 = func.call @"slarp.str-len"(%v14) : (!llvm.ptr) -> i64
  %v16 = func.call @"slarp.copy-text"(%v11, %v12, %v13, %v15) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @"slarp.temp-path" : !llvm.ptr
  %v19 = llvm.load %v17 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @".str606" : !llvm.ptr
  %v21 = arith.constant 13 : i64
  %v22 = func.call @"slarp.copy-text"(%v18, %v19, %v20, %v21) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  %v23 = llvm.mlir.addressof @"slarp.temp-path" : !llvm.ptr
  %v24 = func.call @"mkstemp"(%v23) : (!llvm.ptr) -> i64
  %v25 = func.call @"slarp.from-c-int"(%v24) : (i64) -> i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = arith.constant 0 : i64
  %v29 = arith.cmpi slt, %v27, %v28 : i64
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @".str607" : !llvm.ptr
  %v31 = llvm.load %v10 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.fatal-name"(%v30, %v31) : (!llvm.ptr, !llvm.ptr) -> ()
  }
  %v32 = llvm.mlir.addressof @"slarp.temp-path" : !llvm.ptr
  %v33 = func.call @"unlink"(%v32) : (!llvm.ptr) -> i64
  %v34 = llvm.load %v26 : !llvm.ptr -> i64
  func.return %v34 : i64
}
func.func private @"slarp.check-step"(%v1: i64, %v2: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = arith.constant 128 : i64
  %v4 = arith.cmpi sgt, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @".str608" : !llvm.ptr
  func.call @"slarp.fatal-name"(%v5, %v2) : (!llvm.ptr, !llvm.ptr) -> ()
  }
  %v6 = arith.constant 0 : i64
  %v7 = arith.cmpi ne, %v1, %v6 : i64
  scf.if %v7 {
  %v8 = arith.constant 1 : i64
  func.call @"exit"(%v8) : (i64) -> ()
  }
  func.return
}
func.func private @"slarp.to-llvm"(%v1: !llvm.ptr) -> i64 attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"slarp.open-source"(%v1) : (!llvm.ptr) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = func.call @"slarp.open-temp"() : () -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.mlir.addressof @".str609" : !llvm.ptr
  %v11 = func.call @"slarp.ends-in"(%v1, %v10) : (!llvm.ptr, !llvm.ptr) -> i1
  %v12 = arith.constant 1 : i1
  %v13 = arith.xori %v11, %v12 : i1
  scf.if %v13 {
  func.call @"slarp.pipe-open"() : () -> ()
  %v14 = llvm.mlir.addressof @"slarp.pipe-out" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v7 : i64, !llvm.ptr
  %v16 = llvm.load %v3 : !llvm.ptr -> i64
  %v17 = llvm.mlir.addressof @"slarp.pipe-in" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = func.call @"slarp.start-compile"(%v16, %v18, %v1) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v19, %v9 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"slarp.pipe-in" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = func.call @"close"(%v21) : (i64) -> i64
  }
  func.call @"slarp.pipe-open"() : () -> ()
  %v23 = llvm.mlir.addressof @".str610" : !llvm.ptr
  func.call @"slarp.llvm"(%v23) : (!llvm.ptr) -> ()
  %v24 = llvm.mlir.addressof @".str611" : !llvm.ptr
  func.call @"slarp.cmd"(%v24) : (!llvm.ptr) -> ()
  %v25 = llvm.mlir.addressof @".str612" : !llvm.ptr
  func.call @"slarp.cmd"(%v25) : (!llvm.ptr) -> ()
  %v26 = llvm.load %v7 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"slarp.pipe-in" : !llvm.ptr
  %v28 = llvm.load %v27 : !llvm.ptr -> i64
  %v29 = arith.constant 2 : i64
  %v30 = func.call @"slarp.cmd-start"(%v26, %v28, %v29) : (i64, i64, i64) -> i64
  llvm.store %v30, %v31 : i64, !llvm.ptr
  %v32 = llvm.mlir.addressof @"slarp.pipe-out" : !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  %v35 = llvm.mlir.addressof @"slarp.pipe-in" : !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = func.call @"close"(%v36) : (i64) -> i64
  %v38 = llvm.mlir.addressof @".str613" : !llvm.ptr
  func.call @"slarp.llvm"(%v38) : (!llvm.ptr) -> ()
  %v39 = llvm.mlir.addressof @".str614" : !llvm.ptr
  func.call @"slarp.cmd"(%v39) : (!llvm.ptr) -> ()
  %v40 = llvm.load %v34 : !llvm.ptr -> i64
  %v41 = llvm.load %v5 : !llvm.ptr -> i64
  %v42 = arith.constant 2 : i64
  %v43 = func.call @"slarp.cmd-start"(%v40, %v41, %v42) : (i64, i64, i64) -> i64
  llvm.store %v43, %v44 : i64, !llvm.ptr
  %v45 = llvm.load %v34 : !llvm.ptr -> i64
  %v46 = func.call @"close"(%v45) : (i64) -> i64
  %v47 = llvm.load %v3 : !llvm.ptr -> i64
  %v48 = func.call @"close"(%v47) : (i64) -> i64
  %v49 = llvm.load %v7 : !llvm.ptr -> i64
  %v50 = llvm.load %v3 : !llvm.ptr -> i64
  %v51 = arith.cmpi ne, %v49, %v50 : i64
  scf.if %v51 {
  %v52 = llvm.load %v7 : !llvm.ptr -> i64
  %v53 = func.call @"close"(%v52) : (i64) -> i64
  }
  %v54 = llvm.load %v9 : !llvm.ptr -> i64
  %v55 = arith.constant 0 : i64
  %v56 = arith.cmpi ne, %v54, %v55 : i64
  scf.if %v56 {
  %v57 = llvm.load %v9 : !llvm.ptr -> i64
  %v58 = func.call @"slarp.cmd-wait"(%v57) : (i64) -> i64
  %v59 = llvm.mlir.addressof @".str615" : !llvm.ptr
  func.call @"slarp.check-step"(%v58, %v59) : (i64, !llvm.ptr) -> ()
  }
  %v60 = llvm.load %v31 : !llvm.ptr -> i64
  %v61 = func.call @"slarp.cmd-wait"(%v60) : (i64) -> i64
  %v62 = llvm.mlir.addressof @".str616" : !llvm.ptr
  func.call @"slarp.check-step"(%v61, %v62) : (i64, !llvm.ptr) -> ()
  %v63 = llvm.load %v44 : !llvm.ptr -> i64
  %v64 = func.call @"slarp.cmd-wait"(%v63) : (i64) -> i64
  %v65 = llvm.mlir.addressof @".str617" : !llvm.ptr
  func.call @"slarp.check-step"(%v64, %v65) : (i64, !llvm.ptr) -> ()
  %v66 = llvm.load %v5 : !llvm.ptr -> i64
  %v67 = arith.constant 0 : i64
  %v68 = arith.constant 0 : i64
  %v69 = func.call @"lseek"(%v66, %v67, %v68) : (i64, i64, i64) -> i64
  %v70 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v70 : i64
}
func.func private @"slarp.run-program"(%v1: !llvm.ptr, %v2: i64, %v3: !llvm.ptr, %v4: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v5 = func.call @"slarp.to-llvm"(%v1) : (!llvm.ptr) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  llvm.store %v4, %v7 : i64, !llvm.ptr
  %v8 = llvm.mlir.addressof @".str618" : !llvm.ptr
  func.call @"slarp.llvm"(%v8) : (!llvm.ptr) -> ()
  %v9 = llvm.mlir.addressof @".str619" : !llvm.ptr
  func.call @"slarp.cmd-arg"(%v9) : (!llvm.ptr) -> ()
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"slarp.cmd-digits"(%v10) : (i64) -> ()
  scf.while : () -> () {
  %v11 = llvm.load %v7 : !llvm.ptr -> i64
  %v12 = arith.cmpi slt, %v11, %v2 : i64
  scf.condition(%v12)
  } do {
  %v13 = llvm.load %v7 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v3[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.cmd-arg"(%v15) : (!llvm.ptr) -> ()
  %v16 = llvm.load %v7 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = arith.addi %v16, %v17 : i64
  llvm.store %v18, %v7 : i64, !llvm.ptr
  scf.yield
  }
  func.call @"slarp.cmd-exec"() : () -> ()
  %v19 = arith.constant 127 : i64
  func.call @"exit"(%v19) : (i64) -> ()
  func.return
}
func.func private @"slarp.cmd-digits"(%v1: i64) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 10 : i64
  %v3 = arith.cmpi sge, %v1, %v2 : i64
  scf.if %v3 {
  %v4 = arith.constant 10 : i64
  %v5 = arith.divsi %v1, %v4 : i64
  func.call @"slarp.cmd-digits"(%v5) : (i64) -> ()
  }
  %v6 = llvm.mlir.addressof @"slarp.digit" : !llvm.ptr
  %v7 = arith.constant 0 : i64
  %v8 = llvm.getelementptr %v6[%v7] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v9 = arith.constant 48 : i64
  %v10 = arith.constant 10 : i64
  %v11 = arith.remsi %v1, %v10 : i64
  %v12 = arith.addi %v9, %v11 : i64
  %v13 = arith.trunci %v12 : i64 to i8
  llvm.store %v13, %v8 : i8, !llvm.ptr
  %v14 = llvm.mlir.addressof @"slarp.digit" : !llvm.ptr
  func.call @"slarp.cmd-more"(%v14) : (!llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.compile-program"(%v1: !llvm.ptr, %v2: !llvm.ptr) -> () attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.to-llvm"(%v1) : (!llvm.ptr) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str620" : !llvm.ptr
  func.call @"slarp.llvm"(%v5) : (!llvm.ptr) -> ()
  %v6 = llvm.mlir.addressof @".str621" : !llvm.ptr
  func.call @"slarp.cmd"(%v6) : (!llvm.ptr) -> ()
  func.call @"slarp.cmd-arg"(%v2) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  %v8 = arith.constant 1 : i64
  %v9 = arith.constant 2 : i64
  %v10 = func.call @"slarp.cmd-start"(%v7, %v8, %v9) : (i64, i64, i64) -> i64
  %v11 = func.call @"slarp.cmd-wait"(%v10) : (i64) -> i64
  %v12 = llvm.mlir.addressof @".str622" : !llvm.ptr
  func.call @"slarp.check-step"(%v11, %v12) : (i64, !llvm.ptr) -> ()
  func.return
}
func.func private @"slarp.default-out"(%v1: !llvm.ptr) -> !llvm.ptr attributes {llvm.linkage = #llvm.linkage<internal>} {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @".str623" : !llvm.ptr
  %v3 = func.call @"slarp.ends-in"(%v1, %v2) : (!llvm.ptr, !llvm.ptr) -> i1
  llvm.store %v3, %v4 : i1, !llvm.ptr
  %v5 = arith.constant 1 : i1
  %v6 = arith.xori %v3, %v5 : i1
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @".str624" : !llvm.ptr
  %v8 = func.call @"slarp.ends-in"(%v1, %v7) : (!llvm.ptr, !llvm.ptr) -> i1
  llvm.store %v8, %v4 : i1, !llvm.ptr
  }
  %v9 = llvm.load %v4 : !llvm.ptr -> i1
  %v10 = arith.constant 1 : i1
  %v11 = arith.xori %v9, %v10 : i1
  scf.if %v11 {
  %v12 = llvm.mlir.addressof @".str625" : !llvm.ptr
  func.call @"slarp.fatal-name"(%v12, %v1) : (!llvm.ptr, !llvm.ptr) -> ()
  }
  %v13 = llvm.mlir.addressof @"slarp.out-path" : !llvm.ptr
  %v14 = arith.constant 0 : i64
  %v15 = arith.constant 46 : i8
  %v16 = func.call @"slarp.last-index"(%v1, %v15) : (!llvm.ptr, i8) -> i64
  %v17 = func.call @"slarp.copy-text"(%v13, %v14, %v1, %v16) : (!llvm.ptr, i64, !llvm.ptr, i64) -> i64
  %v18 = llvm.mlir.addressof @"slarp.out-path" : !llvm.ptr
  func.return %v18 : !llvm.ptr
}
func.func @"main"(%v1: i64, %v2: !llvm.ptr) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"slarp.from-c-int"(%v1) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.constant 1 : i64
  %v7 = arith.cmpi sgt, %v5, %v6 : i64
  scf.if %v7 {
  %v8 = arith.constant 1 : i64
  %v9 = llvm.getelementptr %v2[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> !llvm.ptr
  llvm.store %v10, %v11 : !llvm.ptr, !llvm.ptr
  } else {
  %v12 = llvm.mlir.addressof @".str626" : !llvm.ptr
  llvm.store %v12, %v11 : !llvm.ptr, !llvm.ptr
  }
  %v13 = llvm.load %v11 : !llvm.ptr -> !llvm.ptr
  llvm.store %v13, %v14 : !llvm.ptr, !llvm.ptr
  %v15 = arith.constant 0 : i64
  %v16 = llvm.getelementptr %v2[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.find-std"(%v17) : (!llvm.ptr) -> ()
  %v18 = llvm.load %v14 : !llvm.ptr -> !llvm.ptr
  %v19 = llvm.mlir.addressof @".str627" : !llvm.ptr
  %v20 = func.call @"slarp.cstr="(%v18, %v19) : (!llvm.ptr, !llvm.ptr) -> i1
  llvm.store %v20, %v21 : i1, !llvm.ptr
  %v22 = arith.constant 1 : i1
  %v23 = arith.xori %v20, %v22 : i1
  scf.if %v23 {
  %v24 = llvm.load %v14 : !llvm.ptr -> !llvm.ptr
  %v25 = llvm.mlir.addressof @".str628" : !llvm.ptr
  %v26 = func.call @"slarp.cstr="(%v24, %v25) : (!llvm.ptr, !llvm.ptr) -> i1
  llvm.store %v26, %v21 : i1, !llvm.ptr
  }
  %v27 = llvm.load %v21 : !llvm.ptr -> i1
  scf.if %v27 {
  func.call @"slarp.usage"() : () -> ()
  } else {
  %v28 = llvm.load %v14 : !llvm.ptr -> !llvm.ptr
  %v29 = llvm.mlir.addressof @".str629" : !llvm.ptr
  %v30 = func.call @"slarp.cstr="(%v28, %v29) : (!llvm.ptr, !llvm.ptr) -> i1
  scf.if %v30 {
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  %v32 = arith.constant 3 : i64
  %v33 = arith.cmpi eq, %v31, %v32 : i64
  scf.if %v33 {
  %v34 = arith.constant 2 : i64
  %v35 = llvm.getelementptr %v2[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> !llvm.ptr
  %v37 = arith.constant 2 : i64
  %v38 = llvm.getelementptr %v2[%v37] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> !llvm.ptr
  %v40 = func.call @"slarp.default-out"(%v39) : (!llvm.ptr) -> !llvm.ptr
  func.call @"slarp.compile-program"(%v36, %v40) : (!llvm.ptr, !llvm.ptr) -> ()
  } else {
  %v41 = llvm.load %v4 : !llvm.ptr -> i64
  %v42 = arith.constant 5 : i64
  %v43 = arith.cmpi eq, %v41, %v42 : i64
  llvm.store %v43, %v44 : i1, !llvm.ptr
  scf.if %v43 {
  %v45 = arith.constant 3 : i64
  %v46 = llvm.getelementptr %v2[%v45] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> !llvm.ptr
  %v48 = llvm.mlir.addressof @".str630" : !llvm.ptr
  %v49 = func.call @"slarp.cstr="(%v47, %v48) : (!llvm.ptr, !llvm.ptr) -> i1
  llvm.store %v49, %v44 : i1, !llvm.ptr
  }
  %v50 = llvm.load %v44 : !llvm.ptr -> i1
  scf.if %v50 {
  %v51 = arith.constant 2 : i64
  %v52 = llvm.getelementptr %v2[%v51] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v53 = llvm.load %v52 : !llvm.ptr -> !llvm.ptr
  %v54 = arith.constant 4 : i64
  %v55 = llvm.getelementptr %v2[%v54] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v56 = llvm.load %v55 : !llvm.ptr -> !llvm.ptr
  func.call @"slarp.compile-program"(%v53, %v56) : (!llvm.ptr, !llvm.ptr) -> ()
  } else {
  func.call @"slarp.usage"() : () -> ()
  }
  }
  } else {
  %v57 = llvm.load %v14 : !llvm.ptr -> !llvm.ptr
  %v58 = llvm.mlir.addressof @".str631" : !llvm.ptr
  %v59 = func.call @"slarp.cstr="(%v57, %v58) : (!llvm.ptr, !llvm.ptr) -> i1
  scf.if %v59 {
  %v60 = llvm.load %v4 : !llvm.ptr -> i64
  %v61 = arith.constant 3 : i64
  %v62 = arith.cmpi sgt, %v60, %v61 : i64
  scf.if %v62 {
  func.call @"slarp.usage"() : () -> ()
  }
  %v63 = llvm.load %v4 : !llvm.ptr -> i64
  %v64 = arith.constant 3 : i64
  %v65 = arith.cmpi eq, %v63, %v64 : i64
  scf.if %v65 {
  %v66 = arith.constant 2 : i64
  %v67 = llvm.getelementptr %v2[%v66] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v68 = llvm.load %v67 : !llvm.ptr -> !llvm.ptr
  %v69 = func.call @"slarp.open-source"(%v68) : (!llvm.ptr) -> i64
  %v70 = arith.constant 0 : i64
  %v71 = func.call @"dup2"(%v69, %v70) : (i64, i64) -> i64
  %v72 = llvm.mlir.addressof @".str632" : !llvm.ptr
  %v73 = arith.constant 2 : i64
  %v74 = llvm.getelementptr %v2[%v73] : (!llvm.ptr, i64) -> !llvm.ptr, !llvm.ptr
  %v75 = llvm.load %v74 : !llvm.ptr -> !llvm.ptr
  %v76 = arith.constant 1 : i64
  %v77 = func.call @"setenv"(%v72, %v75, %v76) : (!llvm.ptr, !llvm.ptr, i64) -> i64
  }
  func.call @"slarp.compile"() : () -> ()
  } else {
  %v78 = llvm.load %v14 : !llvm.ptr -> !llvm.ptr
  %v79 = llvm.load %v4 : !llvm.ptr -> i64
  %v80 = arith.constant 2 : i64
  func.call @"slarp.run-program"(%v78, %v79, %v2, %v80) : (!llvm.ptr, i64, !llvm.ptr, i64) -> ()
  }
  }
  }
  %v81 = arith.constant 0 : i64
  func.return %v81 : i64
}
llvm.mlir.global internal constant @".str0"("slarp: input too large, a compiler table is full\0A\00")
llvm.mlir.global internal constant @".str1"("line \00")
llvm.mlir.global internal constant @".str2"("slarp: \00")
llvm.mlir.global internal constant @".str3"(": \00")
llvm.mlir.global internal constant @".str4"(": \00")
llvm.mlir.global internal constant @".str5"("unclosed bracket\00")
llvm.mlir.global internal constant @".str6"("unclosed string\00")
llvm.mlir.global internal constant @".str7"("space\00")
llvm.mlir.global internal constant @".str8"("newline\00")
llvm.mlir.global internal constant @".str9"("tab\00")
llvm.mlir.global internal constant @".str10"("return\00")
llvm.mlir.global internal constant @".str11"("unknown character name\00")
llvm.mlir.global internal constant @".str12"("integer literal too large\00")
llvm.mlir.global internal constant @".str13"("bad number\00")
llvm.mlir.global internal constant @".str14"("unexpected character\00")
llvm.mlir.global internal constant @".str15"("nested too deeply\00")
llvm.mlir.global internal constant @".str16"("unexpected end of input\00")
llvm.mlir.global internal constant @".str17"("(Fn [\00")
llvm.mlir.global internal constant @".str18"("] \00")
llvm.mlir.global internal constant @".str19"(")\00")
llvm.mlir.global internal constant @".str20"("Unit\00")
llvm.mlir.global internal constant @".str21"("Bool\00")
llvm.mlir.global internal constant @".str22"("Byte\00")
llvm.mlir.global internal constant @".str23"("Int\00")
llvm.mlir.global internal constant @".str24"("(Ptr \00")
llvm.mlir.global internal constant @".str25"("(Ref \00")
llvm.mlir.global internal constant @".str26"("(Array \00")
llvm.mlir.global internal constant @".str27"(")\00")
llvm.mlir.global internal constant @".str28"("()\00")
llvm.mlir.global internal constant @".str29"("i1\00")
llvm.mlir.global internal constant @".str30"("i8\00")
llvm.mlir.global internal constant @".str31"("i64\00")
llvm.mlir.global internal constant @".str32"("!llvm.struct<(ptr, i64, i64)>\00")
llvm.mlir.global internal constant @".str33"("!llvm.struct<(ptr, ptr)>\00")
llvm.mlir.global internal constant @".str34"("!llvm.ptr\00")
llvm.mlir.global internal constant @".str35"("!llvm.struct<(\00")
llvm.mlir.global internal constant @".str36"(", \00")
llvm.mlir.global internal constant @".str37"(")>\00")
llvm.mlir.global internal constant @".str38"("expected (Fn [args] ret)\00")
llvm.mlir.global internal constant @".str39"("bad type\00")
llvm.mlir.global internal constant @".str40"("Unit\00")
llvm.mlir.global internal constant @".str41"("Bool\00")
llvm.mlir.global internal constant @".str42"("Byte\00")
llvm.mlir.global internal constant @".str43"("Int\00")
llvm.mlir.global internal constant @".str44"("Ptr\00")
llvm.mlir.global internal constant @".str45"("Ref\00")
llvm.mlir.global internal constant @".str46"("Fn\00")
llvm.mlir.global internal constant @".str47"("Array\00")
llvm.mlir.global internal constant @".str48"("bad type\00")
llvm.mlir.global internal constant @".str49"("bad type\00")
llvm.mlir.global internal constant @".str50"("expected \00")
llvm.mlir.global internal constant @".str51"(", got \00")
llvm.mlir.global internal constant @".str52"("wrong number of arguments\00")
llvm.mlir.global internal constant @".str53"("%v\00")
llvm.mlir.global internal constant @".str54"("  \00")
llvm.mlir.global internal constant @".str55"(" = \00")
llvm.mlir.global internal constant @".str56"("llvm.alloca %one x \00")
llvm.mlir.global internal constant @".str57"(" : (i64) -> !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str58"("llvm.load \00")
llvm.mlir.global internal constant @".str59"(" : !llvm.ptr -> \00")
llvm.mlir.global internal constant @".str60"("  llvm.store \00")
llvm.mlir.global internal constant @".str61"(", \00")
llvm.mlir.global internal constant @".str62"(" : \00")
llvm.mlir.global internal constant @".str63"(", !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str64"("arith.constant \00")
llvm.mlir.global internal constant @".str65"(" : \00")
llvm.mlir.global internal constant @".str66"(", \00")
llvm.mlir.global internal constant @".str67"(" : \00")
llvm.mlir.global internal constant @".str68"("arith.xori\00")
llvm.mlir.global internal constant @".str69"("\00")
llvm.mlir.global internal constant @".str70"("  scf.if \00")
llvm.mlir.global internal constant @".str71"(" {\0A\00")
llvm.mlir.global internal constant @".str72"("@\22\00")
llvm.mlir.global internal constant @".str73"("main\00")
llvm.mlir.global internal constant @".str74"("slarp.\00")
llvm.mlir.global internal constant @".str75"("llvm.mlir.addressof \00")
llvm.mlir.global internal constant @".str76"(" : !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str77"("llvm.mlir.zero : \00")
llvm.mlir.global internal constant @".str78"("llvm.getelementptr \00")
llvm.mlir.global internal constant @".str79"("[0] : (!llvm.ptr) -> !llvm.ptr, i8\0A\00")
llvm.mlir.global internal constant @".str80"("llvm.getelementptr \00")
llvm.mlir.global internal constant @".str81"("[0, \00")
llvm.mlir.global internal constant @".str82"("] : (!llvm.ptr) -> !llvm.ptr, \00")
llvm.mlir.global internal constant @".str83"("llvm.insertvalue \00")
llvm.mlir.global internal constant @".str84"(", \00")
llvm.mlir.global internal constant @".str85"("] : \00")
llvm.mlir.global internal constant @".str86"("llvm.extractvalue \00")
llvm.mlir.global internal constant @".str87"("] : \00")
llvm.mlir.global internal constant @".str88"("llvm.getelementptr \00")
llvm.mlir.global internal constant @".str89"("] : (!llvm.ptr, i64) -> !llvm.ptr, \00")
llvm.mlir.global internal constant @".str90"("  func.call @\22.drop\00")
llvm.mlir.global internal constant @".str91"("\22(\00")
llvm.mlir.global internal constant @".str92"(") : (!llvm.ptr) -> ()\0A\00")
llvm.mlir.global internal constant @".str93"("func.call @\22.copy\00")
llvm.mlir.global internal constant @".str94"("\22(\00")
llvm.mlir.global internal constant @".str95"(") : (!llvm.ptr) -> \00")
llvm.mlir.global internal constant @".str96"(", \00")
llvm.mlir.global internal constant @".str97"("expected a name\00")
llvm.mlir.global internal constant @".str98"("still borrowed\00")
llvm.mlir.global internal constant @".str99"("still borrowed\00")
llvm.mlir.global internal constant @".str100"("used after move\00")
llvm.mlir.global internal constant @".str101"("reference outlives the value it borrows\00")
llvm.mlir.global internal constant @".str102"("moved in a loop\00")
llvm.mlir.global internal constant @".str103"("llvm.mlir.addressof @\22.str\00")
llvm.mlir.global internal constant @".str104"("\22 : !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str105"("true\00")
llvm.mlir.global internal constant @".str106"("false\00")
llvm.mlir.global internal constant @".str107"("unbound symbol\00")
llvm.mlir.global internal constant @".str108"("cannot borrow Unit\00")
llvm.mlir.global internal constant @".str109"("cannot borrow a reference\00")
llvm.mlir.global internal constant @".str110"("expected a reference, got \00")
llvm.mlir.global internal constant @".str111"("bad let bindings\00")
llvm.mlir.global internal constant @".str112"("cannot bind Unit\00")
llvm.mlir.global internal constant @".str113"("  } else {\0A\00")
llvm.mlir.global internal constant @".str114"("  }\0A\00")
llvm.mlir.global internal constant @".str115"("cond needs a default\00")
llvm.mlir.global internal constant @".str116"("  }\0A\00")
llvm.mlir.global internal constant @".str117"("  scf.while : () -> () {\0A\00")
llvm.mlir.global internal constant @".str118"("  scf.condition(\00")
llvm.mlir.global internal constant @".str119"(")\0A  } do {\0A\00")
llvm.mlir.global internal constant @".str120"("  scf.yield\0A  }\0A\00")
llvm.mlir.global internal constant @".str121"("  }\0A\00")
llvm.mlir.global internal constant @".str122"("cannot set!\00")
llvm.mlir.global internal constant @".str123"("\00")
llvm.mlir.global internal constant @".str124"("cannot compare \00")
llvm.mlir.global internal constant @".str125"("arith.cmpi \00")
llvm.mlir.global internal constant @".str126"("arith.cmpi s\00")
llvm.mlir.global internal constant @".str127"("arith.cmpi u\00")
llvm.mlir.global internal constant @".str128"(" : \00")
llvm.mlir.global internal constant @".str129"(" to \00")
llvm.mlir.global internal constant @".str130"("expected a pointer, got \00")
llvm.mlir.global internal constant @".str131"("needs an owner, cannot be used here: \00")
llvm.mlir.global internal constant @".str132"("cannot store in an array: \00")
llvm.mlir.global internal constant @".str133"("arith.muli\00")
llvm.mlir.global internal constant @".str134"("\00")
llvm.mlir.global internal constant @".str135"("func.call @\22.alloc\22(\00")
llvm.mlir.global internal constant @".str136"(") : (i64) -> !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str137"("expected an array, got \00")
llvm.mlir.global internal constant @".str138"("expected a reference, got \00")
llvm.mlir.global internal constant @".str139"("func.call @\22.nth\22(\00")
llvm.mlir.global internal constant @".str140"(", \00")
llvm.mlir.global internal constant @".str141"(", \00")
llvm.mlir.global internal constant @".str142"(") : (!llvm.ptr, i64, i64) -> !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str143"("func.call @\22.grow\22(\00")
llvm.mlir.global internal constant @".str144"(", \00")
llvm.mlir.global internal constant @".str145"(") : (\00")
llvm.mlir.global internal constant @".str146"(", i64) -> \00")
llvm.mlir.global internal constant @".str147"("arith.addi\00")
llvm.mlir.global internal constant @".str148"("\00")
llvm.mlir.global internal constant @".str149"("cannot be replaced in place: \00")
llvm.mlir.global internal constant @".str150"("!llvm.array<\00")
llvm.mlir.global internal constant @".str151"(" x i\00")
llvm.mlir.global internal constant @".str152"(">\00")
llvm.mlir.global internal constant @".str153"("!llvm.struct<(\00")
llvm.mlir.global internal constant @".str154"(", \00")
llvm.mlir.global internal constant @".str155"(")>\00")
llvm.mlir.global internal constant @".str156"("llvm.getelementptr \00")
llvm.mlir.global internal constant @".str157"("[0, \00")
llvm.mlir.global internal constant @".str158"("] : (!llvm.ptr) -> !llvm.ptr, \00")
llvm.mlir.global internal constant @".str159"("arith.cmpi \00")
llvm.mlir.global internal constant @".str160"("eq,\00")
llvm.mlir.global internal constant @".str161"("  }\0A\00")
llvm.mlir.global internal constant @".str162"("llvm.alloca \00")
llvm.mlir.global internal constant @".str163"(" x \00")
llvm.mlir.global internal constant @".str164"(" : (i64) -> !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str165"("init\00")
llvm.mlir.global internal constant @".str166"("set-\00")
llvm.mlir.global internal constant @".str167"("unknown function\00")
llvm.mlir.global internal constant @".str168"("not a pattern for \00")
llvm.mlir.global internal constant @".str169"("bad match\00")
llvm.mlir.global internal constant @".str170"("_\00")
llvm.mlir.global internal constant @".str171"("_\00")
llvm.mlir.global internal constant @".str172"("match does not cover\00")
llvm.mlir.global internal constant @".str173"("_\00")
llvm.mlir.global internal constant @".str174"("_\00")
llvm.mlir.global internal constant @".str175"("_\00")
llvm.mlir.global internal constant @".str176"("arith.cmpi \00")
llvm.mlir.global internal constant @".str177"("eq,\00")
llvm.mlir.global internal constant @".str178"("match-ref needs a reference, got \00")
llvm.mlir.global internal constant @".str179"("match needs a value, use match-ref for \00")
llvm.mlir.global internal constant @".str180"("cannot match \00")
llvm.mlir.global internal constant @".str181"("unknown function\00")
llvm.mlir.global internal constant @".str182"("  \00")
llvm.mlir.global internal constant @".str183"("func.call \00")
llvm.mlir.global internal constant @".str184"(", \00")
llvm.mlir.global internal constant @".str185"(") : (\00")
llvm.mlir.global internal constant @".str186"(") -> \00")
llvm.mlir.global internal constant @".str187"("do\00")
llvm.mlir.global internal constant @".str188"("let\00")
llvm.mlir.global internal constant @".str189"("if\00")
llvm.mlir.global internal constant @".str190"("cond\00")
llvm.mlir.global internal constant @".str191"("when\00")
llvm.mlir.global internal constant @".str192"("while\00")
llvm.mlir.global internal constant @".str193"("set!\00")
llvm.mlir.global internal constant @".str194"("and\00")
llvm.mlir.global internal constant @".str195"("or\00")
llvm.mlir.global internal constant @".str196"("not\00")
llvm.mlir.global internal constant @".str197"("+\00")
llvm.mlir.global internal constant @".str198"("arith.addi\00")
llvm.mlir.global internal constant @".str199"("-\00")
llvm.mlir.global internal constant @".str200"("arith.subi\00")
llvm.mlir.global internal constant @".str201"("*\00")
llvm.mlir.global internal constant @".str202"("arith.muli\00")
llvm.mlir.global internal constant @".str203"("/\00")
llvm.mlir.global internal constant @".str204"("arith.divsi\00")
llvm.mlir.global internal constant @".str205"("mod\00")
llvm.mlir.global internal constant @".str206"("arith.remsi\00")
llvm.mlir.global internal constant @".str207"("=\00")
llvm.mlir.global internal constant @".str208"("eq,\00")
llvm.mlir.global internal constant @".str209"("/=\00")
llvm.mlir.global internal constant @".str210"("ne,\00")
llvm.mlir.global internal constant @".str211"("<\00")
llvm.mlir.global internal constant @".str212"("lt,\00")
llvm.mlir.global internal constant @".str213"("<=\00")
llvm.mlir.global internal constant @".str214"("le,\00")
llvm.mlir.global internal constant @".str215"(">\00")
llvm.mlir.global internal constant @".str216"("gt,\00")
llvm.mlir.global internal constant @".str217"(">=\00")
llvm.mlir.global internal constant @".str218"("ge,\00")
llvm.mlir.global internal constant @".str219"("Byte.to-int\00")
llvm.mlir.global internal constant @".str220"("arith.extui \00")
llvm.mlir.global internal constant @".str221"("Int.to-byte\00")
llvm.mlir.global internal constant @".str222"("arith.trunci \00")
llvm.mlir.global internal constant @".str223"("Pointer.add\00")
llvm.mlir.global internal constant @".str224"("Pointer.get\00")
llvm.mlir.global internal constant @".str225"("Pointer.set!\00")
llvm.mlir.global internal constant @".str226"("the\00")
llvm.mlir.global internal constant @".str227"("fn\00")
llvm.mlir.global internal constant @".str228"("match\00")
llvm.mlir.global internal constant @".str229"("bad match\00")
llvm.mlir.global internal constant @".str230"("match-ref\00")
llvm.mlir.global internal constant @".str231"("bad match\00")
llvm.mlir.global internal constant @".str232"("Array.length\00")
llvm.mlir.global internal constant @".str233"("Array.nth\00")
llvm.mlir.global internal constant @".str234"("Array.push-back\00")
llvm.mlir.global internal constant @".str235"("Array.aset\00")
llvm.mlir.global internal constant @".str236"("Array.aset!\00")
llvm.mlir.global internal constant @".str237"("Array.unsafe-raw\00")
llvm.mlir.global internal constant @".str238"("fn\00")
llvm.mlir.global internal constant @".str239"("cannot move out of a closure\00")
llvm.mlir.global internal constant @".str240"("true\00")
llvm.mlir.global internal constant @".str241"("false\00")
llvm.mlir.global internal constant @".str242"("_\00")
llvm.mlir.global internal constant @".str243"("let\00")
llvm.mlir.global internal constant @".str244"("fn\00")
llvm.mlir.global internal constant @".str245"("match\00")
llvm.mlir.global internal constant @".str246"("match-ref\00")
llvm.mlir.global internal constant @".str247"("the\00")
llvm.mlir.global internal constant @".str248"("(!llvm.ptr\00")
llvm.mlir.global internal constant @".str249"(", \00")
llvm.mlir.global internal constant @".str250"(") -> \00")
llvm.mlir.global internal constant @".str251"("func.constant @\22\00")
llvm.mlir.global internal constant @".str252"("\22 : \00")
llvm.mlir.global internal constant @".str253"("builtin.unrealized_conversion_cast \00")
llvm.mlir.global internal constant @".str254"(" : \00")
llvm.mlir.global internal constant @".str255"(" to !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str256"(".thunk\00")
llvm.mlir.global internal constant @".str257"(".thunk-of\00")
llvm.mlir.global internal constant @".str258"("\00")
llvm.mlir.global internal constant @".str259"("\00")
llvm.mlir.global internal constant @".str260"("!llvm.struct<(ptr, ptr\00")
llvm.mlir.global internal constant @".str261"(", \00")
llvm.mlir.global internal constant @".str262"(")>\00")
llvm.mlir.global internal constant @".str263"("llvm.getelementptr \00")
llvm.mlir.global internal constant @".str264"("[0, \00")
llvm.mlir.global internal constant @".str265"("] : (!llvm.ptr) -> !llvm.ptr, \00")
llvm.mlir.global internal constant @".str266"("func.call @\22.alloc\22(\00")
llvm.mlir.global internal constant @".str267"(") : (i64) -> !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str268"(".fn\00")
llvm.mlir.global internal constant @".str269"(".drop\00")
llvm.mlir.global internal constant @".str270"("(!llvm.ptr) -> ()\00")
llvm.mlir.global internal constant @".str271"(".fn\00")
llvm.mlir.global internal constant @".str272"(".copy\00")
llvm.mlir.global internal constant @".str273"("(!llvm.ptr) -> !llvm.ptr\00")
llvm.mlir.global internal constant @".str274"("cannot capture a reference\00")
llvm.mlir.global internal constant @".str275"("expected (fn [parameters] body)\00")
llvm.mlir.global internal constant @".str276"("cannot infer type, use the\00")
llvm.mlir.global internal constant @".str277"("parameters do not match \00")
llvm.mlir.global internal constant @".str278"(".fn\00")
llvm.mlir.global internal constant @".str279"("\00")
llvm.mlir.global internal constant @".str280"("\00")
llvm.mlir.global internal constant @".str281"("expected a function, got \00")
llvm.mlir.global internal constant @".str282"("wrong number of arguments\00")
llvm.mlir.global internal constant @".str283"("wrong number of arguments\00")
llvm.mlir.global internal constant @".str284"("  \00")
llvm.mlir.global internal constant @".str285"("llvm.call \00")
llvm.mlir.global internal constant @".str286"(", \00")
llvm.mlir.global internal constant @".str287"(") : !llvm.ptr, \00")
llvm.mlir.global internal constant @".str288"("func.func private @\22.fn\00")
llvm.mlir.global internal constant @".str289"(".drop\22(%v1: !llvm.ptr)\00")
llvm.mlir.global internal constant @".str290"("  func.call @\22.free\22(%v1) : (!llvm.ptr) -> ()\0A  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str291"("func.func private @\22.fn\00")
llvm.mlir.global internal constant @".str292"(".copy\22(%v1: !llvm.ptr) -> !llvm.ptr\00")
llvm.mlir.global internal constant @".str293"("  func.return \00")
llvm.mlir.global internal constant @".str294"(" : !llvm.ptr\0A}\0A\00")
llvm.mlir.global internal constant @".str295"("func.func private @\22.fn\00")
llvm.mlir.global internal constant @".str296"("\22(\00")
llvm.mlir.global internal constant @".str297"(": !llvm.ptr\00")
llvm.mlir.global internal constant @".str298"(", \00")
llvm.mlir.global internal constant @".str299"(": \00")
llvm.mlir.global internal constant @".str300"(") -> \00")
llvm.mlir.global internal constant @".str301"("  %one = arith.constant 1 : i64\0A\00")
llvm.mlir.global internal constant @".str302"("  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str303"("  func.return \00")
llvm.mlir.global internal constant @".str304"(" : \00")
llvm.mlir.global internal constant @".str305"("\0A}\0A\00")
llvm.mlir.global internal constant @".str306"("func.func private @\22\00")
llvm.mlir.global internal constant @".str307"(".thunk\00")
llvm.mlir.global internal constant @".str308"(".thunk-of\00")
llvm.mlir.global internal constant @".str309"("\22(%e: !llvm.ptr\00")
llvm.mlir.global internal constant @".str310"(", %a\00")
llvm.mlir.global internal constant @".str311"(": \00")
llvm.mlir.global internal constant @".str312"(") -> \00")
llvm.mlir.global internal constant @".str313"("  \00")
llvm.mlir.global internal constant @".str314"("  %r = \00")
llvm.mlir.global internal constant @".str315"("func.call \00")
llvm.mlir.global internal constant @".str316"(", \00")
llvm.mlir.global internal constant @".str317"("%a\00")
llvm.mlir.global internal constant @".str318"(") : (\00")
llvm.mlir.global internal constant @".str319"(") -> \00")
llvm.mlir.global internal constant @".str320"("\0A  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str321"("\0A  func.return %r : \00")
llvm.mlir.global internal constant @".str322"("\0A}\0A\00")
llvm.mlir.global internal constant @".str323"("alloc\00")
llvm.mlir.global internal constant @".str324"("dealloc\00")
llvm.mlir.global internal constant @".str325"("capturing needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)\00")
llvm.mlir.global internal constant @".str326"("func.func private @\22.dropfn\22(%p: !llvm.ptr)\00")
llvm.mlir.global internal constant @".str327"("  %f = llvm.load %p : !llvm.ptr -> !llvm.struct<(ptr, ptr)>\0A  %env = llvm.extractvalue %f[1] : !llvm.struct<(ptr, ptr)>\0A  %null = llvm.mlir.zero : !llvm.ptr\0A  %some = llvm.icmp \22ne\22 %env, %null : !llvm.ptr\0A  scf.if %some {\0A    %drop = llvm.load %env : !llvm.ptr -> !llvm.ptr\0A    llvm.call %drop(%env) : !llvm.ptr, (!llvm.ptr) -> ()\0A  }\0A  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str328"("func.func private @\22.copyfn\22(%p: !llvm.ptr) -> !llvm.struct<(ptr, ptr)>\00")
llvm.mlir.global internal constant @".str329"("  %f = llvm.load %p : !llvm.ptr -> !llvm.struct<(ptr, ptr)>\0A  %env = llvm.extractvalue %f[1] : !llvm.struct<(ptr, ptr)>\0A  %null = llvm.mlir.zero : !llvm.ptr\0A  %some = llvm.icmp \22ne\22 %env, %null : !llvm.ptr\0A  %r = scf.if %some -> (!llvm.struct<(ptr, ptr)>) {\0A    %slot = llvm.getelementptr %env[1] : (!llvm.ptr) -> !llvm.ptr, !llvm.ptr\0A    %copy = llvm.load %slot : !llvm.ptr -> !llvm.ptr\0A    %new = llvm.call %copy(%env) : !llvm.ptr, (!llvm.ptr) -> !llvm.ptr\0A    %g = llvm.insertvalue %new, %f[1] : !llvm.struct<(ptr, ptr)>\0A    scf.yield %g : !llvm.struct<(ptr, ptr)>\0A  } else {\0A    scf.yield %f : !llvm.struct<(ptr, ptr)>\0A  }\0A  func.return %r : !llvm.struct<(ptr, ptr)>\0A}\0A\00")
llvm.mlir.global internal constant @".str330"("type too large\00")
llvm.mlir.global internal constant @".str331"("(Fn [\00")
llvm.mlir.global internal constant @".str332"("] \00")
llvm.mlir.global internal constant @".str333"(")\00")
llvm.mlir.global internal constant @".str334"("(Ptr \00")
llvm.mlir.global internal constant @".str335"("(Ref \00")
llvm.mlir.global internal constant @".str336"("(Array \00")
llvm.mlir.global internal constant @".str337"(")\00")
llvm.mlir.global internal constant @".str338"(": \00")
llvm.mlir.global internal constant @".str339"("expected \00")
llvm.mlir.global internal constant @".str340"(", got \00")
llvm.mlir.global internal constant @".str341"("wrong number of arguments\00")
llvm.mlir.global internal constant @".str342"(": \00")
llvm.mlir.global internal constant @".str343"("cannot infer type, use the\00")
llvm.mlir.global internal constant @".str344"("cannot infer type, use the\00")
llvm.mlir.global internal constant @".str345"("bad type\00")
llvm.mlir.global internal constant @".str346"("Unit\00")
llvm.mlir.global internal constant @".str347"("Bool\00")
llvm.mlir.global internal constant @".str348"("Byte\00")
llvm.mlir.global internal constant @".str349"("Int\00")
llvm.mlir.global internal constant @".str350"("Ptr\00")
llvm.mlir.global internal constant @".str351"("Ref\00")
llvm.mlir.global internal constant @".str352"("Array\00")
llvm.mlir.global internal constant @".str353"("Fn\00")
llvm.mlir.global internal constant @".str354"("bad type\00")
llvm.mlir.global internal constant @".str355"("bad type\00")
llvm.mlir.global internal constant @".str356"("expected (Fn [args] ret)\00")
llvm.mlir.global internal constant @".str357"("bad type\00")
llvm.mlir.global internal constant @".str358"("sig\00")
llvm.mlir.global internal constant @".str359"("parameters do not match sig\00")
llvm.mlir.global internal constant @".str360"("bad parameters\00")
llvm.mlir.global internal constant @".str361"("bad type: \00")
llvm.mlir.global internal constant @".str362"("bad type: \00")
llvm.mlir.global internal constant @".str363"("do\00")
llvm.mlir.global internal constant @".str364"("let\00")
llvm.mlir.global internal constant @".str365"("if\00")
llvm.mlir.global internal constant @".str366"("cond\00")
llvm.mlir.global internal constant @".str367"("when\00")
llvm.mlir.global internal constant @".str368"("while\00")
llvm.mlir.global internal constant @".str369"("set!\00")
llvm.mlir.global internal constant @".str370"("and\00")
llvm.mlir.global internal constant @".str371"("or\00")
llvm.mlir.global internal constant @".str372"("not\00")
llvm.mlir.global internal constant @".str373"("+\00")
llvm.mlir.global internal constant @".str374"("-\00")
llvm.mlir.global internal constant @".str375"("*\00")
llvm.mlir.global internal constant @".str376"("/\00")
llvm.mlir.global internal constant @".str377"("mod\00")
llvm.mlir.global internal constant @".str378"("=\00")
llvm.mlir.global internal constant @".str379"("/=\00")
llvm.mlir.global internal constant @".str380"("<\00")
llvm.mlir.global internal constant @".str381"("<=\00")
llvm.mlir.global internal constant @".str382"(">\00")
llvm.mlir.global internal constant @".str383"(">=\00")
llvm.mlir.global internal constant @".str384"("Byte.to-int\00")
llvm.mlir.global internal constant @".str385"("Int.to-byte\00")
llvm.mlir.global internal constant @".str386"("Pointer.add\00")
llvm.mlir.global internal constant @".str387"("Pointer.get\00")
llvm.mlir.global internal constant @".str388"("Pointer.set!\00")
llvm.mlir.global internal constant @".str389"("the\00")
llvm.mlir.global internal constant @".str390"("match\00")
llvm.mlir.global internal constant @".str391"("match-ref\00")
llvm.mlir.global internal constant @".str392"("Array.length\00")
llvm.mlir.global internal constant @".str393"("Array.nth\00")
llvm.mlir.global internal constant @".str394"("Array.push-back\00")
llvm.mlir.global internal constant @".str395"("Array.aset\00")
llvm.mlir.global internal constant @".str396"("Array.aset!\00")
llvm.mlir.global internal constant @".str397"("Array.unsafe-raw\00")
llvm.mlir.global internal constant @".str398"("fn\00")
llvm.mlir.global internal constant @".str399"("true\00")
llvm.mlir.global internal constant @".str400"("false\00")
llvm.mlir.global internal constant @".str401"("calls nest too deeply to infer, add a sig\00")
llvm.mlir.global internal constant @".str402"("unbound symbol\00")
llvm.mlir.global internal constant @".str403"("cannot borrow Unit\00")
llvm.mlir.global internal constant @".str404"("cannot borrow a reference\00")
llvm.mlir.global internal constant @".str405"("expected a reference, got \00")
llvm.mlir.global internal constant @".str406"("cannot store in an array: \00")
llvm.mlir.global internal constant @".str407"("bad let bindings\00")
llvm.mlir.global internal constant @".str408"("expected a name\00")
llvm.mlir.global internal constant @".str409"("cannot bind Unit\00")
llvm.mlir.global internal constant @".str410"("cond needs a default\00")
llvm.mlir.global internal constant @".str411"("expected a name\00")
llvm.mlir.global internal constant @".str412"("cannot set!\00")
llvm.mlir.global internal constant @".str413"("cannot compare \00")
llvm.mlir.global internal constant @".str414"("expected a pointer, got \00")
llvm.mlir.global internal constant @".str415"("expected an array, got \00")
llvm.mlir.global internal constant @".str416"("expected a reference, got \00")
llvm.mlir.global internal constant @".str417"("set-\00")
llvm.mlir.global internal constant @".str418"("unknown function\00")
llvm.mlir.global internal constant @".str419"("_\00")
llvm.mlir.global internal constant @".str420"("not a pattern for \00")
llvm.mlir.global internal constant @".str421"("_\00")
llvm.mlir.global internal constant @".str422"("bad match\00")
llvm.mlir.global internal constant @".str423"("_\00")
llvm.mlir.global internal constant @".str424"("cannot match \00")
llvm.mlir.global internal constant @".str425"("bad match\00")
llvm.mlir.global internal constant @".str426"("match-ref needs a reference, got \00")
llvm.mlir.global internal constant @".str427"("match needs a value, use match-ref for \00")
llvm.mlir.global internal constant @".str428"("bad parameters\00")
llvm.mlir.global internal constant @".str429"("expected a name\00")
llvm.mlir.global internal constant @".str430"("cannot call this\00")
llvm.mlir.global internal constant @".str431"("unknown function\00")
llvm.mlir.global internal constant @".str432"("wrong number of arguments\00")
llvm.mlir.global internal constant @".str433"("cannot call this\00")
llvm.mlir.global internal constant @".str434"("endless instances, polymorphic recursion\00")
llvm.mlir.global internal constant @".str435"("@\22.\00")
llvm.mlir.global internal constant @".str436"(", in \00")
llvm.mlir.global internal constant @".str437"(" from \00")
llvm.mlir.global internal constant @".str438"("llvm.mlir.global internal \00")
llvm.mlir.global internal constant @".str439"(" : \00")
llvm.mlir.global internal constant @".str440"(") : \00")
llvm.mlir.global internal constant @".str441"("!llvm.array<\00")
llvm.mlir.global internal constant @".str442"(" x \00")
llvm.mlir.global internal constant @".str443"(">\00")
llvm.mlir.global internal constant @".str444"("bad static\00")
llvm.mlir.global internal constant @".str445"("needs an owner, cannot be used here: \00")
llvm.mlir.global internal constant @".str446"("llvm.mlir.global internal \00")
llvm.mlir.global internal constant @".str447"("() : \00")
llvm.mlir.global internal constant @".str448"(" {\0A  %z = llvm.mlir.zero : \00")
llvm.mlir.global internal constant @".str449"("\0A  llvm.return %z : \00")
llvm.mlir.global internal constant @".str450"("\0A}\0A\00")
llvm.mlir.global internal constant @".str451"("true\00")
llvm.mlir.global internal constant @".str452"("false\00")
llvm.mlir.global internal constant @".str453"("static\00")
llvm.mlir.global internal constant @".str454"("def needs a literal or (static T n)\00")
llvm.mlir.global internal constant @".str455"("Fn\00")
llvm.mlir.global internal constant @".str456"("expected (Fn [args] ret)\00")
llvm.mlir.global internal constant @".str457"("sig\00")
llvm.mlir.global internal constant @".str458"("func.func private \00")
llvm.mlir.global internal constant @".str459"(") -> \00")
llvm.mlir.global internal constant @".str460"("bad top-level form\00")
llvm.mlir.global internal constant @".str461"("deftype\00")
llvm.mlir.global internal constant @".str462"("register\00")
llvm.mlir.global internal constant @".str463"("bad register\00")
llvm.mlir.global internal constant @".str464"("sig\00")
llvm.mlir.global internal constant @".str465"("register\00")
llvm.mlir.global internal constant @".str466"("def\00")
llvm.mlir.global internal constant @".str467"("defn\00")
llvm.mlir.global internal constant @".str468"("unknown top-level form\00")
llvm.mlir.global internal constant @".str469"("defn\00")
llvm.mlir.global internal constant @".str470"("deftype\00")
llvm.mlir.global internal constant @".str471"("already defined\00")
llvm.mlir.global internal constant @".str472"("def\00")
llvm.mlir.global internal constant @".str473"("Unit\00")
llvm.mlir.global internal constant @".str474"("Bool\00")
llvm.mlir.global internal constant @".str475"("Byte\00")
llvm.mlir.global internal constant @".str476"("Int\00")
llvm.mlir.global internal constant @".str477"("Array\00")
llvm.mlir.global internal constant @".str478"("Pointer\00")
llvm.mlir.global internal constant @".str479"("already defined\00")
llvm.mlir.global internal constant @".str480"("type must be defined earlier, or used through Array\00")
llvm.mlir.global internal constant @".str481"("bad deftype\00")
llvm.mlir.global internal constant @".str482"("already defined\00")
llvm.mlir.global internal constant @".str483"("bad deftype\00")
llvm.mlir.global internal constant @".str484"("already defined\00")
llvm.mlir.global internal constant @".str485"("main\00")
llvm.mlir.global internal constant @".str486"("func.func \00")
llvm.mlir.global internal constant @".str487"("func.func private \00")
llvm.mlir.global internal constant @".str488"(": \00")
llvm.mlir.global internal constant @".str489"(", \00")
llvm.mlir.global internal constant @".str490"(") -> \00")
llvm.mlir.global internal constant @".str491"("main\00")
llvm.mlir.global internal constant @".str492"(" {\0A\00")
llvm.mlir.global internal constant @".str493"("  %one = arith.constant 1 : i64\0A\00")
llvm.mlir.global internal constant @".str494"("  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str495"("  func.return \00")
llvm.mlir.global internal constant @".str496"(" : \00")
llvm.mlir.global internal constant @".str497"("\0A}\0A\00")
llvm.mlir.global internal constant @".str498"("already defined\00")
llvm.mlir.global internal constant @".str499"("main\00")
llvm.mlir.global internal constant @".str500"("cannot infer type, use the\00")
llvm.mlir.global internal constant @".str501"("sig without defn\00")
llvm.mlir.global internal constant @".str502"("main\00")
llvm.mlir.global internal constant @".str503"("main must be (Fn [] Int) or (Fn [Int (Ptr (Ptr Byte))] Int), got \00")
llvm.mlir.global internal constant @".str504"(" attributes {llvm.linkage = #llvm.linkage<internal>} {\0A\00")
llvm.mlir.global internal constant @".str505"("  scf.for \00")
llvm.mlir.global internal constant @".str506"(" = \00")
llvm.mlir.global internal constant @".str507"(" to \00")
llvm.mlir.global internal constant @".str508"(" step \00")
llvm.mlir.global internal constant @".str509"(" : i64 {\0A\00")
llvm.mlir.global internal constant @".str510"("func.func private @\22.drop\00")
llvm.mlir.global internal constant @".str511"("\22(%v1: !llvm.ptr)\00")
llvm.mlir.global internal constant @".str512"("  }\0A\00")
llvm.mlir.global internal constant @".str513"("  func.call @\22.free\22(\00")
llvm.mlir.global internal constant @".str514"(") : (!llvm.ptr) -> ()\0A\00")
llvm.mlir.global internal constant @".str515"("  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str516"("arith.muli\00")
llvm.mlir.global internal constant @".str517"("\00")
llvm.mlir.global internal constant @".str518"("func.call @\22.alloc\22(\00")
llvm.mlir.global internal constant @".str519"(") : (i64) -> !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str520"("  }\0A\00")
llvm.mlir.global internal constant @".str521"("func.func private @\22.copy\00")
llvm.mlir.global internal constant @".str522"("\22(%v1: !llvm.ptr) -> \00")
llvm.mlir.global internal constant @".str523"("  func.return \00")
llvm.mlir.global internal constant @".str524"(" : \00")
llvm.mlir.global internal constant @".str525"("\0A}\0A\00")
llvm.mlir.global internal constant @".str526"("alloc\00")
llvm.mlir.global internal constant @".str527"("dealloc\00")
llvm.mlir.global internal constant @".str528"("Array needs alloc (Fn [Int] (Ptr Byte)) and dealloc (Fn [(Ptr Byte)] Unit)\00")
llvm.mlir.global internal constant @".str529"("func.func private @\22.alloc\22(%n: i64) -> !llvm.ptr\00")
llvm.mlir.global internal constant @".str530"("  %zero = arith.constant 0 : i64\0A  %null = llvm.mlir.zero : !llvm.ptr\0A  %empty = arith.cmpi eq, %n, %zero : i64\0A  %r = scf.if %empty -> (!llvm.ptr) {\0A    scf.yield %null : !llvm.ptr\0A  } else {\0A    %p = func.call \00")
llvm.mlir.global internal constant @".str531"("(%n) : (i64) -> !llvm.ptr\0A    %failed = llvm.icmp \22eq\22 %p, %null : !llvm.ptr\0A    scf.if %failed {\0A      \22llvm.intr.trap\22() : () -> ()\0A    }\0A    scf.yield %p : !llvm.ptr\0A  }\0A  func.return %r : !llvm.ptr\0A}\0A\00")
llvm.mlir.global internal constant @".str532"("func.func private @\22.free\22(%p: !llvm.ptr)\00")
llvm.mlir.global internal constant @".str533"("  %null = llvm.mlir.zero : !llvm.ptr\0A  %some = llvm.icmp \22ne\22 %p, %null : !llvm.ptr\0A  scf.if %some {\0A    func.call \00")
llvm.mlir.global internal constant @".str534"("(%p) : (!llvm.ptr) -> ()\0A  }\0A  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str535"("func.func private @\22.nth\22(%a: !llvm.ptr, %i: i64, %size: i64) -> !llvm.ptr\00")
llvm.mlir.global internal constant @".str536"("  %array = llvm.load %a : !llvm.ptr -> !llvm.struct<(ptr, i64, i64)>\0A  %data = llvm.extractvalue %array[0] : !llvm.struct<(ptr, i64, i64)>\0A  %len = llvm.extractvalue %array[1] : !llvm.struct<(ptr, i64, i64)>\0A  %bad = arith.cmpi uge, %i, %len : i64\0A  scf.if %bad {\0A    \22llvm.intr.trap\22() : () -> ()\0A  }\0A  %offset = arith.muli %i, %size : i64\0A  %p = llvm.getelementptr %data[%offset] : (!llvm.ptr, i64) -> !llvm.ptr, i8\0A  func.return %p : !llvm.ptr\0A}\0A\00")
llvm.mlir.global internal constant @".str537"("func.func private @\22.grow\22(%a: !llvm.struct<(ptr, i64, i64)>, %size: i64) -> !llvm.struct<(ptr, i64, i64)>\00")
llvm.mlir.global internal constant @".str538"("  %data = llvm.extractvalue %a[0] : !llvm.struct<(ptr, i64, i64)>\0A  %len = llvm.extractvalue %a[1] : !llvm.struct<(ptr, i64, i64)>\0A  %cap = llvm.extractvalue %a[2] : !llvm.struct<(ptr, i64, i64)>\0A  %full = arith.cmpi eq, %len, %cap : i64\0A  %r = scf.if %full -> (!llvm.struct<(ptr, i64, i64)>) {\0A    %min = arith.constant 4 : i64\0A    %double = arith.addi %cap, %cap : i64\0A    %new_cap = arith.maxsi %double, %min : i64\0A    %bytes = arith.muli %new_cap, %size : i64\0A    %new = func.call @\22.alloc\22(%bytes) : (i64) -> !llvm.ptr\0A    %used = arith.muli %len, %size : i64\0A    \22llvm.intr.memcpy\22(%new, %data, %used) <{isVolatile = false}> : (!llvm.ptr, !llvm.ptr, i64) -> ()\0A    func.call @\22.free\22(%data) : (!llvm.ptr) -> ()\0A    %a1 = llvm.insertvalue %new, %a[0] : !llvm.struct<(ptr, i64, i64)>\0A    %a2 = llvm.insertvalue %new_cap, %a1[2] : !llvm.struct<(ptr, i64, i64)>\0A    scf.yield %a2 : !llvm.struct<(ptr, i64, i64)>\0A  } else {\0A    scf.yield %a : !llvm.struct<(ptr, i64, i64)>\0A  }\0A  func.return %r : !llvm.struct<(ptr, i64, i64)>\0A}\0A\00")
llvm.mlir.global internal constant @".str539"("unknown string escape\00")
llvm.mlir.global internal constant @".str540"("llvm.mlir.global internal constant @\22.str\00")
llvm.mlir.global internal constant @".str541"("\22(\22\00")
llvm.mlir.global internal constant @".str542"("\5C00\22)\0A\00")
llvm.mlir.global internal constant @".str543"("slarp: cannot read input\0A\00")
llvm.mlir.global internal constant @".str544"("main\00")
llvm.mlir.global internal constant @".str545"(".\00")
llvm.mlir.global internal constant @".str546"("slarp.\00")
llvm.mlir.global internal constant @".str547"("linker name is reserved\00")
llvm.mlir.global internal constant @".str548"("registered with another type than\00")
llvm.mlir.global internal constant @".str549"(": \00")
llvm.mlir.global internal constant @".str550"("/\00")
llvm.mlir.global internal constant @".str551"("./\00")
llvm.mlir.global internal constant @".str552"("../\00")
llvm.mlir.global internal constant @".str553"("./\00")
llvm.mlir.global internal constant @".str554"("../\00")
llvm.mlir.global internal constant @".str555"("SLARP_STD\00")
llvm.mlir.global internal constant @".str556"("cannot read\00")
llvm.mlir.global internal constant @".str557"("bad include\00")
llvm.mlir.global internal constant @".str558"("include not found\00")
llvm.mlir.global internal constant @".str559"("#!\00")
llvm.mlir.global internal constant @".str560"("include\00")
llvm.mlir.global internal constant @".str561"("SLARP_FILE\00")
llvm.mlir.global internal constant @".str562"("\00")
llvm.mlir.global internal constant @".str563"("SLARP_STD\00")
llvm.mlir.global internal constant @".str564"(".\00")
llvm.mlir.global internal constant @".str565"("SLARP_FILE\00")
llvm.mlir.global internal constant @".str566"("deftype\00")
llvm.mlir.global internal constant @".str567"("deftype\00")
llvm.mlir.global internal constant @".str568"("defn\00")
llvm.mlir.global internal constant @".str569"("defn\00")
llvm.mlir.global internal constant @".str570"("\00")
llvm.mlir.global internal constant @".str571"("\00")
llvm.mlir.global internal constant @".str572"("cmd: command too long\0A\00")
llvm.mlir.global internal constant @".str573"("cmd: too many arguments\0A\00")
llvm.mlir.global internal constant @".str574"("\00")
llvm.mlir.global internal constant @".str575"("\00")
llvm.mlir.global internal constant @".str576"("[INFO] CMD: \00")
llvm.mlir.global internal constant @".str577"("cmd: cannot run \00")
llvm.mlir.global internal constant @".str578"("\0A\00")
llvm.mlir.global internal constant @".str579"("cmd: cannot fork\0A\00")
llvm.mlir.global internal constant @".str580"("cmd: cannot make a pipe\0A\00")
llvm.mlir.global internal constant @".str581"("usage: slarp FILE [ARGUMENT ...]    run a program\0A       slarp com FILE [-o OUT]     compile it to an executable\0A       slarp mlir [FILE]           print the MLIR it compiles to, FILE or stdin\0AFILE is Slarp, or MLIR if it ends in .mlir.\0ALLVM=/prefix picks an LLVM, SLARP_STD=/directory a standard library.\0A\00")
llvm.mlir.global internal constant @".str582"("\0A\00")
llvm.mlir.global internal constant @".str583"("PATH\00")
llvm.mlir.global internal constant @".str584"("/\00")
llvm.mlir.global internal constant @".str585"("SLARP_STD\00")
llvm.mlir.global internal constant @".str586"("std\00")
llvm.mlir.global internal constant @".str587"("SLARP_STD\00")
llvm.mlir.global internal constant @".str588"("/bin/mlir-opt\00")
llvm.mlir.global internal constant @".str589"("LLVM\00")
llvm.mlir.global internal constant @".str590"("/opt/homebrew/opt/llvm\00")
llvm.mlir.global internal constant @".str591"("/opt/homebrew/opt/llvm\00")
llvm.mlir.global internal constant @".str592"("/usr/local/opt/llvm\00")
llvm.mlir.global internal constant @".str593"("/usr/local/opt/llvm\00")
llvm.mlir.global internal constant @".str594"("/usr/lib/llvm-23\00")
llvm.mlir.global internal constant @".str595"("/usr/lib/llvm-23\00")
llvm.mlir.global internal constant @".str596"("/usr\00")
llvm.mlir.global internal constant @".str597"("/usr\00")
llvm.mlir.global internal constant @".str598"("slarp: no LLVM with MLIR found. Install one, or set LLVM=/prefix\0A\00")
llvm.mlir.global internal constant @".str599"("\00")
llvm.mlir.global internal constant @".str600"("/bin/\00")
llvm.mlir.global internal constant @".str601"("slarp: cannot fork\0A\00")
llvm.mlir.global internal constant @".str602"("SLARP_FILE\00")
llvm.mlir.global internal constant @".str603"("slarp: cannot read \00")
llvm.mlir.global internal constant @".str604"("TMPDIR\00")
llvm.mlir.global internal constant @".str605"("/tmp\00")
llvm.mlir.global internal constant @".str606"("/slarp-XXXXXX\00")
llvm.mlir.global internal constant @".str607"("slarp: cannot write to \00")
llvm.mlir.global internal constant @".str608"("slarp: this crashed: \00")
llvm.mlir.global internal constant @".str609"(".mlir\00")
llvm.mlir.global internal constant @".str610"("mlir-opt\00")
llvm.mlir.global internal constant @".str611"("--convert-scf-to-cf --convert-cf-to-llvm --convert-arith-to-llvm\00")
llvm.mlir.global internal constant @".str612"("--convert-func-to-llvm --reconcile-unrealized-casts\00")
llvm.mlir.global internal constant @".str613"("mlir-translate\00")
llvm.mlir.global internal constant @".str614"("--mlir-to-llvmir\00")
llvm.mlir.global internal constant @".str615"("the compiler\00")
llvm.mlir.global internal constant @".str616"("mlir-opt\00")
llvm.mlir.global internal constant @".str617"("mlir-translate\00")
llvm.mlir.global internal constant @".str618"("lli\00")
llvm.mlir.global internal constant @".str619"("/dev/fd/\00")
llvm.mlir.global internal constant @".str620"("clang\00")
llvm.mlir.global internal constant @".str621"("-O2 -Wno-override-module -x ir - -o\00")
llvm.mlir.global internal constant @".str622"("clang\00")
llvm.mlir.global internal constant @".str623"(".slarp\00")
llvm.mlir.global internal constant @".str624"(".mlir\00")
llvm.mlir.global internal constant @".str625"("slarp: use -o, this is not a .slarp or .mlir file: \00")
llvm.mlir.global internal constant @".str626"("--help\00")
llvm.mlir.global internal constant @".str627"("--help\00")
llvm.mlir.global internal constant @".str628"("-h\00")
llvm.mlir.global internal constant @".str629"("com\00")
llvm.mlir.global internal constant @".str630"("-o\00")
llvm.mlir.global internal constant @".str631"("mlir\00")
llvm.mlir.global internal constant @".str632"("SLARP_FILE\00")
