func.func private @"read"(i64, !llvm.ptr, i64) -> i64
func.func private @"write"(i64, !llvm.ptr, i64) -> i64
func.func private @"exit"(i64) -> ()
llvm.mlir.global internal @"max-src"(4000000 : i64) : i64
llvm.mlir.global internal @"src"() : !llvm.array<4000001 x i8> {
  %z = llvm.mlir.zero : !llvm.array<4000001 x i8>
  llvm.return %z : !llvm.array<4000001 x i8>
}
llvm.mlir.global internal @"src-len"(0 : i64) : i64
llvm.mlir.global internal @"max-out"(16000000 : i64) : i64
llvm.mlir.global internal @"out"() : !llvm.array<16000000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<16000000 x i8>
  llvm.return %z : !llvm.array<16000000 x i8>
}
llvm.mlir.global internal @"out-len"(0 : i64) : i64
llvm.mlir.global internal @"body"() : !llvm.array<16000000 x i8> {
  %z = llvm.mlir.zero : !llvm.array<16000000 x i8>
  llvm.return %z : !llvm.array<16000000 x i8>
}
llvm.mlir.global internal @"body-len"(0 : i64) : i64
llvm.mlir.global internal @"to-body"(0 : i1) : i1
llvm.mlir.global internal @"k-int"(1 : i64) : i64
llvm.mlir.global internal @"k-byte"(2 : i64) : i64
llvm.mlir.global internal @"k-str"(3 : i64) : i64
llvm.mlir.global internal @"k-sym"(4 : i64) : i64
llvm.mlir.global internal @"k-list"(5 : i64) : i64
llvm.mlir.global internal @"k-arr"(6 : i64) : i64
llvm.mlir.global internal @"max-nodes"(500000 : i64) : i64
llvm.mlir.global internal @"node-count"(1 : i64) : i64
llvm.mlir.global internal @"node-kind"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"node-val"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"node-len"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"node-next"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"node-line"() : !llvm.array<500000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<500000 x i64>
  llvm.return %z : !llvm.array<500000 x i64>
}
llvm.mlir.global internal @"g-none"(0 : i64) : i64
llvm.mlir.global internal @"g-fn"(1 : i64) : i64
llvm.mlir.global internal @"g-var"(2 : i64) : i64
llvm.mlir.global internal @"g-static"(3 : i64) : i64
llvm.mlir.global internal @"max-syms"(20000 : i64) : i64
llvm.mlir.global internal @"sym-count"(0 : i64) : i64
llvm.mlir.global internal @"sym-off"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"sym-len"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"sym-kind"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"sym-type"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"sym-params"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"sym-link"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"sym-defined"() : !llvm.array<20000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i1>
  llvm.return %z : !llvm.array<20000 x i1>
}
llvm.mlir.global internal @"sym-line"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"global-count"(0 : i64) : i64
llvm.mlir.global internal @"global-sym"() : !llvm.array<20000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<20000 x i64>
  llvm.return %z : !llvm.array<20000 x i64>
}
llvm.mlir.global internal @"max-env"(10000 : i64) : i64
llvm.mlir.global internal @"env-count"(0 : i64) : i64
llvm.mlir.global internal @"env-sym"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"env-val"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"env-type"() : !llvm.array<10000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i64>
  llvm.return %z : !llvm.array<10000 x i64>
}
llvm.mlir.global internal @"env-slot"() : !llvm.array<10000 x i1> {
  %z = llvm.mlir.zero : !llvm.array<10000 x i1>
  llvm.return %z : !llvm.array<10000 x i1>
}
llvm.mlir.global internal @"t-unit"(0 : i64) : i64
llvm.mlir.global internal @"t-bool"(1 : i64) : i64
llvm.mlir.global internal @"t-byte"(2 : i64) : i64
llvm.mlir.global internal @"t-int"(3 : i64) : i64
llvm.mlir.global internal @"max-vals"(1000000 : i64) : i64
llvm.mlir.global internal @"val-count"(1 : i64) : i64
llvm.mlir.global internal @"val-type"() : !llvm.array<1000000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<1000000 x i64>
  llvm.return %z : !llvm.array<1000000 x i64>
}
llvm.mlir.global internal @"max-strs"(100000 : i64) : i64
llvm.mlir.global internal @"str-count"(0 : i64) : i64
llvm.mlir.global internal @"str-node"() : !llvm.array<100000 x i64> {
  %z = llvm.mlir.zero : !llvm.array<100000 x i64>
  llvm.return %z : !llvm.array<100000 x i64>
}
llvm.mlir.global internal @"pos"(0 : i64) : i64
llvm.mlir.global internal @"line"(1 : i64) : i64
func.func @"str-len"(%v1: !llvm.ptr) -> i64 {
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
func.func @"fatal"(%v1: !llvm.ptr) -> () {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 2 : i64
  %v3 = func.call @"str-len"(%v1) : (!llvm.ptr) -> i64
  %v4 = func.call @"write"(%v2, %v1, %v3) : (i64, !llvm.ptr, i64) -> i64
  %v5 = arith.constant 1 : i64
  func.call @"exit"(%v5) : (i64) -> ()
  func.return
}
func.func @"check-room"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v3 = arith.cmpi sge, %v1, %v2 : i64
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @".str0" : !llvm.ptr
  func.call @"fatal"(%v4) : (!llvm.ptr) -> ()
  }
  func.return
}
func.func @"put"(%v1: i8) -> () {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"to-body" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i1
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"max-out" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"check-room"(%v5, %v7) : (i64, i64) -> ()
  %v8 = llvm.mlir.addressof @"body" : !llvm.ptr
  %v9 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = llvm.getelementptr %v8[%v10] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  llvm.store %v1, %v11 : i8, !llvm.ptr
  %v12 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.constant 1 : i64
  %v15 = arith.addi %v13, %v14 : i64
  %v16 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.mlir.addressof @"out-len" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"max-out" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  func.call @"check-room"(%v18, %v20) : (i64, i64) -> ()
  %v21 = llvm.mlir.addressof @"out" : !llvm.ptr
  %v22 = llvm.mlir.addressof @"out-len" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.getelementptr %v21[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  llvm.store %v1, %v24 : i8, !llvm.ptr
  %v25 = llvm.mlir.addressof @"out-len" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 1 : i64
  %v28 = arith.addi %v26, %v27 : i64
  %v29 = llvm.mlir.addressof @"out-len" : !llvm.ptr
  llvm.store %v28, %v29 : i64, !llvm.ptr
  }
  func.return
}
func.func @"emit"(%v1: !llvm.ptr) -> () {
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
  func.call @"put"(%v12) : (i8) -> ()
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = arith.constant 1 : i64
  %v15 = arith.addi %v13, %v14 : i64
  llvm.store %v15, %v3 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func @"emit-int"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 0 : i64
  %v3 = arith.cmpi slt, %v1, %v2 : i64
  scf.if %v3 {
  %v4 = arith.constant 45 : i8
  func.call @"put"(%v4) : (i8) -> ()
  %v5 = arith.constant 0 : i64
  %v6 = arith.subi %v5, %v1 : i64
  func.call @"emit-int"(%v6) : (i64) -> ()
  } else {
  %v7 = arith.constant 10 : i64
  %v8 = arith.cmpi slt, %v1, %v7 : i64
  scf.if %v8 {
  %v9 = arith.constant 48 : i64
  %v10 = arith.addi %v1, %v9 : i64
  %v11 = arith.trunci %v10 : i64 to i8
  func.call @"put"(%v11) : (i8) -> ()
  } else {
  %v12 = arith.constant 10 : i64
  %v13 = arith.divsi %v1, %v12 : i64
  func.call @"emit-int"(%v13) : (i64) -> ()
  %v14 = arith.constant 10 : i64
  %v15 = arith.remsi %v1, %v14 : i64
  func.call @"emit-int"(%v15) : (i64) -> ()
  }
  }
  func.return
}
func.func @"emit-source"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v5, %v2 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.addi %v1, %v8 : i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  func.call @"put"(%v11) : (i8) -> ()
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = arith.constant 1 : i64
  %v14 = arith.addi %v12, %v13 : i64
  llvm.store %v14, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func @"emit-sym"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"sym-off" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"sym-len" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"emit-source"(%v4, %v7) : (i64, i64) -> ()
  func.return
}
func.func @"write-all"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () {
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
func.func @"error-begin"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v2 = arith.constant 1 : i1
  %v3 = llvm.mlir.addressof @"to-body" : !llvm.ptr
  llvm.store %v2, %v3 : i1, !llvm.ptr
  %v4 = arith.constant 0 : i64
  %v5 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str1" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"emit-int"(%v1) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str2" : !llvm.ptr
  func.call @"emit"(%v7) : (!llvm.ptr) -> ()
  func.return
}
func.func @"error-end"() -> () {
  %one = arith.constant 1 : i64
  %v1 = arith.constant 10 : i8
  func.call @"put"(%v1) : (i8) -> ()
  %v2 = arith.constant 2 : i64
  %v3 = llvm.mlir.addressof @"body" : !llvm.ptr
  %v4 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"write-all"(%v2, %v3, %v5) : (i64, !llvm.ptr, i64) -> ()
  %v6 = arith.constant 1 : i64
  func.call @"exit"(%v6) : (i64) -> ()
  func.return
}
func.func @"die"(%v1: i64, %v2: !llvm.ptr) -> () {
  %one = arith.constant 1 : i64
  func.call @"error-begin"(%v1) : (i64) -> ()
  func.call @"emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"error-end"() : () -> ()
  func.return
}
func.func @"die-sym"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () {
  %one = arith.constant 1 : i64
  func.call @"error-begin"(%v1) : (i64) -> ()
  func.call @"emit"(%v2) : (!llvm.ptr) -> ()
  %v4 = llvm.mlir.addressof @".str3" : !llvm.ptr
  func.call @"emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"emit-sym"(%v3) : (i64) -> ()
  func.call @"error-end"() : () -> ()
  func.return
}
func.func @"kind"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"node-kind" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func @"value"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"node-val" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func @"next"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"node-next" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func @"line-of"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"node-line" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func @"new-node"(%v1: i64, %v2: i64, %v3: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"node-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = llvm.mlir.addressof @"max-nodes" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"check-room"(%v7, %v9) : (i64, i64) -> ()
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  %v11 = arith.constant 1 : i64
  %v12 = arith.addi %v10, %v11 : i64
  %v13 = llvm.mlir.addressof @"node-count" : !llvm.ptr
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.mlir.addressof @"node-kind" : !llvm.ptr
  %v15 = llvm.load %v6 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v14[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v16 : i64, !llvm.ptr
  %v17 = llvm.mlir.addressof @"node-val" : !llvm.ptr
  %v18 = llvm.load %v6 : !llvm.ptr -> i64
  %v19 = llvm.getelementptr %v17[%v18] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v19 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"node-line" : !llvm.ptr
  %v21 = llvm.load %v6 : !llvm.ptr -> i64
  %v22 = llvm.getelementptr %v20[%v21] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v22 : i64, !llvm.ptr
  %v23 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v23 : i64
}
func.func @"chain-len"(%v1: i64) -> i64 {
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
  %v12 = func.call @"next"(%v11) : (i64) -> i64
  llvm.store %v12, %v2 : i64, !llvm.ptr
  scf.yield
  }
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func @"same-bytes"(%v1: !llvm.ptr, %v2: !llvm.ptr, %v3: i64) -> i1 {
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
func.func @"intern"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"sym-count" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi slt, %v5, %v7 : i64
  llvm.store %v8, %v9 : i1, !llvm.ptr
  scf.if %v8 {
  %v10 = llvm.mlir.addressof @"sym-len" : !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v10[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v2, %v13 : i64
  llvm.store %v14, %v15 : i1, !llvm.ptr
  scf.if %v14 {
  %v16 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v17 = llvm.getelementptr %v16[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v18 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v19 = llvm.mlir.addressof @"sym-off" : !llvm.ptr
  %v20 = llvm.load %v4 : !llvm.ptr -> i64
  %v21 = llvm.getelementptr %v19[%v20] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v18[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v24 = func.call @"same-bytes"(%v17, %v23, %v2) : (!llvm.ptr, !llvm.ptr, i64) -> i1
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
  %v33 = llvm.mlir.addressof @"sym-count" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = arith.cmpi eq, %v32, %v34 : i64
  scf.if %v35 {
  %v36 = llvm.load %v4 : !llvm.ptr -> i64
  %v37 = llvm.mlir.addressof @"max-syms" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  func.call @"check-room"(%v36, %v38) : (i64, i64) -> ()
  %v39 = llvm.load %v4 : !llvm.ptr -> i64
  %v40 = arith.constant 1 : i64
  %v41 = arith.addi %v39, %v40 : i64
  %v42 = llvm.mlir.addressof @"sym-count" : !llvm.ptr
  llvm.store %v41, %v42 : i64, !llvm.ptr
  %v43 = llvm.mlir.addressof @"sym-off" : !llvm.ptr
  %v44 = llvm.load %v4 : !llvm.ptr -> i64
  %v45 = llvm.getelementptr %v43[%v44] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v45 : i64, !llvm.ptr
  %v46 = llvm.mlir.addressof @"sym-len" : !llvm.ptr
  %v47 = llvm.load %v4 : !llvm.ptr -> i64
  %v48 = llvm.getelementptr %v46[%v47] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v48 : i64, !llvm.ptr
  }
  %v49 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v49 : i64
}
func.func @"source-is"(%v1: i64, %v2: i64, %v3: !llvm.ptr) -> i1 {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"str-len"(%v3) : (!llvm.ptr) -> i64
  %v5 = arith.cmpi eq, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  scf.if %v5 {
  %v7 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v9 = func.call @"same-bytes"(%v8, %v3, %v2) : (!llvm.ptr, !llvm.ptr, i64) -> i1
  llvm.store %v9, %v6 : i1, !llvm.ptr
  }
  %v10 = llvm.load %v6 : !llvm.ptr -> i1
  func.return %v10 : i1
}
func.func @"sym-is"(%v1: i64, %v2: !llvm.ptr) -> i1 {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"sym-off" : !llvm.ptr
  %v4 = llvm.getelementptr %v3[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"sym-len" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = func.call @"source-is"(%v5, %v8, %v2) : (i64, i64, !llvm.ptr) -> i1
  func.return %v9 : i1
}
func.func @"node-is"(%v1: i64, %v2: !llvm.ptr) -> i1 {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"kind"(%v1) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi eq, %v3, %v5 : i64
  llvm.store %v6, %v7 : i1, !llvm.ptr
  scf.if %v6 {
  %v8 = func.call @"value"(%v1) : (i64) -> i64
  %v9 = func.call @"sym-is"(%v8, %v2) : (i64, !llvm.ptr) -> i1
  llvm.store %v9, %v7 : i1, !llvm.ptr
  }
  %v10 = llvm.load %v7 : !llvm.ptr -> i1
  func.return %v10 : i1
}
func.func @"form-is"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> i1 {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"kind"(%v1) : (i64) -> i64
  %v5 = llvm.mlir.addressof @"k-list" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = func.call @"value"(%v1) : (i64) -> i64
  %v10 = func.call @"chain-len"(%v9) : (i64) -> i64
  %v11 = arith.cmpi eq, %v10, %v3 : i64
  llvm.store %v11, %v12 : i1, !llvm.ptr
  scf.if %v11 {
  %v13 = func.call @"value"(%v1) : (i64) -> i64
  %v14 = func.call @"node-is"(%v13, %v2) : (i64, !llvm.ptr) -> i1
  llvm.store %v14, %v12 : i1, !llvm.ptr
  }
  %v15 = llvm.load %v12 : !llvm.ptr -> i1
  llvm.store %v15, %v8 : i1, !llvm.ptr
  }
  %v16 = llvm.load %v8 : !llvm.ptr -> i1
  func.return %v16 : i1
}
func.func @"peek"() -> i8 {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v2 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.getelementptr %v1[%v3] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v5 = llvm.load %v4 : !llvm.ptr -> i8
  func.return %v5 : i8
}
func.func @"at-end"() -> i1 {
  %one = arith.constant 1 : i64
  %v1 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"src-len" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi sge, %v2, %v4 : i64
  func.return %v5 : i1
}
func.func @"advance"() -> () {
  %one = arith.constant 1 : i64
  %v1 = func.call @"peek"() : () -> i8
  %v2 = arith.constant 10 : i8
  %v3 = arith.cmpi eq, %v1, %v2 : i8
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.constant 1 : i64
  %v7 = arith.addi %v5, %v6 : i64
  %v8 = llvm.mlir.addressof @"line" : !llvm.ptr
  llvm.store %v7, %v8 : i64, !llvm.ptr
  }
  %v9 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.constant 1 : i64
  %v12 = arith.addi %v10, %v11 : i64
  %v13 = llvm.mlir.addressof @"pos" : !llvm.ptr
  llvm.store %v12, %v13 : i64, !llvm.ptr
  func.return
}
func.func @"is-space"(%v1: i8) -> i1 {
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
func.func @"is-digit"(%v1: i8) -> i1 {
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
func.func @"is-alpha"(%v1: i8) -> i1 {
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
func.func @"is-delimiter"(%v1: i8) -> i1 {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v37 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = func.call @"is-space"(%v1) : (i8) -> i1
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
func.func @"skip-blank"() -> () {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  scf.while : () -> () {
  %v1 = func.call @"peek"() : () -> i8
  %v2 = func.call @"is-space"(%v1) : (i8) -> i1
  llvm.store %v2, %v3 : i1, !llvm.ptr
  %v4 = arith.constant 1 : i1
  %v5 = arith.xori %v2, %v4 : i1
  scf.if %v5 {
  %v6 = func.call @"peek"() : () -> i8
  %v7 = arith.constant 59 : i8
  %v8 = arith.cmpi eq, %v6, %v7 : i8
  llvm.store %v8, %v3 : i1, !llvm.ptr
  }
  %v9 = llvm.load %v3 : !llvm.ptr -> i1
  scf.condition(%v9)
  } do {
  %v10 = func.call @"peek"() : () -> i8
  %v11 = arith.constant 59 : i8
  %v12 = arith.cmpi eq, %v10, %v11 : i8
  scf.if %v12 {
  scf.while : () -> () {
  %v13 = func.call @"at-end"() : () -> i1
  %v14 = arith.constant 1 : i1
  %v15 = arith.xori %v13, %v14 : i1
  llvm.store %v15, %v16 : i1, !llvm.ptr
  scf.if %v15 {
  %v17 = func.call @"peek"() : () -> i8
  %v18 = arith.constant 10 : i8
  %v19 = arith.cmpi ne, %v17, %v18 : i8
  llvm.store %v19, %v16 : i1, !llvm.ptr
  }
  %v20 = llvm.load %v16 : !llvm.ptr -> i1
  scf.condition(%v20)
  } do {
  func.call @"advance"() : () -> ()
  scf.yield
  }
  } else {
  func.call @"advance"() : () -> ()
  }
  scf.yield
  }
  func.return
}
func.func @"read-seq"(%v1: i64, %v2: i8) -> i64 {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"new-node"(%v1, %v3, %v5) : (i64, i64, i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = arith.constant 0 : i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  func.call @"advance"() : () -> ()
  func.call @"skip-blank"() : () -> ()
  scf.while : () -> () {
  %v10 = func.call @"peek"() : () -> i8
  %v11 = arith.cmpi ne, %v10, %v2 : i8
  scf.condition(%v11)
  } do {
  %v12 = func.call @"at-end"() : () -> i1
  scf.if %v12 {
  %v13 = llvm.load %v7 : !llvm.ptr -> i64
  %v14 = func.call @"line-of"(%v13) : (i64) -> i64
  %v15 = llvm.mlir.addressof @".str4" : !llvm.ptr
  func.call @"die"(%v14, %v15) : (i64, !llvm.ptr) -> ()
  }
  %v16 = func.call @"read-form"() : () -> i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  %v18 = llvm.load %v9 : !llvm.ptr -> i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi eq, %v18, %v19 : i64
  scf.if %v20 {
  %v21 = llvm.mlir.addressof @"node-val" : !llvm.ptr
  %v22 = llvm.load %v7 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v24, %v23 : i64, !llvm.ptr
  } else {
  %v25 = llvm.mlir.addressof @"node-next" : !llvm.ptr
  %v26 = llvm.load %v9 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v28 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v28, %v27 : i64, !llvm.ptr
  }
  %v29 = llvm.load %v17 : !llvm.ptr -> i64
  llvm.store %v29, %v9 : i64, !llvm.ptr
  func.call @"skip-blank"() : () -> ()
  scf.yield
  }
  func.call @"advance"() : () -> ()
  %v30 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v30 : i64
}
func.func @"read-string"() -> i64 {
  %one = arith.constant 1 : i64
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"k-str" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  %v3 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.constant 1 : i64
  %v6 = arith.addi %v4, %v5 : i64
  %v7 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = func.call @"new-node"(%v2, %v6, %v8) : (i64, i64, i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  func.call @"advance"() : () -> ()
  scf.while : () -> () {
  %v11 = func.call @"peek"() : () -> i8
  %v12 = arith.constant 34 : i8
  %v13 = arith.cmpi ne, %v11, %v12 : i8
  scf.condition(%v13)
  } do {
  %v14 = func.call @"peek"() : () -> i8
  %v15 = arith.constant 92 : i8
  %v16 = arith.cmpi eq, %v14, %v15 : i8
  scf.if %v16 {
  func.call @"advance"() : () -> ()
  }
  %v17 = func.call @"at-end"() : () -> i1
  scf.if %v17 {
  %v18 = llvm.load %v10 : !llvm.ptr -> i64
  %v19 = func.call @"line-of"(%v18) : (i64) -> i64
  %v20 = llvm.mlir.addressof @".str5" : !llvm.ptr
  func.call @"die"(%v19, %v20) : (i64, !llvm.ptr) -> ()
  }
  func.call @"advance"() : () -> ()
  scf.yield
  }
  %v21 = llvm.mlir.addressof @"node-len" : !llvm.ptr
  %v22 = llvm.load %v10 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v24 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = llvm.load %v10 : !llvm.ptr -> i64
  %v27 = func.call @"value"(%v26) : (i64) -> i64
  %v28 = arith.subi %v25, %v27 : i64
  llvm.store %v28, %v23 : i64, !llvm.ptr
  func.call @"advance"() : () -> ()
  %v29 = llvm.load %v10 : !llvm.ptr -> i64
  func.return %v29 : i64
}
func.func @"char-named"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v17 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 1 : i64
  %v4 = arith.cmpi eq, %v2, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v7 = llvm.load %v6 : !llvm.ptr -> i8
  %v8 = arith.extui %v7 : i8 to i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  } else {
  %v10 = llvm.mlir.addressof @".str6" : !llvm.ptr
  %v11 = func.call @"source-is"(%v1, %v2, %v10) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v11 {
  %v12 = arith.constant 32 : i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  } else {
  %v14 = llvm.mlir.addressof @".str7" : !llvm.ptr
  %v15 = func.call @"source-is"(%v1, %v2, %v14) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v15 {
  %v16 = arith.constant 10 : i64
  llvm.store %v16, %v17 : i64, !llvm.ptr
  } else {
  %v18 = llvm.mlir.addressof @".str8" : !llvm.ptr
  %v19 = func.call @"source-is"(%v1, %v2, %v18) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v19 {
  %v20 = arith.constant 9 : i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @".str9" : !llvm.ptr
  %v23 = func.call @"source-is"(%v1, %v2, %v22) : (i64, i64, !llvm.ptr) -> i1
  scf.if %v23 {
  %v24 = arith.constant 13 : i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  } else {
  %v26 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @".str10" : !llvm.ptr
  func.call @"die"(%v27, %v28) : (i64, !llvm.ptr) -> ()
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
func.func @"read-char"() -> i64 {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  func.call @"advance"() : () -> ()
  %v1 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = func.call @"peek"() : () -> i8
  %v5 = func.call @"is-alpha"(%v4) : (i8) -> i1
  llvm.store %v5, %v6 : i1, !llvm.ptr
  func.call @"advance"() : () -> ()
  scf.while : () -> () {
  %v7 = llvm.load %v6 : !llvm.ptr -> i1
  llvm.store %v7, %v8 : i1, !llvm.ptr
  scf.if %v7 {
  %v9 = func.call @"peek"() : () -> i8
  %v10 = func.call @"is-alpha"(%v9) : (i8) -> i1
  llvm.store %v10, %v8 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v8 : !llvm.ptr -> i1
  scf.condition(%v11)
  } do {
  func.call @"advance"() : () -> ()
  scf.yield
  }
  %v12 = llvm.mlir.addressof @"k-byte" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.load %v3 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = arith.subi %v16, %v17 : i64
  %v19 = func.call @"char-named"(%v14, %v18) : (i64, i64) -> i64
  %v20 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = func.call @"new-node"(%v13, %v19, %v21) : (i64, i64, i64) -> i64
  func.return %v22 : i64
}
func.func @"read-number"() -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = func.call @"peek"() : () -> i8
  %v2 = arith.constant 45 : i8
  %v3 = arith.cmpi eq, %v1, %v2 : i8
  llvm.store %v3, %v4 : i1, !llvm.ptr
  %v5 = arith.constant 0 : i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = arith.constant 0 : i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v4 : !llvm.ptr -> i1
  scf.if %v9 {
  func.call @"advance"() : () -> ()
  }
  scf.while : () -> () {
  %v10 = func.call @"peek"() : () -> i8
  %v11 = func.call @"is-digit"(%v10) : (i8) -> i1
  scf.condition(%v11)
  } do {
  %v12 = llvm.load %v6 : !llvm.ptr -> i64
  %v13 = arith.constant 10 : i64
  %v14 = arith.muli %v12, %v13 : i64
  %v15 = func.call @"peek"() : () -> i8
  %v16 = arith.extui %v15 : i8 to i64
  %v17 = arith.constant 48 : i64
  %v18 = arith.subi %v16, %v17 : i64
  %v19 = arith.addi %v14, %v18 : i64
  llvm.store %v19, %v6 : i64, !llvm.ptr
  %v20 = llvm.load %v8 : !llvm.ptr -> i64
  %v21 = arith.constant 1 : i64
  %v22 = arith.addi %v20, %v21 : i64
  llvm.store %v22, %v8 : i64, !llvm.ptr
  func.call @"advance"() : () -> ()
  scf.yield
  }
  %v23 = llvm.load %v8 : !llvm.ptr -> i64
  %v24 = arith.constant 18 : i64
  %v25 = arith.cmpi sgt, %v23, %v24 : i64
  scf.if %v25 {
  %v26 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v27 = llvm.load %v26 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @".str11" : !llvm.ptr
  func.call @"die"(%v27, %v28) : (i64, !llvm.ptr) -> ()
  }
  %v29 = func.call @"peek"() : () -> i8
  %v30 = func.call @"is-delimiter"(%v29) : (i8) -> i1
  %v31 = arith.constant 1 : i1
  %v32 = arith.xori %v30, %v31 : i1
  scf.if %v32 {
  %v33 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v34 = llvm.load %v33 : !llvm.ptr -> i64
  %v35 = llvm.mlir.addressof @".str12" : !llvm.ptr
  func.call @"die"(%v34, %v35) : (i64, !llvm.ptr) -> ()
  }
  %v36 = llvm.mlir.addressof @"k-int" : !llvm.ptr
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
  %v45 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = func.call @"new-node"(%v37, %v44, %v46) : (i64, i64, i64) -> i64
  func.return %v47 : i64
}
func.func @"read-symbol"() -> i64 {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v2 = llvm.load %v1 : !llvm.ptr -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  scf.while : () -> () {
  %v4 = func.call @"peek"() : () -> i8
  %v5 = func.call @"is-delimiter"(%v4) : (i8) -> i1
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v5, %v6 : i1
  scf.condition(%v7)
  } do {
  func.call @"advance"() : () -> ()
  scf.yield
  }
  %v8 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.load %v3 : !llvm.ptr -> i64
  %v11 = arith.cmpi eq, %v9, %v10 : i64
  scf.if %v11 {
  %v12 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @".str13" : !llvm.ptr
  func.call @"die"(%v13, %v14) : (i64, !llvm.ptr) -> ()
  }
  %v15 = llvm.mlir.addressof @"k-sym" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.load %v3 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.load %v3 : !llvm.ptr -> i64
  %v21 = arith.subi %v19, %v20 : i64
  %v22 = func.call @"intern"(%v17, %v21) : (i64, i64) -> i64
  %v23 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = func.call @"new-node"(%v16, %v22, %v24) : (i64, i64, i64) -> i64
  func.return %v25 : i64
}
func.func @"read-form"() -> i64 {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i8 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v22 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v41 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v53 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  func.call @"skip-blank"() : () -> ()
  %v1 = func.call @"at-end"() : () -> i1
  scf.if %v1 {
  %v2 = llvm.mlir.addressof @"line" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @".str14" : !llvm.ptr
  func.call @"die"(%v3, %v4) : (i64, !llvm.ptr) -> ()
  }
  %v5 = func.call @"peek"() : () -> i8
  llvm.store %v5, %v6 : i8, !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i8
  %v8 = arith.constant 40 : i8
  %v9 = arith.cmpi eq, %v7, %v8 : i8
  scf.if %v9 {
  %v10 = llvm.mlir.addressof @"k-list" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 41 : i8
  %v13 = func.call @"read-seq"(%v11, %v12) : (i64, i8) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  } else {
  %v15 = llvm.load %v6 : !llvm.ptr -> i8
  %v16 = arith.constant 91 : i8
  %v17 = arith.cmpi eq, %v15, %v16 : i8
  scf.if %v17 {
  %v18 = llvm.mlir.addressof @"k-arr" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.constant 93 : i8
  %v21 = func.call @"read-seq"(%v19, %v20) : (i64, i8) -> i64
  llvm.store %v21, %v22 : i64, !llvm.ptr
  } else {
  %v23 = llvm.load %v6 : !llvm.ptr -> i8
  %v24 = arith.constant 34 : i8
  %v25 = arith.cmpi eq, %v23, %v24 : i8
  scf.if %v25 {
  %v26 = func.call @"read-string"() : () -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v6 : !llvm.ptr -> i8
  %v29 = arith.constant 92 : i8
  %v30 = arith.cmpi eq, %v28, %v29 : i8
  scf.if %v30 {
  %v31 = func.call @"read-char"() : () -> i64
  llvm.store %v31, %v32 : i64, !llvm.ptr
  } else {
  %v33 = llvm.load %v6 : !llvm.ptr -> i8
  %v34 = func.call @"is-digit"(%v33) : (i8) -> i1
  llvm.store %v34, %v35 : i1, !llvm.ptr
  %v36 = arith.constant 1 : i1
  %v37 = arith.xori %v34, %v36 : i1
  scf.if %v37 {
  %v38 = llvm.load %v6 : !llvm.ptr -> i8
  %v39 = arith.constant 45 : i8
  %v40 = arith.cmpi eq, %v38, %v39 : i8
  llvm.store %v40, %v41 : i1, !llvm.ptr
  scf.if %v40 {
  %v42 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v43 = llvm.mlir.addressof @"pos" : !llvm.ptr
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = arith.constant 1 : i64
  %v46 = arith.addi %v44, %v45 : i64
  %v47 = llvm.getelementptr %v42[%v46] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v48 = llvm.load %v47 : !llvm.ptr -> i8
  %v49 = func.call @"is-digit"(%v48) : (i8) -> i1
  llvm.store %v49, %v41 : i1, !llvm.ptr
  }
  %v50 = llvm.load %v41 : !llvm.ptr -> i1
  llvm.store %v50, %v35 : i1, !llvm.ptr
  }
  %v51 = llvm.load %v35 : !llvm.ptr -> i1
  scf.if %v51 {
  %v52 = func.call @"read-number"() : () -> i64
  llvm.store %v52, %v53 : i64, !llvm.ptr
  } else {
  %v54 = func.call @"read-symbol"() : () -> i64
  llvm.store %v54, %v53 : i64, !llvm.ptr
  }
  %v55 = llvm.load %v53 : !llvm.ptr -> i64
  llvm.store %v55, %v32 : i64, !llvm.ptr
  }
  %v56 = llvm.load %v32 : !llvm.ptr -> i64
  llvm.store %v56, %v27 : i64, !llvm.ptr
  }
  %v57 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v57, %v22 : i64, !llvm.ptr
  }
  %v58 = llvm.load %v22 : !llvm.ptr -> i64
  llvm.store %v58, %v14 : i64, !llvm.ptr
  }
  %v59 = llvm.load %v14 : !llvm.ptr -> i64
  func.return %v59 : i64
}
func.func @"emit-type-name"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi eq, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @".str15" : !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  } else {
  %v6 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi eq, %v1, %v7 : i64
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @".str16" : !llvm.ptr
  func.call @"emit"(%v9) : (!llvm.ptr) -> ()
  } else {
  %v10 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi eq, %v1, %v11 : i64
  scf.if %v12 {
  %v13 = llvm.mlir.addressof @".str17" : !llvm.ptr
  func.call @"emit"(%v13) : (!llvm.ptr) -> ()
  } else {
  %v14 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v1, %v15 : i64
  scf.if %v16 {
  %v17 = llvm.mlir.addressof @".str18" : !llvm.ptr
  func.call @"emit"(%v17) : (!llvm.ptr) -> ()
  } else {
  %v18 = llvm.mlir.addressof @".str19" : !llvm.ptr
  func.call @"emit"(%v18) : (!llvm.ptr) -> ()
  %v19 = arith.constant 4 : i64
  %v20 = arith.subi %v1, %v19 : i64
  func.call @"emit-type-name"(%v20) : (i64) -> ()
  %v21 = llvm.mlir.addressof @".str20" : !llvm.ptr
  func.call @"emit"(%v21) : (!llvm.ptr) -> ()
  }
  }
  }
  }
  func.return
}
func.func @"emit-type"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = arith.cmpi eq, %v1, %v3 : i64
  scf.if %v4 {
  %v5 = llvm.mlir.addressof @".str21" : !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  } else {
  %v6 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.cmpi eq, %v1, %v7 : i64
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @".str22" : !llvm.ptr
  func.call @"emit"(%v9) : (!llvm.ptr) -> ()
  } else {
  %v10 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.cmpi eq, %v1, %v11 : i64
  scf.if %v12 {
  %v13 = llvm.mlir.addressof @".str23" : !llvm.ptr
  func.call @"emit"(%v13) : (!llvm.ptr) -> ()
  } else {
  %v14 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v1, %v15 : i64
  scf.if %v16 {
  %v17 = llvm.mlir.addressof @".str24" : !llvm.ptr
  func.call @"emit"(%v17) : (!llvm.ptr) -> ()
  } else {
  %v18 = llvm.mlir.addressof @".str25" : !llvm.ptr
  func.call @"emit"(%v18) : (!llvm.ptr) -> ()
  }
  }
  }
  }
  func.return
}
func.func @"parse-type"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @".str26" : !llvm.ptr
  %v3 = func.call @"node-is"(%v1, %v2) : (i64, !llvm.ptr) -> i1
  scf.if %v3 {
  %v4 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  } else {
  %v7 = llvm.mlir.addressof @".str27" : !llvm.ptr
  %v8 = func.call @"node-is"(%v1, %v7) : (i64, !llvm.ptr) -> i1
  scf.if %v8 {
  %v9 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  } else {
  %v12 = llvm.mlir.addressof @".str28" : !llvm.ptr
  %v13 = func.call @"node-is"(%v1, %v12) : (i64, !llvm.ptr) -> i1
  scf.if %v13 {
  %v14 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.mlir.addressof @".str29" : !llvm.ptr
  %v18 = func.call @"node-is"(%v1, %v17) : (i64, !llvm.ptr) -> i1
  scf.if %v18 {
  %v19 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.mlir.addressof @".str30" : !llvm.ptr
  %v23 = arith.constant 2 : i64
  %v24 = func.call @"form-is"(%v1, %v22, %v23) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v24 {
  %v25 = func.call @"value"(%v1) : (i64) -> i64
  %v26 = func.call @"next"(%v25) : (i64) -> i64
  %v27 = func.call @"parse-type"(%v26) : (i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = arith.cmpi eq, %v29, %v31 : i64
  scf.if %v32 {
  %v33 = func.call @"line-of"(%v1) : (i64) -> i64
  %v34 = llvm.mlir.addressof @".str31" : !llvm.ptr
  func.call @"die"(%v33, %v34) : (i64, !llvm.ptr) -> ()
  }
  %v35 = llvm.load %v28 : !llvm.ptr -> i64
  %v36 = arith.constant 4 : i64
  %v37 = arith.addi %v35, %v36 : i64
  llvm.store %v37, %v38 : i64, !llvm.ptr
  } else {
  %v39 = func.call @"line-of"(%v1) : (i64) -> i64
  %v40 = llvm.mlir.addressof @".str32" : !llvm.ptr
  func.call @"die"(%v39, %v40) : (i64, !llvm.ptr) -> ()
  %v41 = arith.constant 0 : i64
  llvm.store %v41, %v38 : i64, !llvm.ptr
  }
  %v42 = llvm.load %v38 : !llvm.ptr -> i64
  llvm.store %v42, %v21 : i64, !llvm.ptr
  }
  %v43 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v43, %v16 : i64, !llvm.ptr
  }
  %v44 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v44, %v11 : i64, !llvm.ptr
  }
  %v45 = llvm.load %v11 : !llvm.ptr -> i64
  llvm.store %v45, %v6 : i64, !llvm.ptr
  }
  %v46 = llvm.load %v6 : !llvm.ptr -> i64
  func.return %v46 : i64
}
func.func @"type-of"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"val-type" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v4 : i64
}
func.func @"die-type"(%v1: i64, %v2: !llvm.ptr, %v3: i64) -> () {
  %one = arith.constant 1 : i64
  func.call @"error-begin"(%v1) : (i64) -> ()
  func.call @"emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"emit-type-name"(%v3) : (i64) -> ()
  func.call @"error-end"() : () -> ()
  func.return
}
func.func @"expect"(%v1: i64, %v2: i64, %v3: i64) -> () {
  %one = arith.constant 1 : i64
  %v4 = func.call @"type-of"(%v1) : (i64) -> i64
  %v5 = arith.cmpi ne, %v4, %v2 : i64
  scf.if %v5 {
  func.call @"error-begin"(%v3) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str33" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"emit-type-name"(%v2) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str34" : !llvm.ptr
  func.call @"emit"(%v7) : (!llvm.ptr) -> ()
  %v8 = func.call @"type-of"(%v1) : (i64) -> i64
  func.call @"emit-type-name"(%v8) : (i64) -> ()
  func.call @"error-end"() : () -> ()
  }
  func.return
}
func.func @"arity"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v3 = func.call @"value"(%v1) : (i64) -> i64
  %v4 = func.call @"next"(%v3) : (i64) -> i64
  %v5 = func.call @"chain-len"(%v4) : (i64) -> i64
  %v6 = arith.cmpi ne, %v5, %v2 : i64
  scf.if %v6 {
  %v7 = func.call @"line-of"(%v1) : (i64) -> i64
  %v8 = llvm.mlir.addressof @".str35" : !llvm.ptr
  %v9 = func.call @"value"(%v1) : (i64) -> i64
  %v10 = func.call @"value"(%v9) : (i64) -> i64
  func.call @"die-sym"(%v7, %v8, %v10) : (i64, !llvm.ptr, i64) -> ()
  }
  func.return
}
func.func @"new-val"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"val-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"max-vals" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"check-room"(%v5, %v7) : (i64, i64) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.constant 1 : i64
  %v10 = arith.addi %v8, %v9 : i64
  %v11 = llvm.mlir.addressof @"val-count" : !llvm.ptr
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"val-type" : !llvm.ptr
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v14 : i64, !llvm.ptr
  %v15 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v15 : i64
}
func.func @"emit-val"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @".str36" : !llvm.ptr
  func.call @"emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"emit-int"(%v1) : (i64) -> ()
  func.return
}
func.func @"fresh"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"new-val"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.mlir.addressof @".str37" : !llvm.ptr
  func.call @"emit"(%v4) : (!llvm.ptr) -> ()
  %v5 = llvm.load %v3 : !llvm.ptr -> i64
  func.call @"emit-val"(%v5) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str38" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v3 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func @"new-slot"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = arith.constant 0 : i1
  %v3 = llvm.mlir.addressof @"to-body" : !llvm.ptr
  llvm.store %v2, %v3 : i1, !llvm.ptr
  %v4 = func.call @"fresh"(%v1) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str39" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v1) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str40" : !llvm.ptr
  func.call @"emit"(%v7) : (!llvm.ptr) -> ()
  %v8 = arith.constant 1 : i1
  %v9 = llvm.mlir.addressof @"to-body" : !llvm.ptr
  llvm.store %v8, %v9 : i1, !llvm.ptr
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v10 : i64
}
func.func @"emit-load"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"fresh"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str41" : !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"emit-val"(%v1) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str42" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v2) : (i64) -> ()
  %v7 = arith.constant 10 : i8
  func.call @"put"(%v7) : (i8) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v8 : i64
}
func.func @"emit-store"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @".str43" : !llvm.ptr
  func.call @"emit"(%v3) : (!llvm.ptr) -> ()
  func.call @"emit-val"(%v1) : (i64) -> ()
  %v4 = llvm.mlir.addressof @".str44" : !llvm.ptr
  func.call @"emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"emit-val"(%v2) : (i64) -> ()
  %v5 = llvm.mlir.addressof @".str45" : !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  %v6 = func.call @"type-of"(%v1) : (i64) -> i64
  func.call @"emit-type"(%v6) : (i64) -> ()
  %v7 = llvm.mlir.addressof @".str46" : !llvm.ptr
  func.call @"emit"(%v7) : (!llvm.ptr) -> ()
  func.return
}
func.func @"emit-const"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"fresh"(%v1) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str47" : !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"emit-int"(%v2) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str48" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v1) : (i64) -> ()
  %v7 = arith.constant 10 : i8
  func.call @"put"(%v7) : (i8) -> ()
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v8 : i64
}
func.func @"emit-binary"(%v1: i64, %v2: !llvm.ptr, %v3: !llvm.ptr, %v4: i64, %v5: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = func.call @"fresh"(%v1) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  func.call @"emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"emit"(%v3) : (!llvm.ptr) -> ()
  %v8 = arith.constant 32 : i8
  func.call @"put"(%v8) : (i8) -> ()
  func.call @"emit-val"(%v4) : (i64) -> ()
  %v9 = llvm.mlir.addressof @".str49" : !llvm.ptr
  func.call @"emit"(%v9) : (!llvm.ptr) -> ()
  func.call @"emit-val"(%v5) : (i64) -> ()
  %v10 = llvm.mlir.addressof @".str50" : !llvm.ptr
  func.call @"emit"(%v10) : (!llvm.ptr) -> ()
  %v11 = func.call @"type-of"(%v4) : (i64) -> i64
  func.call @"emit-type"(%v11) : (i64) -> ()
  %v12 = arith.constant 10 : i8
  func.call @"put"(%v12) : (i8) -> ()
  %v13 = llvm.load %v7 : !llvm.ptr -> i64
  func.return %v13 : i64
}
func.func @"emit-not"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @".str51" : !llvm.ptr
  %v5 = llvm.mlir.addressof @".str52" : !llvm.ptr
  %v6 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  %v8 = arith.constant 1 : i64
  %v9 = func.call @"emit-const"(%v7, %v8) : (i64, i64) -> i64
  %v10 = func.call @"emit-binary"(%v3, %v4, %v5, %v1, %v9) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.return %v10 : i64
}
func.func @"emit-if"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v2 = llvm.mlir.addressof @".str53" : !llvm.ptr
  func.call @"emit"(%v2) : (!llvm.ptr) -> ()
  func.call @"emit-val"(%v1) : (i64) -> ()
  %v3 = llvm.mlir.addressof @".str54" : !llvm.ptr
  func.call @"emit"(%v3) : (!llvm.ptr) -> ()
  func.return
}
func.func @"emit-hex"(%v1: i64) -> () {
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
  func.call @"put"(%v9) : (i8) -> ()
  func.return
}
func.func @"emit-escaped"(%v1: i8) -> () {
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
  func.call @"put"(%v1) : (i8) -> ()
  } else {
  %v16 = arith.constant 92 : i8
  func.call @"put"(%v16) : (i8) -> ()
  %v17 = arith.extui %v1 : i8 to i64
  %v18 = arith.constant 16 : i64
  %v19 = arith.divsi %v17, %v18 : i64
  func.call @"emit-hex"(%v19) : (i64) -> ()
  %v20 = arith.extui %v1 : i8 to i64
  %v21 = arith.constant 16 : i64
  %v22 = arith.remsi %v20, %v21 : i64
  func.call @"emit-hex"(%v22) : (i64) -> ()
  }
  func.return
}
func.func @"emit-escaped-source"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  scf.while : () -> () {
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v5, %v2 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = arith.addi %v1, %v8 : i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.load %v10 : !llvm.ptr -> i8
  func.call @"emit-escaped"(%v11) : (i8) -> ()
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  %v13 = arith.constant 1 : i64
  %v14 = arith.addi %v12, %v13 : i64
  llvm.store %v14, %v4 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func @"emit-link"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"sym-link" : !llvm.ptr
  %v3 = llvm.getelementptr %v2[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.mlir.addressof @".str55" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  %v8 = arith.constant 0 : i64
  %v9 = arith.cmpi ne, %v7, %v8 : i64
  scf.if %v9 {
  %v10 = llvm.load %v5 : !llvm.ptr -> i64
  %v11 = func.call @"value"(%v10) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"node-len" : !llvm.ptr
  %v13 = llvm.load %v5 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  func.call @"emit-escaped-source"(%v11, %v15) : (i64, i64) -> ()
  } else {
  %v16 = llvm.mlir.addressof @"sym-off" : !llvm.ptr
  %v17 = llvm.getelementptr %v16[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = llvm.mlir.addressof @"sym-len" : !llvm.ptr
  %v20 = llvm.getelementptr %v19[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  func.call @"emit-escaped-source"(%v18, %v21) : (i64, i64) -> ()
  }
  %v22 = arith.constant 34 : i8
  func.call @"put"(%v22) : (i8) -> ()
  func.return
}
func.func @"emit-address"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"fresh"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @".str56" : !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  func.call @"emit-link"(%v1) : (i64) -> ()
  %v6 = llvm.mlir.addressof @".str57" : !llvm.ptr
  func.call @"emit"(%v6) : (!llvm.ptr) -> ()
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func @"emit-type-chain"(%v1: i64) -> () {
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
  %v7 = func.call @"parse-type"(%v6) : (i64) -> i64
  func.call @"emit-type"(%v7) : (i64) -> ()
  %v8 = llvm.load %v2 : !llvm.ptr -> i64
  %v9 = func.call @"next"(%v8) : (i64) -> i64
  llvm.store %v9, %v2 : i64, !llvm.ptr
  %v10 = llvm.load %v2 : !llvm.ptr -> i64
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi ne, %v10, %v11 : i64
  scf.if %v12 {
  %v13 = llvm.mlir.addressof @".str58" : !llvm.ptr
  func.call @"emit"(%v13) : (!llvm.ptr) -> ()
  }
  scf.yield
  }
  func.return
}
func.func @"push-env"(%v1: i64, %v2: i64, %v3: i64, %v4: i1) -> () {
  %one = arith.constant 1 : i64
  %v5 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"max-env" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"check-room"(%v6, %v8) : (i64, i64) -> ()
  %v9 = llvm.mlir.addressof @"env-sym" : !llvm.ptr
  %v10 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = llvm.getelementptr %v9[%v11] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @"env-val" : !llvm.ptr
  %v14 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = llvm.getelementptr %v13[%v15] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v16 : i64, !llvm.ptr
  %v17 = llvm.mlir.addressof @"env-type" : !llvm.ptr
  %v18 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.getelementptr %v17[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v20 : i64, !llvm.ptr
  %v21 = llvm.mlir.addressof @"env-slot" : !llvm.ptr
  %v22 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = llvm.getelementptr %v21[%v23] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  llvm.store %v4, %v24 : i1, !llvm.ptr
  %v25 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 1 : i64
  %v28 = arith.addi %v26, %v27 : i64
  %v29 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  llvm.store %v28, %v29 : i64, !llvm.ptr
  func.return
}
func.func @"lookup"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"env-count" : !llvm.ptr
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
  %v11 = llvm.mlir.addressof @"env-sym" : !llvm.ptr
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
func.func @"expect-name"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v3 = func.call @"kind"(%v1) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi ne, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = llvm.mlir.addressof @".str59" : !llvm.ptr
  func.call @"die"(%v2, %v7) : (i64, !llvm.ptr) -> ()
  }
  func.return
}
func.func @"gen"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v3 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v43 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v46 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"kind"(%v1) : (i64) -> i64
  llvm.store %v2, %v3 : i64, !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = llvm.mlir.addressof @"k-int" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"value"(%v1) : (i64) -> i64
  %v11 = func.call @"emit-const"(%v9, %v10) : (i64, i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  } else {
  %v13 = llvm.load %v3 : !llvm.ptr -> i64
  %v14 = llvm.mlir.addressof @"k-byte" : !llvm.ptr
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  %v16 = arith.cmpi eq, %v13, %v15 : i64
  scf.if %v16 {
  %v17 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v18 = llvm.load %v17 : !llvm.ptr -> i64
  %v19 = func.call @"value"(%v1) : (i64) -> i64
  %v20 = func.call @"emit-const"(%v18, %v19) : (i64, i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  } else {
  %v22 = llvm.load %v3 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @"k-str" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = arith.cmpi eq, %v22, %v24 : i64
  scf.if %v25 {
  %v26 = func.call @"gen-string"(%v1) : (i64) -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v3 : !llvm.ptr -> i64
  %v29 = llvm.mlir.addressof @"k-sym" : !llvm.ptr
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = arith.cmpi eq, %v28, %v30 : i64
  scf.if %v31 {
  %v32 = func.call @"value"(%v1) : (i64) -> i64
  %v33 = func.call @"gen-symbol"(%v1, %v32) : (i64, i64) -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  } else {
  %v35 = llvm.load %v3 : !llvm.ptr -> i64
  %v36 = llvm.mlir.addressof @"k-list" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = arith.cmpi eq, %v35, %v37 : i64
  scf.if %v38 {
  %v39 = func.call @"value"(%v1) : (i64) -> i64
  %v40 = arith.constant 0 : i64
  %v41 = arith.cmpi eq, %v39, %v40 : i64
  scf.if %v41 {
  %v42 = arith.constant 0 : i64
  llvm.store %v42, %v43 : i64, !llvm.ptr
  } else {
  %v44 = func.call @"gen-list"(%v1) : (i64) -> i64
  llvm.store %v44, %v43 : i64, !llvm.ptr
  }
  %v45 = llvm.load %v43 : !llvm.ptr -> i64
  llvm.store %v45, %v46 : i64, !llvm.ptr
  } else {
  %v47 = func.call @"line-of"(%v1) : (i64) -> i64
  %v48 = llvm.mlir.addressof @".str60" : !llvm.ptr
  func.call @"die"(%v47, %v48) : (i64, !llvm.ptr) -> ()
  %v49 = arith.constant 0 : i64
  llvm.store %v49, %v46 : i64, !llvm.ptr
  }
  %v50 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v50, %v34 : i64, !llvm.ptr
  }
  %v51 = llvm.load %v34 : !llvm.ptr -> i64
  llvm.store %v51, %v27 : i64, !llvm.ptr
  }
  %v52 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v52, %v21 : i64, !llvm.ptr
  }
  %v53 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v53, %v12 : i64, !llvm.ptr
  }
  %v54 = llvm.load %v12 : !llvm.ptr -> i64
  func.return %v54 : i64
}
func.func @"gen-as"(%v1: i64, %v2: i64, %v3: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = func.call @"gen"(%v1) : (i64) -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  func.call @"expect"(%v6, %v2, %v3) : (i64, i64, i64) -> ()
  %v7 = llvm.load %v5 : !llvm.ptr -> i64
  func.return %v7 : i64
}
func.func @"gen-string"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = llvm.mlir.addressof @"str-count" : !llvm.ptr
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"max-strs" : !llvm.ptr
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  func.call @"check-room"(%v5, %v7) : (i64, i64) -> ()
  %v8 = llvm.mlir.addressof @"str-node" : !llvm.ptr
  %v9 = llvm.load %v4 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v8[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v4 : !llvm.ptr -> i64
  %v12 = arith.constant 1 : i64
  %v13 = arith.addi %v11, %v12 : i64
  %v14 = llvm.mlir.addressof @"str-count" : !llvm.ptr
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.constant 4 : i64
  %v18 = arith.addi %v16, %v17 : i64
  %v19 = func.call @"fresh"(%v18) : (i64) -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  %v21 = llvm.mlir.addressof @".str61" : !llvm.ptr
  func.call @"emit"(%v21) : (!llvm.ptr) -> ()
  %v22 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"emit-int"(%v22) : (i64) -> ()
  %v23 = llvm.mlir.addressof @".str62" : !llvm.ptr
  func.call @"emit"(%v23) : (!llvm.ptr) -> ()
  %v24 = llvm.load %v20 : !llvm.ptr -> i64
  func.return %v24 : i64
}
func.func @"gen-symbol"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v26 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v43 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v49 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v58 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v65 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"lookup"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.mlir.addressof @"sym-kind" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v7 = llvm.load %v6 : !llvm.ptr -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"sym-type" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.mlir.addressof @".str63" : !llvm.ptr
  %v14 = func.call @"sym-is"(%v2, %v13) : (i64, !llvm.ptr) -> i1
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.constant 1 : i64
  %v18 = func.call @"emit-const"(%v16, %v17) : (i64, i64) -> i64
  llvm.store %v18, %v19 : i64, !llvm.ptr
  } else {
  %v20 = llvm.mlir.addressof @".str64" : !llvm.ptr
  %v21 = func.call @"sym-is"(%v2, %v20) : (i64, !llvm.ptr) -> i1
  scf.if %v21 {
  %v22 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v23 = llvm.load %v22 : !llvm.ptr -> i64
  %v24 = arith.constant 0 : i64
  %v25 = func.call @"emit-const"(%v23, %v24) : (i64, i64) -> i64
  llvm.store %v25, %v26 : i64, !llvm.ptr
  } else {
  %v27 = llvm.load %v4 : !llvm.ptr -> i64
  %v28 = arith.constant 0 : i64
  %v29 = arith.cmpi sge, %v27, %v28 : i64
  scf.if %v29 {
  %v30 = llvm.mlir.addressof @"env-slot" : !llvm.ptr
  %v31 = llvm.load %v4 : !llvm.ptr -> i64
  %v32 = llvm.getelementptr %v30[%v31] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v33 = llvm.load %v32 : !llvm.ptr -> i1
  scf.if %v33 {
  %v34 = llvm.mlir.addressof @"env-val" : !llvm.ptr
  %v35 = llvm.load %v4 : !llvm.ptr -> i64
  %v36 = llvm.getelementptr %v34[%v35] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = llvm.mlir.addressof @"env-type" : !llvm.ptr
  %v39 = llvm.load %v4 : !llvm.ptr -> i64
  %v40 = llvm.getelementptr %v38[%v39] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  %v42 = func.call @"emit-load"(%v37, %v41) : (i64, i64) -> i64
  llvm.store %v42, %v43 : i64, !llvm.ptr
  } else {
  %v44 = llvm.mlir.addressof @"env-val" : !llvm.ptr
  %v45 = llvm.load %v4 : !llvm.ptr -> i64
  %v46 = llvm.getelementptr %v44[%v45] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  llvm.store %v47, %v43 : i64, !llvm.ptr
  }
  %v48 = llvm.load %v43 : !llvm.ptr -> i64
  llvm.store %v48, %v49 : i64, !llvm.ptr
  } else {
  %v50 = llvm.load %v8 : !llvm.ptr -> i64
  %v51 = llvm.mlir.addressof @"g-var" : !llvm.ptr
  %v52 = llvm.load %v51 : !llvm.ptr -> i64
  %v53 = arith.cmpi eq, %v50, %v52 : i64
  scf.if %v53 {
  %v54 = llvm.load %v12 : !llvm.ptr -> i64
  %v55 = func.call @"emit-address"(%v2, %v54) : (i64, i64) -> i64
  %v56 = llvm.load %v12 : !llvm.ptr -> i64
  %v57 = func.call @"emit-load"(%v55, %v56) : (i64, i64) -> i64
  llvm.store %v57, %v58 : i64, !llvm.ptr
  } else {
  %v59 = llvm.load %v8 : !llvm.ptr -> i64
  %v60 = llvm.mlir.addressof @"g-static" : !llvm.ptr
  %v61 = llvm.load %v60 : !llvm.ptr -> i64
  %v62 = arith.cmpi eq, %v59, %v61 : i64
  scf.if %v62 {
  %v63 = llvm.load %v12 : !llvm.ptr -> i64
  %v64 = func.call @"emit-address"(%v2, %v63) : (i64, i64) -> i64
  llvm.store %v64, %v65 : i64, !llvm.ptr
  } else {
  %v66 = func.call @"line-of"(%v1) : (i64) -> i64
  %v67 = llvm.mlir.addressof @".str65" : !llvm.ptr
  func.call @"die-sym"(%v66, %v67, %v2) : (i64, !llvm.ptr, i64) -> ()
  %v68 = arith.constant 0 : i64
  llvm.store %v68, %v65 : i64, !llvm.ptr
  }
  %v69 = llvm.load %v65 : !llvm.ptr -> i64
  llvm.store %v69, %v58 : i64, !llvm.ptr
  }
  %v70 = llvm.load %v58 : !llvm.ptr -> i64
  llvm.store %v70, %v49 : i64, !llvm.ptr
  }
  %v71 = llvm.load %v49 : !llvm.ptr -> i64
  llvm.store %v71, %v26 : i64, !llvm.ptr
  }
  %v72 = llvm.load %v26 : !llvm.ptr -> i64
  llvm.store %v72, %v19 : i64, !llvm.ptr
  }
  %v73 = llvm.load %v19 : !llvm.ptr -> i64
  func.return %v73 : i64
}
func.func @"gen-do"(%v1: i64) -> i64 {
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
  %v8 = llvm.load %v2 : !llvm.ptr -> i64
  %v9 = func.call @"gen"(%v8) : (i64) -> i64
  llvm.store %v9, %v4 : i64, !llvm.ptr
  %v10 = llvm.load %v2 : !llvm.ptr -> i64
  %v11 = func.call @"next"(%v10) : (i64) -> i64
  llvm.store %v11, %v2 : i64, !llvm.ptr
  scf.yield
  }
  %v12 = llvm.load %v4 : !llvm.ptr -> i64
  func.return %v12 : i64
}
func.func @"gen-let"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v32 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v35 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v44 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v57 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = func.call @"value"(%v2) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = func.call @"kind"(%v2) : (i64) -> i64
  %v9 = llvm.mlir.addressof @"k-arr" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = arith.cmpi ne, %v8, %v10 : i64
  llvm.store %v11, %v12 : i1, !llvm.ptr
  %v13 = arith.constant 1 : i1
  %v14 = arith.xori %v11, %v13 : i1
  scf.if %v14 {
  %v15 = llvm.load %v7 : !llvm.ptr -> i64
  %v16 = func.call @"chain-len"(%v15) : (i64) -> i64
  %v17 = arith.constant 2 : i64
  %v18 = arith.remsi %v16, %v17 : i64
  %v19 = arith.constant 0 : i64
  %v20 = arith.cmpi ne, %v18, %v19 : i64
  llvm.store %v20, %v12 : i1, !llvm.ptr
  }
  %v21 = llvm.load %v12 : !llvm.ptr -> i1
  scf.if %v21 {
  %v22 = func.call @"line-of"(%v1) : (i64) -> i64
  %v23 = llvm.mlir.addressof @".str66" : !llvm.ptr
  func.call @"die"(%v22, %v23) : (i64, !llvm.ptr) -> ()
  }
  scf.while : () -> () {
  %v24 = llvm.load %v7 : !llvm.ptr -> i64
  %v25 = arith.constant 0 : i64
  %v26 = arith.cmpi ne, %v24, %v25 : i64
  scf.condition(%v26)
  } do {
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  %v28 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect-name"(%v27, %v28) : (i64, i64) -> ()
  %v29 = llvm.load %v7 : !llvm.ptr -> i64
  %v30 = func.call @"next"(%v29) : (i64) -> i64
  %v31 = func.call @"gen"(%v30) : (i64) -> i64
  llvm.store %v31, %v32 : i64, !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = func.call @"type-of"(%v33) : (i64) -> i64
  llvm.store %v34, %v35 : i64, !llvm.ptr
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  %v37 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = arith.cmpi eq, %v36, %v38 : i64
  scf.if %v39 {
  %v40 = func.call @"line-of"(%v1) : (i64) -> i64
  %v41 = llvm.mlir.addressof @".str67" : !llvm.ptr
  func.call @"die"(%v40, %v41) : (i64, !llvm.ptr) -> ()
  }
  %v42 = llvm.load %v35 : !llvm.ptr -> i64
  %v43 = func.call @"new-slot"(%v42) : (i64) -> i64
  llvm.store %v43, %v44 : i64, !llvm.ptr
  %v45 = llvm.load %v32 : !llvm.ptr -> i64
  %v46 = llvm.load %v44 : !llvm.ptr -> i64
  func.call @"emit-store"(%v45, %v46) : (i64, i64) -> ()
  %v47 = llvm.load %v7 : !llvm.ptr -> i64
  %v48 = func.call @"value"(%v47) : (i64) -> i64
  %v49 = llvm.load %v44 : !llvm.ptr -> i64
  %v50 = llvm.load %v35 : !llvm.ptr -> i64
  %v51 = arith.constant 1 : i1
  func.call @"push-env"(%v48, %v49, %v50, %v51) : (i64, i64, i64, i1) -> ()
  %v52 = llvm.load %v7 : !llvm.ptr -> i64
  %v53 = func.call @"next"(%v52) : (i64) -> i64
  %v54 = func.call @"next"(%v53) : (i64) -> i64
  llvm.store %v54, %v7 : i64, !llvm.ptr
  scf.yield
  }
  %v55 = func.call @"next"(%v2) : (i64) -> i64
  %v56 = func.call @"gen"(%v55) : (i64) -> i64
  llvm.store %v56, %v57 : i64, !llvm.ptr
  %v58 = llvm.load %v5 : !llvm.ptr -> i64
  %v59 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  llvm.store %v58, %v59 : i64, !llvm.ptr
  %v60 = llvm.load %v57 : !llvm.ptr -> i64
  func.return %v60 : i64
}
func.func @"gen-cond"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v28 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v30 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v43 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v61 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = arith.constant 0 : i64
  %v4 = arith.cmpi eq, %v2, %v3 : i64
  llvm.store %v4, %v5 : i1, !llvm.ptr
  %v6 = arith.constant 1 : i1
  %v7 = arith.xori %v4, %v6 : i1
  scf.if %v7 {
  %v8 = func.call @"chain-len"(%v2) : (i64) -> i64
  %v9 = arith.constant 2 : i64
  %v10 = arith.cmpi eq, %v8, %v9 : i64
  llvm.store %v10, %v5 : i1, !llvm.ptr
  }
  %v11 = llvm.load %v5 : !llvm.ptr -> i1
  scf.if %v11 {
  %v12 = func.call @"line-of"(%v1) : (i64) -> i64
  %v13 = llvm.mlir.addressof @".str68" : !llvm.ptr
  func.call @"die"(%v12, %v13) : (i64, !llvm.ptr) -> ()
  }
  %v14 = func.call @"next"(%v2) : (i64) -> i64
  %v15 = arith.constant 0 : i64
  %v16 = arith.cmpi eq, %v14, %v15 : i64
  scf.if %v16 {
  %v17 = func.call @"gen"(%v2) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  } else {
  %v19 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v20 = llvm.load %v19 : !llvm.ptr -> i64
  %v21 = func.call @"line-of"(%v1) : (i64) -> i64
  %v22 = func.call @"gen-as"(%v2, %v20, %v21) : (i64, i64, i64) -> i64
  func.call @"emit-if"(%v22) : (i64) -> ()
  %v23 = func.call @"next"(%v2) : (i64) -> i64
  %v24 = func.call @"gen"(%v23) : (i64) -> i64
  llvm.store %v24, %v25 : i64, !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = func.call @"type-of"(%v26) : (i64) -> i64
  llvm.store %v27, %v28 : i64, !llvm.ptr
  %v29 = arith.constant 0 : i64
  llvm.store %v29, %v30 : i64, !llvm.ptr
  %v31 = llvm.load %v28 : !llvm.ptr -> i64
  %v32 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v33 = llvm.load %v32 : !llvm.ptr -> i64
  %v34 = arith.cmpi ne, %v31, %v33 : i64
  scf.if %v34 {
  %v35 = llvm.load %v28 : !llvm.ptr -> i64
  %v36 = func.call @"new-slot"(%v35) : (i64) -> i64
  llvm.store %v36, %v30 : i64, !llvm.ptr
  %v37 = llvm.load %v25 : !llvm.ptr -> i64
  %v38 = llvm.load %v30 : !llvm.ptr -> i64
  func.call @"emit-store"(%v37, %v38) : (i64, i64) -> ()
  }
  %v39 = llvm.mlir.addressof @".str69" : !llvm.ptr
  func.call @"emit"(%v39) : (!llvm.ptr) -> ()
  %v40 = func.call @"next"(%v2) : (i64) -> i64
  %v41 = func.call @"next"(%v40) : (i64) -> i64
  %v42 = func.call @"gen-cond"(%v1, %v41) : (i64, i64) -> i64
  llvm.store %v42, %v43 : i64, !llvm.ptr
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = llvm.load %v28 : !llvm.ptr -> i64
  %v46 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v44, %v45, %v46) : (i64, i64, i64) -> ()
  %v47 = llvm.load %v28 : !llvm.ptr -> i64
  %v48 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v49 = llvm.load %v48 : !llvm.ptr -> i64
  %v50 = arith.cmpi ne, %v47, %v49 : i64
  scf.if %v50 {
  %v51 = llvm.load %v43 : !llvm.ptr -> i64
  %v52 = llvm.load %v30 : !llvm.ptr -> i64
  func.call @"emit-store"(%v51, %v52) : (i64, i64) -> ()
  }
  %v53 = llvm.mlir.addressof @".str70" : !llvm.ptr
  func.call @"emit"(%v53) : (!llvm.ptr) -> ()
  %v54 = llvm.load %v28 : !llvm.ptr -> i64
  %v55 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v56 = llvm.load %v55 : !llvm.ptr -> i64
  %v57 = arith.cmpi ne, %v54, %v56 : i64
  scf.if %v57 {
  %v58 = llvm.load %v30 : !llvm.ptr -> i64
  %v59 = llvm.load %v28 : !llvm.ptr -> i64
  %v60 = func.call @"emit-load"(%v58, %v59) : (i64, i64) -> i64
  llvm.store %v60, %v61 : i64, !llvm.ptr
  } else {
  %v62 = arith.constant 0 : i64
  llvm.store %v62, %v61 : i64, !llvm.ptr
  }
  %v63 = llvm.load %v61 : !llvm.ptr -> i64
  llvm.store %v63, %v18 : i64, !llvm.ptr
  }
  %v64 = llvm.load %v18 : !llvm.ptr -> i64
  func.return %v64 : i64
}
func.func @"gen-when"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = func.call @"line-of"(%v1) : (i64) -> i64
  %v6 = func.call @"gen-as"(%v2, %v4, %v5) : (i64, i64, i64) -> i64
  func.call @"emit-if"(%v6) : (i64) -> ()
  %v7 = func.call @"next"(%v2) : (i64) -> i64
  %v8 = func.call @"gen"(%v7) : (i64) -> i64
  %v9 = llvm.mlir.addressof @".str71" : !llvm.ptr
  func.call @"emit"(%v9) : (!llvm.ptr) -> ()
  %v10 = arith.constant 0 : i64
  func.return %v10 : i64
}
func.func @"gen-while"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = llvm.mlir.addressof @".str72" : !llvm.ptr
  func.call @"emit"(%v3) : (!llvm.ptr) -> ()
  %v4 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"line-of"(%v1) : (i64) -> i64
  %v7 = func.call @"gen-as"(%v2, %v5, %v6) : (i64, i64, i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @".str73" : !llvm.ptr
  func.call @"emit"(%v9) : (!llvm.ptr) -> ()
  %v10 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"emit-val"(%v10) : (i64) -> ()
  %v11 = llvm.mlir.addressof @".str74" : !llvm.ptr
  func.call @"emit"(%v11) : (!llvm.ptr) -> ()
  %v12 = func.call @"next"(%v2) : (i64) -> i64
  %v13 = func.call @"gen"(%v12) : (i64) -> i64
  %v14 = llvm.mlir.addressof @".str75" : !llvm.ptr
  func.call @"emit"(%v14) : (!llvm.ptr) -> ()
  %v15 = arith.constant 0 : i64
  func.return %v15 : i64
}
func.func @"gen-and-or"(%v1: i64, %v2: i64, %v3: i1) -> i64 {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v12 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"line-of"(%v1) : (i64) -> i64
  %v7 = func.call @"gen-as"(%v2, %v5, %v6) : (i64, i64, i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  %v11 = func.call @"new-slot"(%v10) : (i64) -> i64
  llvm.store %v11, %v12 : i64, !llvm.ptr
  %v13 = llvm.load %v8 : !llvm.ptr -> i64
  %v14 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"emit-store"(%v13, %v14) : (i64, i64) -> ()
  scf.if %v3 {
  %v15 = llvm.load %v8 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  } else {
  %v17 = llvm.load %v8 : !llvm.ptr -> i64
  %v18 = func.call @"emit-not"(%v17) : (i64) -> i64
  llvm.store %v18, %v16 : i64, !llvm.ptr
  }
  %v19 = llvm.load %v16 : !llvm.ptr -> i64
  func.call @"emit-if"(%v19) : (i64) -> ()
  %v20 = func.call @"next"(%v2) : (i64) -> i64
  %v21 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = func.call @"line-of"(%v1) : (i64) -> i64
  %v24 = func.call @"gen-as"(%v20, %v22, %v23) : (i64, i64, i64) -> i64
  %v25 = llvm.load %v12 : !llvm.ptr -> i64
  func.call @"emit-store"(%v24, %v25) : (i64, i64) -> ()
  %v26 = llvm.mlir.addressof @".str76" : !llvm.ptr
  func.call @"emit"(%v26) : (!llvm.ptr) -> ()
  %v27 = llvm.load %v12 : !llvm.ptr -> i64
  %v28 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = func.call @"emit-load"(%v27, %v29) : (i64, i64) -> i64
  func.return %v30 : i64
}
func.func @"gen-set"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v8 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v16 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v3 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect-name"(%v2, %v3) : (i64, i64) -> ()
  %v4 = func.call @"next"(%v2) : (i64) -> i64
  %v5 = func.call @"gen"(%v4) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = func.call @"value"(%v2) : (i64) -> i64
  llvm.store %v7, %v8 : i64, !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"lookup"(%v9) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"sym-type" : !llvm.ptr
  %v13 = llvm.load %v8 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v15 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v15, %v16 : i64, !llvm.ptr
  %v17 = llvm.load %v11 : !llvm.ptr -> i64
  %v18 = arith.constant 0 : i64
  %v19 = arith.cmpi sge, %v17, %v18 : i64
  llvm.store %v19, %v20 : i1, !llvm.ptr
  scf.if %v19 {
  %v21 = llvm.mlir.addressof @"env-slot" : !llvm.ptr
  %v22 = llvm.load %v11 : !llvm.ptr -> i64
  %v23 = llvm.getelementptr %v21[%v22] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v24 = llvm.load %v23 : !llvm.ptr -> i1
  llvm.store %v24, %v20 : i1, !llvm.ptr
  }
  %v25 = llvm.load %v20 : !llvm.ptr -> i1
  scf.if %v25 {
  %v26 = llvm.load %v6 : !llvm.ptr -> i64
  %v27 = llvm.mlir.addressof @"env-type" : !llvm.ptr
  %v28 = llvm.load %v11 : !llvm.ptr -> i64
  %v29 = llvm.getelementptr %v27[%v28] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v30 = llvm.load %v29 : !llvm.ptr -> i64
  %v31 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v26, %v30, %v31) : (i64, i64, i64) -> ()
  %v32 = llvm.load %v6 : !llvm.ptr -> i64
  %v33 = llvm.mlir.addressof @"env-val" : !llvm.ptr
  %v34 = llvm.load %v11 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v36 = llvm.load %v35 : !llvm.ptr -> i64
  func.call @"emit-store"(%v32, %v36) : (i64, i64) -> ()
  } else {
  %v37 = llvm.load %v11 : !llvm.ptr -> i64
  %v38 = arith.constant 0 : i64
  %v39 = arith.cmpi slt, %v37, %v38 : i64
  llvm.store %v39, %v40 : i1, !llvm.ptr
  scf.if %v39 {
  %v41 = llvm.mlir.addressof @"sym-kind" : !llvm.ptr
  %v42 = llvm.load %v8 : !llvm.ptr -> i64
  %v43 = llvm.getelementptr %v41[%v42] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v44 = llvm.load %v43 : !llvm.ptr -> i64
  %v45 = llvm.mlir.addressof @"g-var" : !llvm.ptr
  %v46 = llvm.load %v45 : !llvm.ptr -> i64
  %v47 = arith.cmpi eq, %v44, %v46 : i64
  llvm.store %v47, %v40 : i1, !llvm.ptr
  }
  %v48 = llvm.load %v40 : !llvm.ptr -> i1
  scf.if %v48 {
  %v49 = llvm.load %v6 : !llvm.ptr -> i64
  %v50 = llvm.load %v16 : !llvm.ptr -> i64
  %v51 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v49, %v50, %v51) : (i64, i64, i64) -> ()
  %v52 = llvm.load %v6 : !llvm.ptr -> i64
  %v53 = llvm.load %v8 : !llvm.ptr -> i64
  %v54 = llvm.load %v16 : !llvm.ptr -> i64
  %v55 = func.call @"emit-address"(%v53, %v54) : (i64, i64) -> i64
  func.call @"emit-store"(%v52, %v55) : (i64, i64) -> ()
  } else {
  %v56 = func.call @"line-of"(%v1) : (i64) -> i64
  %v57 = llvm.mlir.addressof @".str77" : !llvm.ptr
  %v58 = llvm.load %v8 : !llvm.ptr -> i64
  func.call @"die-sym"(%v56, %v57, %v58) : (i64, !llvm.ptr, i64) -> ()
  }
  }
  %v59 = arith.constant 0 : i64
  func.return %v59 : i64
}
func.func @"gen-arith"(%v1: i64, %v2: i64, %v3: !llvm.ptr) -> i64 {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v4) : (i64, i64) -> ()
  %v5 = func.call @"gen"(%v2) : (i64) -> i64
  llvm.store %v5, %v6 : i64, !llvm.ptr
  %v7 = func.call @"next"(%v2) : (i64) -> i64
  %v8 = func.call @"gen"(%v7) : (i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = llvm.load %v6 : !llvm.ptr -> i64
  %v11 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v10, %v12, %v13) : (i64, i64, i64) -> ()
  %v14 = llvm.load %v9 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v14, %v16, %v17) : (i64, i64, i64) -> ()
  %v18 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @".str78" : !llvm.ptr
  %v21 = llvm.load %v6 : !llvm.ptr -> i64
  %v22 = llvm.load %v9 : !llvm.ptr -> i64
  %v23 = func.call @"emit-binary"(%v19, %v3, %v20, %v21, %v22) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.return %v23 : i64
}
func.func @"gen-compare"(%v1: i64, %v2: i64, %v3: !llvm.ptr, %v4: i1) -> i64 {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v13 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v36 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x !llvm.ptr : (i64) -> !llvm.ptr
  %v5 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v5) : (i64, i64) -> ()
  %v6 = func.call @"gen"(%v2) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = func.call @"next"(%v2) : (i64) -> i64
  %v9 = func.call @"gen"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v7 : !llvm.ptr -> i64
  %v12 = func.call @"type-of"(%v11) : (i64) -> i64
  llvm.store %v12, %v13 : i64, !llvm.ptr
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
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
  %v25 = func.call @"line-of"(%v1) : (i64) -> i64
  %v26 = llvm.mlir.addressof @".str79" : !llvm.ptr
  %v27 = llvm.load %v13 : !llvm.ptr -> i64
  func.call @"die-type"(%v25, %v26, %v27) : (i64, !llvm.ptr, i64) -> ()
  }
  %v28 = llvm.load %v10 : !llvm.ptr -> i64
  %v29 = llvm.load %v13 : !llvm.ptr -> i64
  %v30 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v28, %v29, %v30) : (i64, i64, i64) -> ()
  %v31 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v32 = llvm.load %v31 : !llvm.ptr -> i64
  %v33 = arith.constant 1 : i1
  %v34 = arith.xori %v4, %v33 : i1
  scf.if %v34 {
  %v35 = llvm.mlir.addressof @".str80" : !llvm.ptr
  llvm.store %v35, %v36 : !llvm.ptr, !llvm.ptr
  } else {
  %v37 = llvm.load %v13 : !llvm.ptr -> i64
  %v38 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  %v40 = arith.cmpi eq, %v37, %v39 : i64
  scf.if %v40 {
  %v41 = llvm.mlir.addressof @".str81" : !llvm.ptr
  llvm.store %v41, %v42 : !llvm.ptr, !llvm.ptr
  } else {
  %v43 = llvm.mlir.addressof @".str82" : !llvm.ptr
  llvm.store %v43, %v42 : !llvm.ptr, !llvm.ptr
  }
  %v44 = llvm.load %v42 : !llvm.ptr -> !llvm.ptr
  llvm.store %v44, %v36 : !llvm.ptr, !llvm.ptr
  }
  %v45 = llvm.load %v36 : !llvm.ptr -> !llvm.ptr
  %v46 = llvm.load %v7 : !llvm.ptr -> i64
  %v47 = llvm.load %v10 : !llvm.ptr -> i64
  %v48 = func.call @"emit-binary"(%v32, %v45, %v3, %v46, %v47) : (i64, !llvm.ptr, !llvm.ptr, i64, i64) -> i64
  func.return %v48 : i64
}
func.func @"gen-convert"(%v1: i64, %v2: i64, %v3: i64, %v4: i64, %v5: !llvm.ptr) -> i64 {
  %one = arith.constant 1 : i64
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v6 = arith.constant 1 : i64
  func.call @"arity"(%v1, %v6) : (i64, i64) -> ()
  %v7 = func.call @"line-of"(%v1) : (i64) -> i64
  %v8 = func.call @"gen-as"(%v2, %v3, %v7) : (i64, i64, i64) -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  %v10 = func.call @"fresh"(%v4) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  %v12 = llvm.load %v9 : !llvm.ptr -> i64
  func.call @"emit-val"(%v12) : (i64) -> ()
  %v13 = llvm.mlir.addressof @".str83" : !llvm.ptr
  func.call @"emit"(%v13) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v3) : (i64) -> ()
  %v14 = llvm.mlir.addressof @".str84" : !llvm.ptr
  func.call @"emit"(%v14) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v4) : (i64) -> ()
  %v15 = arith.constant 10 : i8
  func.call @"put"(%v15) : (i8) -> ()
  %v16 = llvm.load %v11 : !llvm.ptr -> i64
  func.return %v16 : i64
}
func.func @"gen-offset"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"gen"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"next"(%v2) : (i64) -> i64
  %v6 = func.call @"gen"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = func.call @"type-of"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.load %v10 : !llvm.ptr -> i64
  %v12 = arith.constant 4 : i64
  %v13 = arith.cmpi slt, %v11, %v12 : i64
  scf.if %v13 {
  %v14 = func.call @"line-of"(%v1) : (i64) -> i64
  %v15 = llvm.mlir.addressof @".str85" : !llvm.ptr
  %v16 = llvm.load %v10 : !llvm.ptr -> i64
  func.call @"die-type"(%v14, %v15, %v16) : (i64, !llvm.ptr, i64) -> ()
  }
  %v17 = llvm.load %v7 : !llvm.ptr -> i64
  %v18 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v17, %v19, %v20) : (i64, i64, i64) -> ()
  %v21 = llvm.load %v10 : !llvm.ptr -> i64
  %v22 = func.call @"fresh"(%v21) : (i64) -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.mlir.addressof @".str86" : !llvm.ptr
  func.call @"emit"(%v24) : (!llvm.ptr) -> ()
  %v25 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"emit-val"(%v25) : (i64) -> ()
  %v26 = arith.constant 91 : i8
  func.call @"put"(%v26) : (i8) -> ()
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"emit-val"(%v27) : (i64) -> ()
  %v28 = llvm.mlir.addressof @".str87" : !llvm.ptr
  func.call @"emit"(%v28) : (!llvm.ptr) -> ()
  %v29 = llvm.load %v10 : !llvm.ptr -> i64
  %v30 = arith.constant 4 : i64
  %v31 = arith.subi %v29, %v30 : i64
  func.call @"emit-type"(%v31) : (i64) -> ()
  %v32 = arith.constant 10 : i8
  func.call @"put"(%v32) : (i8) -> ()
  %v33 = llvm.load %v23 : !llvm.ptr -> i64
  func.return %v33 : i64
}
func.func @"gen-pointer-get"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"gen-offset"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.load %v4 : !llvm.ptr -> i64
  %v7 = func.call @"type-of"(%v6) : (i64) -> i64
  %v8 = arith.constant 4 : i64
  %v9 = arith.subi %v7, %v8 : i64
  %v10 = func.call @"emit-load"(%v5, %v9) : (i64, i64) -> i64
  func.return %v10 : i64
}
func.func @"gen-pointer-set"(%v1: i64, %v2: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"gen-offset"(%v1, %v2) : (i64, i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = func.call @"next"(%v2) : (i64) -> i64
  %v6 = func.call @"next"(%v5) : (i64) -> i64
  %v7 = llvm.load %v4 : !llvm.ptr -> i64
  %v8 = func.call @"type-of"(%v7) : (i64) -> i64
  %v9 = arith.constant 4 : i64
  %v10 = arith.subi %v8, %v9 : i64
  %v11 = func.call @"line-of"(%v1) : (i64) -> i64
  %v12 = func.call @"gen-as"(%v6, %v10, %v11) : (i64, i64, i64) -> i64
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  func.call @"emit-store"(%v12, %v13) : (i64, i64) -> ()
  %v14 = arith.constant 0 : i64
  func.return %v14 : i64
}
func.func @"gen-call"(%v1: i64, %v2: i64, %v3: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v19 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v23 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v29 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v55 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @"sym-kind" : !llvm.ptr
  %v5 = llvm.getelementptr %v4[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = llvm.mlir.addressof @"g-fn" : !llvm.ptr
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.cmpi ne, %v6, %v8 : i64
  scf.if %v9 {
  %v10 = func.call @"line-of"(%v1) : (i64) -> i64
  %v11 = llvm.mlir.addressof @".str88" : !llvm.ptr
  func.call @"die-sym"(%v10, %v11, %v2) : (i64, !llvm.ptr, i64) -> ()
  }
  %v12 = llvm.mlir.addressof @"sym-params" : !llvm.ptr
  %v13 = llvm.getelementptr %v12[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  %v15 = func.call @"chain-len"(%v14) : (i64) -> i64
  func.call @"arity"(%v1, %v15) : (i64, i64) -> ()
  %v16 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  llvm.store %v3, %v19 : i64, !llvm.ptr
  %v20 = llvm.mlir.addressof @"sym-params" : !llvm.ptr
  %v21 = llvm.getelementptr %v20[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  llvm.store %v22, %v23 : i64, !llvm.ptr
  %v24 = llvm.mlir.addressof @"sym-type" : !llvm.ptr
  %v25 = llvm.getelementptr %v24[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  %v28 = arith.constant 0 : i64
  llvm.store %v28, %v29 : i64, !llvm.ptr
  scf.while : () -> () {
  %v30 = llvm.load %v19 : !llvm.ptr -> i64
  %v31 = arith.constant 0 : i64
  %v32 = arith.cmpi ne, %v30, %v31 : i64
  scf.condition(%v32)
  } do {
  %v33 = arith.constant -1 : i64
  %v34 = llvm.load %v19 : !llvm.ptr -> i64
  %v35 = llvm.load %v23 : !llvm.ptr -> i64
  %v36 = func.call @"parse-type"(%v35) : (i64) -> i64
  %v37 = func.call @"line-of"(%v1) : (i64) -> i64
  %v38 = func.call @"gen-as"(%v34, %v36, %v37) : (i64, i64, i64) -> i64
  %v39 = arith.constant 0 : i64
  %v40 = arith.constant 0 : i1
  func.call @"push-env"(%v33, %v38, %v39, %v40) : (i64, i64, i64, i1) -> ()
  %v41 = llvm.load %v19 : !llvm.ptr -> i64
  %v42 = func.call @"next"(%v41) : (i64) -> i64
  llvm.store %v42, %v19 : i64, !llvm.ptr
  %v43 = llvm.load %v23 : !llvm.ptr -> i64
  %v44 = func.call @"next"(%v43) : (i64) -> i64
  llvm.store %v44, %v23 : i64, !llvm.ptr
  scf.yield
  }
  %v45 = llvm.load %v27 : !llvm.ptr -> i64
  %v46 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  %v48 = arith.cmpi eq, %v45, %v47 : i64
  scf.if %v48 {
  %v49 = llvm.mlir.addressof @".str89" : !llvm.ptr
  func.call @"emit"(%v49) : (!llvm.ptr) -> ()
  } else {
  %v50 = llvm.load %v27 : !llvm.ptr -> i64
  %v51 = func.call @"fresh"(%v50) : (i64) -> i64
  llvm.store %v51, %v29 : i64, !llvm.ptr
  }
  %v52 = llvm.mlir.addressof @".str90" : !llvm.ptr
  func.call @"emit"(%v52) : (!llvm.ptr) -> ()
  func.call @"emit-link"(%v2) : (i64) -> ()
  %v53 = arith.constant 40 : i8
  func.call @"put"(%v53) : (i8) -> ()
  %v54 = llvm.load %v18 : !llvm.ptr -> i64
  llvm.store %v54, %v55 : i64, !llvm.ptr
  scf.while : () -> () {
  %v56 = llvm.load %v55 : !llvm.ptr -> i64
  %v57 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  %v58 = llvm.load %v57 : !llvm.ptr -> i64
  %v59 = arith.cmpi slt, %v56, %v58 : i64
  scf.condition(%v59)
  } do {
  %v60 = llvm.load %v55 : !llvm.ptr -> i64
  %v61 = llvm.load %v18 : !llvm.ptr -> i64
  %v62 = arith.cmpi sgt, %v60, %v61 : i64
  scf.if %v62 {
  %v63 = llvm.mlir.addressof @".str91" : !llvm.ptr
  func.call @"emit"(%v63) : (!llvm.ptr) -> ()
  }
  %v64 = llvm.mlir.addressof @"env-val" : !llvm.ptr
  %v65 = llvm.load %v55 : !llvm.ptr -> i64
  %v66 = llvm.getelementptr %v64[%v65] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v67 = llvm.load %v66 : !llvm.ptr -> i64
  func.call @"emit-val"(%v67) : (i64) -> ()
  %v68 = llvm.load %v55 : !llvm.ptr -> i64
  %v69 = arith.constant 1 : i64
  %v70 = arith.addi %v68, %v69 : i64
  llvm.store %v70, %v55 : i64, !llvm.ptr
  scf.yield
  }
  %v71 = llvm.load %v18 : !llvm.ptr -> i64
  %v72 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  llvm.store %v71, %v72 : i64, !llvm.ptr
  %v73 = llvm.mlir.addressof @".str92" : !llvm.ptr
  func.call @"emit"(%v73) : (!llvm.ptr) -> ()
  %v74 = llvm.mlir.addressof @"sym-params" : !llvm.ptr
  %v75 = llvm.getelementptr %v74[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v76 = llvm.load %v75 : !llvm.ptr -> i64
  func.call @"emit-type-chain"(%v76) : (i64) -> ()
  %v77 = llvm.mlir.addressof @".str93" : !llvm.ptr
  func.call @"emit"(%v77) : (!llvm.ptr) -> ()
  %v78 = llvm.load %v27 : !llvm.ptr -> i64
  func.call @"emit-type"(%v78) : (i64) -> ()
  %v79 = arith.constant 10 : i8
  func.call @"put"(%v79) : (i8) -> ()
  %v80 = llvm.load %v29 : !llvm.ptr -> i64
  func.return %v80 : i64
}
func.func @"gen-list"(%v1: i64) -> i64 {
  %one = arith.constant 1 : i64
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v20 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v47 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v54 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v61 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v69 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v77 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v88 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v95 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v102 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v109 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v116 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v123 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v131 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v139 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v147 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v155 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v163 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v171 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v182 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v193 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v200 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v207 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v214 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"value"(%v1) : (i64) -> i64
  %v3 = func.call @"kind"(%v2) : (i64) -> i64
  %v4 = llvm.mlir.addressof @"k-sym" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi ne, %v3, %v5 : i64
  scf.if %v6 {
  %v7 = func.call @"line-of"(%v1) : (i64) -> i64
  %v8 = llvm.mlir.addressof @".str94" : !llvm.ptr
  func.call @"die"(%v7, %v8) : (i64, !llvm.ptr) -> ()
  }
  %v9 = func.call @"value"(%v1) : (i64) -> i64
  %v10 = func.call @"value"(%v9) : (i64) -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = func.call @"value"(%v1) : (i64) -> i64
  %v13 = func.call @"next"(%v12) : (i64) -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.load %v11 : !llvm.ptr -> i64
  %v16 = llvm.mlir.addressof @".str95" : !llvm.ptr
  %v17 = func.call @"sym-is"(%v15, %v16) : (i64, !llvm.ptr) -> i1
  scf.if %v17 {
  %v18 = llvm.load %v14 : !llvm.ptr -> i64
  %v19 = func.call @"gen-do"(%v18) : (i64) -> i64
  llvm.store %v19, %v20 : i64, !llvm.ptr
  } else {
  %v21 = llvm.load %v11 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @".str96" : !llvm.ptr
  %v23 = func.call @"sym-is"(%v21, %v22) : (i64, !llvm.ptr) -> i1
  scf.if %v23 {
  %v24 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v24) : (i64, i64) -> ()
  %v25 = llvm.load %v14 : !llvm.ptr -> i64
  %v26 = func.call @"gen-let"(%v1, %v25) : (i64, i64) -> i64
  llvm.store %v26, %v27 : i64, !llvm.ptr
  } else {
  %v28 = llvm.load %v11 : !llvm.ptr -> i64
  %v29 = llvm.mlir.addressof @".str97" : !llvm.ptr
  %v30 = func.call @"sym-is"(%v28, %v29) : (i64, !llvm.ptr) -> i1
  scf.if %v30 {
  %v31 = arith.constant 3 : i64
  func.call @"arity"(%v1, %v31) : (i64, i64) -> ()
  %v32 = llvm.load %v14 : !llvm.ptr -> i64
  %v33 = func.call @"gen-cond"(%v1, %v32) : (i64, i64) -> i64
  llvm.store %v33, %v34 : i64, !llvm.ptr
  } else {
  %v35 = llvm.load %v11 : !llvm.ptr -> i64
  %v36 = llvm.mlir.addressof @".str98" : !llvm.ptr
  %v37 = func.call @"sym-is"(%v35, %v36) : (i64, !llvm.ptr) -> i1
  scf.if %v37 {
  %v38 = llvm.load %v14 : !llvm.ptr -> i64
  %v39 = func.call @"gen-cond"(%v1, %v38) : (i64, i64) -> i64
  llvm.store %v39, %v40 : i64, !llvm.ptr
  } else {
  %v41 = llvm.load %v11 : !llvm.ptr -> i64
  %v42 = llvm.mlir.addressof @".str99" : !llvm.ptr
  %v43 = func.call @"sym-is"(%v41, %v42) : (i64, !llvm.ptr) -> i1
  scf.if %v43 {
  %v44 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v44) : (i64, i64) -> ()
  %v45 = llvm.load %v14 : !llvm.ptr -> i64
  %v46 = func.call @"gen-when"(%v1, %v45) : (i64, i64) -> i64
  llvm.store %v46, %v47 : i64, !llvm.ptr
  } else {
  %v48 = llvm.load %v11 : !llvm.ptr -> i64
  %v49 = llvm.mlir.addressof @".str100" : !llvm.ptr
  %v50 = func.call @"sym-is"(%v48, %v49) : (i64, !llvm.ptr) -> i1
  scf.if %v50 {
  %v51 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v51) : (i64, i64) -> ()
  %v52 = llvm.load %v14 : !llvm.ptr -> i64
  %v53 = func.call @"gen-while"(%v1, %v52) : (i64, i64) -> i64
  llvm.store %v53, %v54 : i64, !llvm.ptr
  } else {
  %v55 = llvm.load %v11 : !llvm.ptr -> i64
  %v56 = llvm.mlir.addressof @".str101" : !llvm.ptr
  %v57 = func.call @"sym-is"(%v55, %v56) : (i64, !llvm.ptr) -> i1
  scf.if %v57 {
  %v58 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v58) : (i64, i64) -> ()
  %v59 = llvm.load %v14 : !llvm.ptr -> i64
  %v60 = func.call @"gen-set"(%v1, %v59) : (i64, i64) -> i64
  llvm.store %v60, %v61 : i64, !llvm.ptr
  } else {
  %v62 = llvm.load %v11 : !llvm.ptr -> i64
  %v63 = llvm.mlir.addressof @".str102" : !llvm.ptr
  %v64 = func.call @"sym-is"(%v62, %v63) : (i64, !llvm.ptr) -> i1
  scf.if %v64 {
  %v65 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v65) : (i64, i64) -> ()
  %v66 = llvm.load %v14 : !llvm.ptr -> i64
  %v67 = arith.constant 1 : i1
  %v68 = func.call @"gen-and-or"(%v1, %v66, %v67) : (i64, i64, i1) -> i64
  llvm.store %v68, %v69 : i64, !llvm.ptr
  } else {
  %v70 = llvm.load %v11 : !llvm.ptr -> i64
  %v71 = llvm.mlir.addressof @".str103" : !llvm.ptr
  %v72 = func.call @"sym-is"(%v70, %v71) : (i64, !llvm.ptr) -> i1
  scf.if %v72 {
  %v73 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v73) : (i64, i64) -> ()
  %v74 = llvm.load %v14 : !llvm.ptr -> i64
  %v75 = arith.constant 0 : i1
  %v76 = func.call @"gen-and-or"(%v1, %v74, %v75) : (i64, i64, i1) -> i64
  llvm.store %v76, %v77 : i64, !llvm.ptr
  } else {
  %v78 = llvm.load %v11 : !llvm.ptr -> i64
  %v79 = llvm.mlir.addressof @".str104" : !llvm.ptr
  %v80 = func.call @"sym-is"(%v78, %v79) : (i64, !llvm.ptr) -> i1
  scf.if %v80 {
  %v81 = arith.constant 1 : i64
  func.call @"arity"(%v1, %v81) : (i64, i64) -> ()
  %v82 = llvm.load %v14 : !llvm.ptr -> i64
  %v83 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v84 = llvm.load %v83 : !llvm.ptr -> i64
  %v85 = func.call @"line-of"(%v1) : (i64) -> i64
  %v86 = func.call @"gen-as"(%v82, %v84, %v85) : (i64, i64, i64) -> i64
  %v87 = func.call @"emit-not"(%v86) : (i64) -> i64
  llvm.store %v87, %v88 : i64, !llvm.ptr
  } else {
  %v89 = llvm.load %v11 : !llvm.ptr -> i64
  %v90 = llvm.mlir.addressof @".str105" : !llvm.ptr
  %v91 = func.call @"sym-is"(%v89, %v90) : (i64, !llvm.ptr) -> i1
  scf.if %v91 {
  %v92 = llvm.load %v14 : !llvm.ptr -> i64
  %v93 = llvm.mlir.addressof @".str106" : !llvm.ptr
  %v94 = func.call @"gen-arith"(%v1, %v92, %v93) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v94, %v95 : i64, !llvm.ptr
  } else {
  %v96 = llvm.load %v11 : !llvm.ptr -> i64
  %v97 = llvm.mlir.addressof @".str107" : !llvm.ptr
  %v98 = func.call @"sym-is"(%v96, %v97) : (i64, !llvm.ptr) -> i1
  scf.if %v98 {
  %v99 = llvm.load %v14 : !llvm.ptr -> i64
  %v100 = llvm.mlir.addressof @".str108" : !llvm.ptr
  %v101 = func.call @"gen-arith"(%v1, %v99, %v100) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v101, %v102 : i64, !llvm.ptr
  } else {
  %v103 = llvm.load %v11 : !llvm.ptr -> i64
  %v104 = llvm.mlir.addressof @".str109" : !llvm.ptr
  %v105 = func.call @"sym-is"(%v103, %v104) : (i64, !llvm.ptr) -> i1
  scf.if %v105 {
  %v106 = llvm.load %v14 : !llvm.ptr -> i64
  %v107 = llvm.mlir.addressof @".str110" : !llvm.ptr
  %v108 = func.call @"gen-arith"(%v1, %v106, %v107) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v108, %v109 : i64, !llvm.ptr
  } else {
  %v110 = llvm.load %v11 : !llvm.ptr -> i64
  %v111 = llvm.mlir.addressof @".str111" : !llvm.ptr
  %v112 = func.call @"sym-is"(%v110, %v111) : (i64, !llvm.ptr) -> i1
  scf.if %v112 {
  %v113 = llvm.load %v14 : !llvm.ptr -> i64
  %v114 = llvm.mlir.addressof @".str112" : !llvm.ptr
  %v115 = func.call @"gen-arith"(%v1, %v113, %v114) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v115, %v116 : i64, !llvm.ptr
  } else {
  %v117 = llvm.load %v11 : !llvm.ptr -> i64
  %v118 = llvm.mlir.addressof @".str113" : !llvm.ptr
  %v119 = func.call @"sym-is"(%v117, %v118) : (i64, !llvm.ptr) -> i1
  scf.if %v119 {
  %v120 = llvm.load %v14 : !llvm.ptr -> i64
  %v121 = llvm.mlir.addressof @".str114" : !llvm.ptr
  %v122 = func.call @"gen-arith"(%v1, %v120, %v121) : (i64, i64, !llvm.ptr) -> i64
  llvm.store %v122, %v123 : i64, !llvm.ptr
  } else {
  %v124 = llvm.load %v11 : !llvm.ptr -> i64
  %v125 = llvm.mlir.addressof @".str115" : !llvm.ptr
  %v126 = func.call @"sym-is"(%v124, %v125) : (i64, !llvm.ptr) -> i1
  scf.if %v126 {
  %v127 = llvm.load %v14 : !llvm.ptr -> i64
  %v128 = llvm.mlir.addressof @".str116" : !llvm.ptr
  %v129 = arith.constant 0 : i1
  %v130 = func.call @"gen-compare"(%v1, %v127, %v128, %v129) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v130, %v131 : i64, !llvm.ptr
  } else {
  %v132 = llvm.load %v11 : !llvm.ptr -> i64
  %v133 = llvm.mlir.addressof @".str117" : !llvm.ptr
  %v134 = func.call @"sym-is"(%v132, %v133) : (i64, !llvm.ptr) -> i1
  scf.if %v134 {
  %v135 = llvm.load %v14 : !llvm.ptr -> i64
  %v136 = llvm.mlir.addressof @".str118" : !llvm.ptr
  %v137 = arith.constant 0 : i1
  %v138 = func.call @"gen-compare"(%v1, %v135, %v136, %v137) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v138, %v139 : i64, !llvm.ptr
  } else {
  %v140 = llvm.load %v11 : !llvm.ptr -> i64
  %v141 = llvm.mlir.addressof @".str119" : !llvm.ptr
  %v142 = func.call @"sym-is"(%v140, %v141) : (i64, !llvm.ptr) -> i1
  scf.if %v142 {
  %v143 = llvm.load %v14 : !llvm.ptr -> i64
  %v144 = llvm.mlir.addressof @".str120" : !llvm.ptr
  %v145 = arith.constant 1 : i1
  %v146 = func.call @"gen-compare"(%v1, %v143, %v144, %v145) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v146, %v147 : i64, !llvm.ptr
  } else {
  %v148 = llvm.load %v11 : !llvm.ptr -> i64
  %v149 = llvm.mlir.addressof @".str121" : !llvm.ptr
  %v150 = func.call @"sym-is"(%v148, %v149) : (i64, !llvm.ptr) -> i1
  scf.if %v150 {
  %v151 = llvm.load %v14 : !llvm.ptr -> i64
  %v152 = llvm.mlir.addressof @".str122" : !llvm.ptr
  %v153 = arith.constant 1 : i1
  %v154 = func.call @"gen-compare"(%v1, %v151, %v152, %v153) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v154, %v155 : i64, !llvm.ptr
  } else {
  %v156 = llvm.load %v11 : !llvm.ptr -> i64
  %v157 = llvm.mlir.addressof @".str123" : !llvm.ptr
  %v158 = func.call @"sym-is"(%v156, %v157) : (i64, !llvm.ptr) -> i1
  scf.if %v158 {
  %v159 = llvm.load %v14 : !llvm.ptr -> i64
  %v160 = llvm.mlir.addressof @".str124" : !llvm.ptr
  %v161 = arith.constant 1 : i1
  %v162 = func.call @"gen-compare"(%v1, %v159, %v160, %v161) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v162, %v163 : i64, !llvm.ptr
  } else {
  %v164 = llvm.load %v11 : !llvm.ptr -> i64
  %v165 = llvm.mlir.addressof @".str125" : !llvm.ptr
  %v166 = func.call @"sym-is"(%v164, %v165) : (i64, !llvm.ptr) -> i1
  scf.if %v166 {
  %v167 = llvm.load %v14 : !llvm.ptr -> i64
  %v168 = llvm.mlir.addressof @".str126" : !llvm.ptr
  %v169 = arith.constant 1 : i1
  %v170 = func.call @"gen-compare"(%v1, %v167, %v168, %v169) : (i64, i64, !llvm.ptr, i1) -> i64
  llvm.store %v170, %v171 : i64, !llvm.ptr
  } else {
  %v172 = llvm.load %v11 : !llvm.ptr -> i64
  %v173 = llvm.mlir.addressof @".str127" : !llvm.ptr
  %v174 = func.call @"sym-is"(%v172, %v173) : (i64, !llvm.ptr) -> i1
  scf.if %v174 {
  %v175 = llvm.load %v14 : !llvm.ptr -> i64
  %v176 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v177 = llvm.load %v176 : !llvm.ptr -> i64
  %v178 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v179 = llvm.load %v178 : !llvm.ptr -> i64
  %v180 = llvm.mlir.addressof @".str128" : !llvm.ptr
  %v181 = func.call @"gen-convert"(%v1, %v175, %v177, %v179, %v180) : (i64, i64, i64, i64, !llvm.ptr) -> i64
  llvm.store %v181, %v182 : i64, !llvm.ptr
  } else {
  %v183 = llvm.load %v11 : !llvm.ptr -> i64
  %v184 = llvm.mlir.addressof @".str129" : !llvm.ptr
  %v185 = func.call @"sym-is"(%v183, %v184) : (i64, !llvm.ptr) -> i1
  scf.if %v185 {
  %v186 = llvm.load %v14 : !llvm.ptr -> i64
  %v187 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v188 = llvm.load %v187 : !llvm.ptr -> i64
  %v189 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v190 = llvm.load %v189 : !llvm.ptr -> i64
  %v191 = llvm.mlir.addressof @".str130" : !llvm.ptr
  %v192 = func.call @"gen-convert"(%v1, %v186, %v188, %v190, %v191) : (i64, i64, i64, i64, !llvm.ptr) -> i64
  llvm.store %v192, %v193 : i64, !llvm.ptr
  } else {
  %v194 = llvm.load %v11 : !llvm.ptr -> i64
  %v195 = llvm.mlir.addressof @".str131" : !llvm.ptr
  %v196 = func.call @"sym-is"(%v194, %v195) : (i64, !llvm.ptr) -> i1
  scf.if %v196 {
  %v197 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v197) : (i64, i64) -> ()
  %v198 = llvm.load %v14 : !llvm.ptr -> i64
  %v199 = func.call @"gen-offset"(%v1, %v198) : (i64, i64) -> i64
  llvm.store %v199, %v200 : i64, !llvm.ptr
  } else {
  %v201 = llvm.load %v11 : !llvm.ptr -> i64
  %v202 = llvm.mlir.addressof @".str132" : !llvm.ptr
  %v203 = func.call @"sym-is"(%v201, %v202) : (i64, !llvm.ptr) -> i1
  scf.if %v203 {
  %v204 = arith.constant 2 : i64
  func.call @"arity"(%v1, %v204) : (i64, i64) -> ()
  %v205 = llvm.load %v14 : !llvm.ptr -> i64
  %v206 = func.call @"gen-pointer-get"(%v1, %v205) : (i64, i64) -> i64
  llvm.store %v206, %v207 : i64, !llvm.ptr
  } else {
  %v208 = llvm.load %v11 : !llvm.ptr -> i64
  %v209 = llvm.mlir.addressof @".str133" : !llvm.ptr
  %v210 = func.call @"sym-is"(%v208, %v209) : (i64, !llvm.ptr) -> i1
  scf.if %v210 {
  %v211 = arith.constant 3 : i64
  func.call @"arity"(%v1, %v211) : (i64, i64) -> ()
  %v212 = llvm.load %v14 : !llvm.ptr -> i64
  %v213 = func.call @"gen-pointer-set"(%v1, %v212) : (i64, i64) -> i64
  llvm.store %v213, %v214 : i64, !llvm.ptr
  } else {
  %v215 = llvm.load %v11 : !llvm.ptr -> i64
  %v216 = llvm.load %v14 : !llvm.ptr -> i64
  %v217 = func.call @"gen-call"(%v1, %v215, %v216) : (i64, i64, i64) -> i64
  llvm.store %v217, %v214 : i64, !llvm.ptr
  }
  %v218 = llvm.load %v214 : !llvm.ptr -> i64
  llvm.store %v218, %v207 : i64, !llvm.ptr
  }
  %v219 = llvm.load %v207 : !llvm.ptr -> i64
  llvm.store %v219, %v200 : i64, !llvm.ptr
  }
  %v220 = llvm.load %v200 : !llvm.ptr -> i64
  llvm.store %v220, %v193 : i64, !llvm.ptr
  }
  %v221 = llvm.load %v193 : !llvm.ptr -> i64
  llvm.store %v221, %v182 : i64, !llvm.ptr
  }
  %v222 = llvm.load %v182 : !llvm.ptr -> i64
  llvm.store %v222, %v171 : i64, !llvm.ptr
  }
  %v223 = llvm.load %v171 : !llvm.ptr -> i64
  llvm.store %v223, %v163 : i64, !llvm.ptr
  }
  %v224 = llvm.load %v163 : !llvm.ptr -> i64
  llvm.store %v224, %v155 : i64, !llvm.ptr
  }
  %v225 = llvm.load %v155 : !llvm.ptr -> i64
  llvm.store %v225, %v147 : i64, !llvm.ptr
  }
  %v226 = llvm.load %v147 : !llvm.ptr -> i64
  llvm.store %v226, %v139 : i64, !llvm.ptr
  }
  %v227 = llvm.load %v139 : !llvm.ptr -> i64
  llvm.store %v227, %v131 : i64, !llvm.ptr
  }
  %v228 = llvm.load %v131 : !llvm.ptr -> i64
  llvm.store %v228, %v123 : i64, !llvm.ptr
  }
  %v229 = llvm.load %v123 : !llvm.ptr -> i64
  llvm.store %v229, %v116 : i64, !llvm.ptr
  }
  %v230 = llvm.load %v116 : !llvm.ptr -> i64
  llvm.store %v230, %v109 : i64, !llvm.ptr
  }
  %v231 = llvm.load %v109 : !llvm.ptr -> i64
  llvm.store %v231, %v102 : i64, !llvm.ptr
  }
  %v232 = llvm.load %v102 : !llvm.ptr -> i64
  llvm.store %v232, %v95 : i64, !llvm.ptr
  }
  %v233 = llvm.load %v95 : !llvm.ptr -> i64
  llvm.store %v233, %v88 : i64, !llvm.ptr
  }
  %v234 = llvm.load %v88 : !llvm.ptr -> i64
  llvm.store %v234, %v77 : i64, !llvm.ptr
  }
  %v235 = llvm.load %v77 : !llvm.ptr -> i64
  llvm.store %v235, %v69 : i64, !llvm.ptr
  }
  %v236 = llvm.load %v69 : !llvm.ptr -> i64
  llvm.store %v236, %v61 : i64, !llvm.ptr
  }
  %v237 = llvm.load %v61 : !llvm.ptr -> i64
  llvm.store %v237, %v54 : i64, !llvm.ptr
  }
  %v238 = llvm.load %v54 : !llvm.ptr -> i64
  llvm.store %v238, %v47 : i64, !llvm.ptr
  }
  %v239 = llvm.load %v47 : !llvm.ptr -> i64
  llvm.store %v239, %v40 : i64, !llvm.ptr
  }
  %v240 = llvm.load %v40 : !llvm.ptr -> i64
  llvm.store %v240, %v34 : i64, !llvm.ptr
  }
  %v241 = llvm.load %v34 : !llvm.ptr -> i64
  llvm.store %v241, %v27 : i64, !llvm.ptr
  }
  %v242 = llvm.load %v27 : !llvm.ptr -> i64
  llvm.store %v242, %v20 : i64, !llvm.ptr
  }
  %v243 = llvm.load %v20 : !llvm.ptr -> i64
  func.return %v243 : i64
}
func.func @"add-global"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () {
  %one = arith.constant 1 : i64
  %v5 = llvm.mlir.addressof @"sym-kind" : !llvm.ptr
  %v6 = llvm.getelementptr %v5[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v2, %v6 : i64, !llvm.ptr
  %v7 = llvm.mlir.addressof @"sym-type" : !llvm.ptr
  %v8 = llvm.getelementptr %v7[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v3, %v8 : i64, !llvm.ptr
  %v9 = llvm.mlir.addressof @"sym-line" : !llvm.ptr
  %v10 = llvm.getelementptr %v9[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v4, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"sym-defined" : !llvm.ptr
  %v12 = llvm.getelementptr %v11[%v1] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v13 = arith.constant 1 : i1
  llvm.store %v13, %v12 : i1, !llvm.ptr
  %v14 = llvm.mlir.addressof @"global-sym" : !llvm.ptr
  %v15 = llvm.mlir.addressof @"global-count" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v14[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  llvm.store %v1, %v17 : i64, !llvm.ptr
  %v18 = llvm.mlir.addressof @"global-count" : !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = arith.constant 1 : i64
  %v21 = arith.addi %v19, %v20 : i64
  %v22 = llvm.mlir.addressof @"global-count" : !llvm.ptr
  llvm.store %v21, %v22 : i64, !llvm.ptr
  func.return
}
func.func @"declare-var"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () {
  %one = arith.constant 1 : i64
  %v5 = llvm.mlir.addressof @"g-var" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"add-global"(%v2, %v6, %v3, %v7) : (i64, i64, i64, i64) -> ()
  %v8 = llvm.mlir.addressof @".str134" : !llvm.ptr
  func.call @"emit"(%v8) : (!llvm.ptr) -> ()
  func.call @"emit-link"(%v2) : (i64) -> ()
  %v9 = arith.constant 40 : i8
  func.call @"put"(%v9) : (i8) -> ()
  func.call @"emit-int"(%v4) : (i64) -> ()
  %v10 = llvm.mlir.addressof @".str135" : !llvm.ptr
  func.call @"emit"(%v10) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v3) : (i64) -> ()
  %v11 = llvm.mlir.addressof @".str136" : !llvm.ptr
  func.call @"emit"(%v11) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v3) : (i64) -> ()
  %v12 = arith.constant 10 : i8
  func.call @"put"(%v12) : (i8) -> ()
  func.return
}
func.func @"emit-array-type"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v3 = llvm.mlir.addressof @".str137" : !llvm.ptr
  func.call @"emit"(%v3) : (!llvm.ptr) -> ()
  func.call @"emit-int"(%v1) : (i64) -> ()
  %v4 = llvm.mlir.addressof @".str138" : !llvm.ptr
  func.call @"emit"(%v4) : (!llvm.ptr) -> ()
  func.call @"emit-type"(%v2) : (i64) -> ()
  %v5 = llvm.mlir.addressof @".str139" : !llvm.ptr
  func.call @"emit"(%v5) : (!llvm.ptr) -> ()
  func.return
}
func.func @"declare-static"(%v1: i64, %v2: i64, %v3: i64, %v4: i64) -> () {
  %one = arith.constant 1 : i64
  %v8 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v5 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v3, %v6 : i64
  llvm.store %v7, %v8 : i1, !llvm.ptr
  %v9 = arith.constant 1 : i1
  %v10 = arith.xori %v7, %v9 : i1
  scf.if %v10 {
  %v11 = arith.constant 0 : i64
  %v12 = arith.cmpi sle, %v4, %v11 : i64
  llvm.store %v12, %v8 : i1, !llvm.ptr
  }
  %v13 = llvm.load %v8 : !llvm.ptr -> i1
  scf.if %v13 {
  %v14 = func.call @"line-of"(%v1) : (i64) -> i64
  %v15 = llvm.mlir.addressof @".str140" : !llvm.ptr
  func.call @"die"(%v14, %v15) : (i64, !llvm.ptr) -> ()
  }
  %v16 = llvm.mlir.addressof @"g-static" : !llvm.ptr
  %v17 = llvm.load %v16 : !llvm.ptr -> i64
  %v18 = arith.constant 4 : i64
  %v19 = arith.addi %v3, %v18 : i64
  %v20 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"add-global"(%v2, %v17, %v19, %v20) : (i64, i64, i64, i64) -> ()
  %v21 = llvm.mlir.addressof @".str141" : !llvm.ptr
  func.call @"emit"(%v21) : (!llvm.ptr) -> ()
  func.call @"emit-link"(%v2) : (i64) -> ()
  %v22 = llvm.mlir.addressof @".str142" : !llvm.ptr
  func.call @"emit"(%v22) : (!llvm.ptr) -> ()
  func.call @"emit-array-type"(%v4, %v3) : (i64, i64) -> ()
  %v23 = llvm.mlir.addressof @".str143" : !llvm.ptr
  func.call @"emit"(%v23) : (!llvm.ptr) -> ()
  func.call @"emit-array-type"(%v4, %v3) : (i64, i64) -> ()
  %v24 = llvm.mlir.addressof @".str144" : !llvm.ptr
  func.call @"emit"(%v24) : (!llvm.ptr) -> ()
  func.call @"emit-array-type"(%v4, %v3) : (i64, i64) -> ()
  %v25 = llvm.mlir.addressof @".str145" : !llvm.ptr
  func.call @"emit"(%v25) : (!llvm.ptr) -> ()
  func.return
}
func.func @"declare-def"(%v1: i64, %v2: i64, %v3: i64) -> () {
  %one = arith.constant 1 : i64
  %v31 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v4 = func.call @"kind"(%v3) : (i64) -> i64
  %v5 = llvm.mlir.addressof @"k-int" : !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  %v7 = arith.cmpi eq, %v4, %v6 : i64
  scf.if %v7 {
  %v8 = llvm.mlir.addressof @"t-int" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = func.call @"value"(%v3) : (i64) -> i64
  func.call @"declare-var"(%v1, %v2, %v9, %v10) : (i64, i64, i64, i64) -> ()
  } else {
  %v11 = func.call @"kind"(%v3) : (i64) -> i64
  %v12 = llvm.mlir.addressof @"k-byte" : !llvm.ptr
  %v13 = llvm.load %v12 : !llvm.ptr -> i64
  %v14 = arith.cmpi eq, %v11, %v13 : i64
  scf.if %v14 {
  %v15 = llvm.mlir.addressof @"t-byte" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = func.call @"value"(%v3) : (i64) -> i64
  func.call @"declare-var"(%v1, %v2, %v16, %v17) : (i64, i64, i64, i64) -> ()
  } else {
  %v18 = llvm.mlir.addressof @".str146" : !llvm.ptr
  %v19 = func.call @"node-is"(%v3, %v18) : (i64, !llvm.ptr) -> i1
  scf.if %v19 {
  %v20 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.constant 1 : i64
  func.call @"declare-var"(%v1, %v2, %v21, %v22) : (i64, i64, i64, i64) -> ()
  } else {
  %v23 = llvm.mlir.addressof @".str147" : !llvm.ptr
  %v24 = func.call @"node-is"(%v3, %v23) : (i64, !llvm.ptr) -> i1
  scf.if %v24 {
  %v25 = llvm.mlir.addressof @"t-bool" : !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i64
  %v27 = arith.constant 0 : i64
  func.call @"declare-var"(%v1, %v2, %v26, %v27) : (i64, i64, i64, i64) -> ()
  } else {
  %v28 = llvm.mlir.addressof @".str148" : !llvm.ptr
  %v29 = arith.constant 3 : i64
  %v30 = func.call @"form-is"(%v3, %v28, %v29) : (i64, !llvm.ptr, i64) -> i1
  llvm.store %v30, %v31 : i1, !llvm.ptr
  scf.if %v30 {
  %v32 = func.call @"value"(%v3) : (i64) -> i64
  %v33 = func.call @"next"(%v32) : (i64) -> i64
  %v34 = func.call @"next"(%v33) : (i64) -> i64
  %v35 = func.call @"kind"(%v34) : (i64) -> i64
  %v36 = llvm.mlir.addressof @"k-int" : !llvm.ptr
  %v37 = llvm.load %v36 : !llvm.ptr -> i64
  %v38 = arith.cmpi eq, %v35, %v37 : i64
  llvm.store %v38, %v31 : i1, !llvm.ptr
  }
  %v39 = llvm.load %v31 : !llvm.ptr -> i1
  scf.if %v39 {
  %v40 = func.call @"value"(%v3) : (i64) -> i64
  %v41 = func.call @"next"(%v40) : (i64) -> i64
  %v42 = func.call @"parse-type"(%v41) : (i64) -> i64
  %v43 = func.call @"value"(%v3) : (i64) -> i64
  %v44 = func.call @"next"(%v43) : (i64) -> i64
  %v45 = func.call @"next"(%v44) : (i64) -> i64
  %v46 = func.call @"value"(%v45) : (i64) -> i64
  func.call @"declare-static"(%v1, %v2, %v42, %v46) : (i64, i64, i64, i64) -> ()
  } else {
  %v47 = func.call @"line-of"(%v1) : (i64) -> i64
  %v48 = llvm.mlir.addressof @".str149" : !llvm.ptr
  func.call @"die"(%v47, %v48) : (i64, !llvm.ptr) -> ()
  }
  }
  }
  }
  }
  func.return
}
func.func @"declare-fn"(%v1: i64, %v2: i64, %v3: i64) -> () {
  %one = arith.constant 1 : i64
  %v7 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v24 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v4 = llvm.mlir.addressof @".str150" : !llvm.ptr
  %v5 = arith.constant 3 : i64
  %v6 = func.call @"form-is"(%v3, %v4, %v5) : (i64, !llvm.ptr, i64) -> i1
  llvm.store %v6, %v7 : i1, !llvm.ptr
  scf.if %v6 {
  %v8 = func.call @"value"(%v3) : (i64) -> i64
  %v9 = func.call @"next"(%v8) : (i64) -> i64
  %v10 = func.call @"kind"(%v9) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"k-arr" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi eq, %v10, %v12 : i64
  llvm.store %v13, %v7 : i1, !llvm.ptr
  }
  %v14 = llvm.load %v7 : !llvm.ptr -> i1
  %v15 = arith.constant 1 : i1
  %v16 = arith.xori %v14, %v15 : i1
  scf.if %v16 {
  %v17 = func.call @"line-of"(%v1) : (i64) -> i64
  %v18 = llvm.mlir.addressof @".str151" : !llvm.ptr
  func.call @"die"(%v17, %v18) : (i64, !llvm.ptr) -> ()
  }
  %v19 = func.call @"value"(%v3) : (i64) -> i64
  %v20 = func.call @"next"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v21 : !llvm.ptr -> i64
  %v23 = func.call @"value"(%v22) : (i64) -> i64
  llvm.store %v23, %v24 : i64, !llvm.ptr
  scf.while : () -> () {
  %v25 = llvm.load %v24 : !llvm.ptr -> i64
  %v26 = arith.constant 0 : i64
  %v27 = arith.cmpi ne, %v25, %v26 : i64
  scf.condition(%v27)
  } do {
  %v28 = llvm.load %v24 : !llvm.ptr -> i64
  %v29 = func.call @"parse-type"(%v28) : (i64) -> i64
  %v30 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = arith.cmpi eq, %v29, %v31 : i64
  scf.if %v32 {
  %v33 = func.call @"line-of"(%v1) : (i64) -> i64
  %v34 = llvm.mlir.addressof @".str152" : !llvm.ptr
  func.call @"die"(%v33, %v34) : (i64, !llvm.ptr) -> ()
  }
  %v35 = llvm.load %v24 : !llvm.ptr -> i64
  %v36 = func.call @"next"(%v35) : (i64) -> i64
  llvm.store %v36, %v24 : i64, !llvm.ptr
  scf.yield
  }
  %v37 = llvm.mlir.addressof @"g-fn" : !llvm.ptr
  %v38 = llvm.load %v37 : !llvm.ptr -> i64
  %v39 = llvm.load %v21 : !llvm.ptr -> i64
  %v40 = func.call @"next"(%v39) : (i64) -> i64
  %v41 = func.call @"parse-type"(%v40) : (i64) -> i64
  %v42 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"add-global"(%v2, %v38, %v41, %v42) : (i64, i64, i64, i64) -> ()
  %v43 = llvm.mlir.addressof @"sym-params" : !llvm.ptr
  %v44 = llvm.getelementptr %v43[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v45 = llvm.load %v21 : !llvm.ptr -> i64
  %v46 = func.call @"value"(%v45) : (i64) -> i64
  llvm.store %v46, %v44 : i64, !llvm.ptr
  %v47 = func.call @"value"(%v1) : (i64) -> i64
  %v48 = llvm.mlir.addressof @".str153" : !llvm.ptr
  %v49 = func.call @"node-is"(%v47, %v48) : (i64, !llvm.ptr) -> i1
  scf.if %v49 {
  %v50 = llvm.mlir.addressof @"sym-defined" : !llvm.ptr
  %v51 = llvm.getelementptr %v50[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v52 = arith.constant 0 : i1
  llvm.store %v52, %v51 : i1, !llvm.ptr
  } else {
  %v53 = llvm.mlir.addressof @"sym-link" : !llvm.ptr
  %v54 = llvm.getelementptr %v53[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v55 = func.call @"next"(%v3) : (i64) -> i64
  llvm.store %v55, %v54 : i64, !llvm.ptr
  %v56 = llvm.mlir.addressof @".str154" : !llvm.ptr
  func.call @"emit"(%v56) : (!llvm.ptr) -> ()
  func.call @"emit-link"(%v2) : (i64) -> ()
  %v57 = arith.constant 40 : i8
  func.call @"put"(%v57) : (i8) -> ()
  %v58 = llvm.load %v21 : !llvm.ptr -> i64
  %v59 = func.call @"value"(%v58) : (i64) -> i64
  func.call @"emit-type-chain"(%v59) : (i64) -> ()
  %v60 = llvm.mlir.addressof @".str155" : !llvm.ptr
  func.call @"emit"(%v60) : (!llvm.ptr) -> ()
  %v61 = llvm.mlir.addressof @"sym-type" : !llvm.ptr
  %v62 = llvm.getelementptr %v61[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v63 = llvm.load %v62 : !llvm.ptr -> i64
  func.call @"emit-type"(%v63) : (i64) -> ()
  %v64 = arith.constant 10 : i8
  func.call @"put"(%v64) : (i8) -> ()
  }
  func.return
}
func.func @"declare"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v6 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v18 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v21 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v25 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v27 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v34 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v40 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v68 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"kind"(%v1) : (i64) -> i64
  %v3 = llvm.mlir.addressof @"k-list" : !llvm.ptr
  %v4 = llvm.load %v3 : !llvm.ptr -> i64
  %v5 = arith.cmpi ne, %v2, %v4 : i64
  llvm.store %v5, %v6 : i1, !llvm.ptr
  %v7 = arith.constant 1 : i1
  %v8 = arith.xori %v5, %v7 : i1
  scf.if %v8 {
  %v9 = func.call @"value"(%v1) : (i64) -> i64
  %v10 = func.call @"kind"(%v9) : (i64) -> i64
  %v11 = llvm.mlir.addressof @"k-sym" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.cmpi ne, %v10, %v12 : i64
  llvm.store %v13, %v6 : i1, !llvm.ptr
  }
  %v14 = llvm.load %v6 : !llvm.ptr -> i1
  scf.if %v14 {
  %v15 = func.call @"line-of"(%v1) : (i64) -> i64
  %v16 = llvm.mlir.addressof @".str156" : !llvm.ptr
  func.call @"die"(%v15, %v16) : (i64, !llvm.ptr) -> ()
  }
  %v17 = func.call @"value"(%v1) : (i64) -> i64
  llvm.store %v17, %v18 : i64, !llvm.ptr
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = func.call @"next"(%v19) : (i64) -> i64
  llvm.store %v20, %v21 : i64, !llvm.ptr
  %v22 = llvm.load %v18 : !llvm.ptr -> i64
  %v23 = llvm.mlir.addressof @".str157" : !llvm.ptr
  %v24 = func.call @"node-is"(%v22, %v23) : (i64, !llvm.ptr) -> i1
  llvm.store %v24, %v25 : i1, !llvm.ptr
  %v26 = llvm.load %v25 : !llvm.ptr -> i1
  llvm.store %v26, %v27 : i1, !llvm.ptr
  %v28 = arith.constant 1 : i1
  %v29 = arith.xori %v26, %v28 : i1
  scf.if %v29 {
  %v30 = llvm.load %v18 : !llvm.ptr -> i64
  %v31 = llvm.mlir.addressof @".str158" : !llvm.ptr
  %v32 = func.call @"node-is"(%v30, %v31) : (i64, !llvm.ptr) -> i1
  llvm.store %v32, %v27 : i1, !llvm.ptr
  }
  %v33 = llvm.load %v27 : !llvm.ptr -> i1
  llvm.store %v33, %v34 : i1, !llvm.ptr
  %v35 = arith.constant 1 : i1
  %v36 = arith.xori %v33, %v35 : i1
  scf.if %v36 {
  %v37 = llvm.load %v18 : !llvm.ptr -> i64
  %v38 = llvm.mlir.addressof @".str159" : !llvm.ptr
  %v39 = func.call @"node-is"(%v37, %v38) : (i64, !llvm.ptr) -> i1
  llvm.store %v39, %v40 : i1, !llvm.ptr
  %v41 = arith.constant 1 : i1
  %v42 = arith.xori %v39, %v41 : i1
  scf.if %v42 {
  %v43 = llvm.load %v18 : !llvm.ptr -> i64
  %v44 = llvm.mlir.addressof @".str160" : !llvm.ptr
  %v45 = func.call @"node-is"(%v43, %v44) : (i64, !llvm.ptr) -> i1
  llvm.store %v45, %v40 : i1, !llvm.ptr
  }
  %v46 = llvm.load %v40 : !llvm.ptr -> i1
  llvm.store %v46, %v34 : i1, !llvm.ptr
  }
  %v47 = llvm.load %v34 : !llvm.ptr -> i1
  %v48 = arith.constant 1 : i1
  %v49 = arith.xori %v47, %v48 : i1
  scf.if %v49 {
  %v50 = func.call @"line-of"(%v1) : (i64) -> i64
  %v51 = llvm.mlir.addressof @".str161" : !llvm.ptr
  %v52 = llvm.load %v18 : !llvm.ptr -> i64
  %v53 = func.call @"value"(%v52) : (i64) -> i64
  func.call @"die-sym"(%v50, %v51, %v53) : (i64, !llvm.ptr, i64) -> ()
  }
  %v54 = llvm.mlir.addressof @".str162" : !llvm.ptr
  %v55 = arith.constant 4 : i64
  %v56 = func.call @"form-is"(%v1, %v54, %v55) : (i64, !llvm.ptr, i64) -> i1
  scf.if %v56 {
  %v57 = llvm.load %v21 : !llvm.ptr -> i64
  %v58 = func.call @"next"(%v57) : (i64) -> i64
  %v59 = func.call @"next"(%v58) : (i64) -> i64
  %v60 = func.call @"kind"(%v59) : (i64) -> i64
  %v61 = llvm.mlir.addressof @"k-str" : !llvm.ptr
  %v62 = llvm.load %v61 : !llvm.ptr -> i64
  %v63 = arith.cmpi ne, %v60, %v62 : i64
  scf.if %v63 {
  %v64 = func.call @"line-of"(%v1) : (i64) -> i64
  %v65 = llvm.mlir.addressof @".str163" : !llvm.ptr
  func.call @"die"(%v64, %v65) : (i64, !llvm.ptr) -> ()
  }
  } else {
  %v66 = llvm.load %v25 : !llvm.ptr -> i1
  scf.if %v66 {
  %v67 = arith.constant 3 : i64
  llvm.store %v67, %v68 : i64, !llvm.ptr
  } else {
  %v69 = arith.constant 2 : i64
  llvm.store %v69, %v68 : i64, !llvm.ptr
  }
  %v70 = llvm.load %v68 : !llvm.ptr -> i64
  func.call @"arity"(%v1, %v70) : (i64, i64) -> ()
  }
  %v71 = llvm.load %v21 : !llvm.ptr -> i64
  %v72 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect-name"(%v71, %v72) : (i64, i64) -> ()
  %v73 = llvm.load %v25 : !llvm.ptr -> i1
  %v74 = arith.constant 1 : i1
  %v75 = arith.xori %v73, %v74 : i1
  scf.if %v75 {
  %v76 = llvm.mlir.addressof @"sym-kind" : !llvm.ptr
  %v77 = llvm.load %v21 : !llvm.ptr -> i64
  %v78 = func.call @"value"(%v77) : (i64) -> i64
  %v79 = llvm.getelementptr %v76[%v78] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v80 = llvm.load %v79 : !llvm.ptr -> i64
  %v81 = llvm.mlir.addressof @"g-none" : !llvm.ptr
  %v82 = llvm.load %v81 : !llvm.ptr -> i64
  %v83 = arith.cmpi ne, %v80, %v82 : i64
  scf.if %v83 {
  %v84 = func.call @"line-of"(%v1) : (i64) -> i64
  %v85 = llvm.mlir.addressof @".str164" : !llvm.ptr
  %v86 = llvm.load %v21 : !llvm.ptr -> i64
  %v87 = func.call @"value"(%v86) : (i64) -> i64
  func.call @"die-sym"(%v84, %v85, %v87) : (i64, !llvm.ptr, i64) -> ()
  }
  %v88 = llvm.load %v18 : !llvm.ptr -> i64
  %v89 = llvm.mlir.addressof @".str165" : !llvm.ptr
  %v90 = func.call @"node-is"(%v88, %v89) : (i64, !llvm.ptr) -> i1
  scf.if %v90 {
  %v91 = llvm.load %v21 : !llvm.ptr -> i64
  %v92 = func.call @"value"(%v91) : (i64) -> i64
  %v93 = llvm.load %v21 : !llvm.ptr -> i64
  %v94 = func.call @"next"(%v93) : (i64) -> i64
  func.call @"declare-def"(%v1, %v92, %v94) : (i64, i64, i64) -> ()
  } else {
  %v95 = llvm.load %v21 : !llvm.ptr -> i64
  %v96 = func.call @"value"(%v95) : (i64) -> i64
  %v97 = llvm.load %v21 : !llvm.ptr -> i64
  %v98 = func.call @"next"(%v97) : (i64) -> i64
  func.call @"declare-fn"(%v1, %v96, %v98) : (i64, i64, i64) -> ()
  }
  }
  func.return
}
func.func @"define"(%v1: i64) -> () {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v15 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v42 = llvm.alloca %one x i1 : (i64) -> !llvm.ptr
  %v68 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v73 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v82 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v109 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v126 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v2 = func.call @"value"(%v1) : (i64) -> i64
  %v3 = func.call @"next"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = func.call @"value"(%v5) : (i64) -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v4 : !llvm.ptr -> i64
  %v9 = func.call @"next"(%v8) : (i64) -> i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @"sym-type" : !llvm.ptr
  %v12 = llvm.load %v7 : !llvm.ptr -> i64
  %v13 = llvm.getelementptr %v11[%v12] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v14 = llvm.load %v13 : !llvm.ptr -> i64
  llvm.store %v14, %v15 : i64, !llvm.ptr
  %v16 = llvm.mlir.addressof @"sym-kind" : !llvm.ptr
  %v17 = llvm.load %v7 : !llvm.ptr -> i64
  %v18 = llvm.getelementptr %v16[%v17] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v19 = llvm.load %v18 : !llvm.ptr -> i64
  %v20 = llvm.mlir.addressof @"g-fn" : !llvm.ptr
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = arith.cmpi ne, %v19, %v21 : i64
  scf.if %v22 {
  %v23 = func.call @"line-of"(%v1) : (i64) -> i64
  %v24 = llvm.mlir.addressof @".str166" : !llvm.ptr
  %v25 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"die-sym"(%v23, %v24, %v25) : (i64, !llvm.ptr, i64) -> ()
  }
  %v26 = llvm.mlir.addressof @"sym-defined" : !llvm.ptr
  %v27 = llvm.load %v7 : !llvm.ptr -> i64
  %v28 = llvm.getelementptr %v26[%v27] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v29 = llvm.load %v28 : !llvm.ptr -> i1
  scf.if %v29 {
  %v30 = func.call @"line-of"(%v1) : (i64) -> i64
  %v31 = llvm.mlir.addressof @".str167" : !llvm.ptr
  %v32 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"die-sym"(%v30, %v31, %v32) : (i64, !llvm.ptr, i64) -> ()
  }
  %v33 = llvm.mlir.addressof @"sym-defined" : !llvm.ptr
  %v34 = llvm.load %v7 : !llvm.ptr -> i64
  %v35 = llvm.getelementptr %v33[%v34] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v36 = arith.constant 1 : i1
  llvm.store %v36, %v35 : i1, !llvm.ptr
  %v37 = llvm.load %v10 : !llvm.ptr -> i64
  %v38 = func.call @"kind"(%v37) : (i64) -> i64
  %v39 = llvm.mlir.addressof @"k-arr" : !llvm.ptr
  %v40 = llvm.load %v39 : !llvm.ptr -> i64
  %v41 = arith.cmpi ne, %v38, %v40 : i64
  llvm.store %v41, %v42 : i1, !llvm.ptr
  %v43 = arith.constant 1 : i1
  %v44 = arith.xori %v41, %v43 : i1
  scf.if %v44 {
  %v45 = llvm.load %v10 : !llvm.ptr -> i64
  %v46 = func.call @"value"(%v45) : (i64) -> i64
  %v47 = func.call @"chain-len"(%v46) : (i64) -> i64
  %v48 = llvm.mlir.addressof @"sym-params" : !llvm.ptr
  %v49 = llvm.load %v7 : !llvm.ptr -> i64
  %v50 = llvm.getelementptr %v48[%v49] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v51 = llvm.load %v50 : !llvm.ptr -> i64
  %v52 = func.call @"chain-len"(%v51) : (i64) -> i64
  %v53 = arith.cmpi ne, %v47, %v52 : i64
  llvm.store %v53, %v42 : i1, !llvm.ptr
  }
  %v54 = llvm.load %v42 : !llvm.ptr -> i1
  scf.if %v54 {
  %v55 = func.call @"line-of"(%v1) : (i64) -> i64
  %v56 = llvm.mlir.addressof @".str168" : !llvm.ptr
  func.call @"die"(%v55, %v56) : (i64, !llvm.ptr) -> ()
  }
  %v57 = arith.constant 0 : i64
  %v58 = llvm.mlir.addressof @"env-count" : !llvm.ptr
  llvm.store %v57, %v58 : i64, !llvm.ptr
  %v59 = arith.constant 1 : i64
  %v60 = llvm.mlir.addressof @"val-count" : !llvm.ptr
  llvm.store %v59, %v60 : i64, !llvm.ptr
  %v61 = arith.constant 0 : i64
  %v62 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  llvm.store %v61, %v62 : i64, !llvm.ptr
  %v63 = llvm.mlir.addressof @".str169" : !llvm.ptr
  func.call @"emit"(%v63) : (!llvm.ptr) -> ()
  %v64 = llvm.load %v7 : !llvm.ptr -> i64
  func.call @"emit-link"(%v64) : (i64) -> ()
  %v65 = arith.constant 40 : i8
  func.call @"put"(%v65) : (i8) -> ()
  %v66 = llvm.load %v10 : !llvm.ptr -> i64
  %v67 = func.call @"value"(%v66) : (i64) -> i64
  llvm.store %v67, %v68 : i64, !llvm.ptr
  %v69 = llvm.mlir.addressof @"sym-params" : !llvm.ptr
  %v70 = llvm.load %v7 : !llvm.ptr -> i64
  %v71 = llvm.getelementptr %v69[%v70] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v72 = llvm.load %v71 : !llvm.ptr -> i64
  llvm.store %v72, %v73 : i64, !llvm.ptr
  scf.while : () -> () {
  %v74 = llvm.load %v68 : !llvm.ptr -> i64
  %v75 = arith.constant 0 : i64
  %v76 = arith.cmpi ne, %v74, %v75 : i64
  scf.condition(%v76)
  } do {
  %v77 = llvm.load %v68 : !llvm.ptr -> i64
  %v78 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect-name"(%v77, %v78) : (i64, i64) -> ()
  %v79 = llvm.load %v73 : !llvm.ptr -> i64
  %v80 = func.call @"parse-type"(%v79) : (i64) -> i64
  %v81 = func.call @"new-val"(%v80) : (i64) -> i64
  llvm.store %v81, %v82 : i64, !llvm.ptr
  %v83 = llvm.load %v68 : !llvm.ptr -> i64
  %v84 = func.call @"value"(%v83) : (i64) -> i64
  %v85 = llvm.load %v82 : !llvm.ptr -> i64
  %v86 = llvm.load %v82 : !llvm.ptr -> i64
  %v87 = func.call @"type-of"(%v86) : (i64) -> i64
  %v88 = arith.constant 0 : i1
  func.call @"push-env"(%v84, %v85, %v87, %v88) : (i64, i64, i64, i1) -> ()
  %v89 = llvm.load %v82 : !llvm.ptr -> i64
  func.call @"emit-val"(%v89) : (i64) -> ()
  %v90 = llvm.mlir.addressof @".str170" : !llvm.ptr
  func.call @"emit"(%v90) : (!llvm.ptr) -> ()
  %v91 = llvm.load %v82 : !llvm.ptr -> i64
  %v92 = func.call @"type-of"(%v91) : (i64) -> i64
  func.call @"emit-type"(%v92) : (i64) -> ()
  %v93 = llvm.load %v68 : !llvm.ptr -> i64
  %v94 = func.call @"next"(%v93) : (i64) -> i64
  llvm.store %v94, %v68 : i64, !llvm.ptr
  %v95 = llvm.load %v73 : !llvm.ptr -> i64
  %v96 = func.call @"next"(%v95) : (i64) -> i64
  llvm.store %v96, %v73 : i64, !llvm.ptr
  %v97 = llvm.load %v68 : !llvm.ptr -> i64
  %v98 = arith.constant 0 : i64
  %v99 = arith.cmpi ne, %v97, %v98 : i64
  scf.if %v99 {
  %v100 = llvm.mlir.addressof @".str171" : !llvm.ptr
  func.call @"emit"(%v100) : (!llvm.ptr) -> ()
  }
  scf.yield
  }
  %v101 = llvm.mlir.addressof @".str172" : !llvm.ptr
  func.call @"emit"(%v101) : (!llvm.ptr) -> ()
  %v102 = llvm.load %v15 : !llvm.ptr -> i64
  func.call @"emit-type"(%v102) : (i64) -> ()
  %v103 = llvm.mlir.addressof @".str173" : !llvm.ptr
  func.call @"emit"(%v103) : (!llvm.ptr) -> ()
  %v104 = arith.constant 1 : i1
  %v105 = llvm.mlir.addressof @"to-body" : !llvm.ptr
  llvm.store %v104, %v105 : i1, !llvm.ptr
  %v106 = llvm.load %v10 : !llvm.ptr -> i64
  %v107 = func.call @"next"(%v106) : (i64) -> i64
  %v108 = func.call @"gen"(%v107) : (i64) -> i64
  llvm.store %v108, %v109 : i64, !llvm.ptr
  %v110 = llvm.load %v15 : !llvm.ptr -> i64
  %v111 = llvm.mlir.addressof @"t-unit" : !llvm.ptr
  %v112 = llvm.load %v111 : !llvm.ptr -> i64
  %v113 = arith.cmpi eq, %v110, %v112 : i64
  scf.if %v113 {
  %v114 = llvm.mlir.addressof @".str174" : !llvm.ptr
  func.call @"emit"(%v114) : (!llvm.ptr) -> ()
  } else {
  %v115 = llvm.load %v109 : !llvm.ptr -> i64
  %v116 = llvm.load %v15 : !llvm.ptr -> i64
  %v117 = func.call @"line-of"(%v1) : (i64) -> i64
  func.call @"expect"(%v115, %v116, %v117) : (i64, i64, i64) -> ()
  %v118 = llvm.mlir.addressof @".str175" : !llvm.ptr
  func.call @"emit"(%v118) : (!llvm.ptr) -> ()
  %v119 = llvm.load %v109 : !llvm.ptr -> i64
  func.call @"emit-val"(%v119) : (i64) -> ()
  %v120 = llvm.mlir.addressof @".str176" : !llvm.ptr
  func.call @"emit"(%v120) : (!llvm.ptr) -> ()
  %v121 = llvm.load %v15 : !llvm.ptr -> i64
  func.call @"emit-type"(%v121) : (i64) -> ()
  %v122 = llvm.mlir.addressof @".str177" : !llvm.ptr
  func.call @"emit"(%v122) : (!llvm.ptr) -> ()
  }
  %v123 = arith.constant 0 : i1
  %v124 = llvm.mlir.addressof @"to-body" : !llvm.ptr
  llvm.store %v123, %v124 : i1, !llvm.ptr
  %v125 = arith.constant 0 : i64
  llvm.store %v125, %v126 : i64, !llvm.ptr
  scf.while : () -> () {
  %v127 = llvm.load %v126 : !llvm.ptr -> i64
  %v128 = llvm.mlir.addressof @"body-len" : !llvm.ptr
  %v129 = llvm.load %v128 : !llvm.ptr -> i64
  %v130 = arith.cmpi slt, %v127, %v129 : i64
  scf.condition(%v130)
  } do {
  %v131 = llvm.mlir.addressof @"body" : !llvm.ptr
  %v132 = llvm.load %v126 : !llvm.ptr -> i64
  %v133 = llvm.getelementptr %v131[%v132] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v134 = llvm.load %v133 : !llvm.ptr -> i8
  func.call @"put"(%v134) : (i8) -> ()
  %v135 = llvm.load %v126 : !llvm.ptr -> i64
  %v136 = arith.constant 1 : i64
  %v137 = arith.addi %v135, %v136 : i64
  llvm.store %v137, %v126 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func @"check-defined"() -> () {
  %one = arith.constant 1 : i64
  %v2 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v11 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v1 = arith.constant 0 : i64
  llvm.store %v1, %v2 : i64, !llvm.ptr
  scf.while : () -> () {
  %v3 = llvm.load %v2 : !llvm.ptr -> i64
  %v4 = llvm.mlir.addressof @"global-count" : !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = arith.cmpi slt, %v3, %v5 : i64
  scf.condition(%v6)
  } do {
  %v7 = llvm.mlir.addressof @"global-sym" : !llvm.ptr
  %v8 = llvm.load %v2 : !llvm.ptr -> i64
  %v9 = llvm.getelementptr %v7[%v8] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v10 = llvm.load %v9 : !llvm.ptr -> i64
  llvm.store %v10, %v11 : i64, !llvm.ptr
  %v12 = llvm.mlir.addressof @"sym-defined" : !llvm.ptr
  %v13 = llvm.load %v11 : !llvm.ptr -> i64
  %v14 = llvm.getelementptr %v12[%v13] : (!llvm.ptr, i64) -> !llvm.ptr, i1
  %v15 = llvm.load %v14 : !llvm.ptr -> i1
  %v16 = arith.constant 1 : i1
  %v17 = arith.xori %v15, %v16 : i1
  scf.if %v17 {
  %v18 = llvm.mlir.addressof @"sym-line" : !llvm.ptr
  %v19 = llvm.load %v11 : !llvm.ptr -> i64
  %v20 = llvm.getelementptr %v18[%v19] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v21 = llvm.load %v20 : !llvm.ptr -> i64
  %v22 = llvm.mlir.addressof @".str178" : !llvm.ptr
  %v23 = llvm.load %v11 : !llvm.ptr -> i64
  func.call @"die-sym"(%v21, %v22, %v23) : (i64, !llvm.ptr, i64) -> ()
  }
  %v24 = llvm.load %v2 : !llvm.ptr -> i64
  %v25 = arith.constant 1 : i64
  %v26 = arith.addi %v24, %v25 : i64
  llvm.store %v26, %v2 : i64, !llvm.ptr
  scf.yield
  }
  func.return
}
func.func @"unescape"(%v1: i8, %v2: i64) -> i8 {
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
  %v20 = llvm.mlir.addressof @".str179" : !llvm.ptr
  func.call @"die"(%v2, %v20) : (i64, !llvm.ptr) -> ()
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
func.func @"emit-string-global"(%v1: i64, %v2: i64) -> () {
  %one = arith.constant 1 : i64
  %v4 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v10 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v3 = func.call @"value"(%v2) : (i64) -> i64
  llvm.store %v3, %v4 : i64, !llvm.ptr
  %v5 = llvm.load %v4 : !llvm.ptr -> i64
  %v6 = llvm.mlir.addressof @"node-len" : !llvm.ptr
  %v7 = llvm.getelementptr %v6[%v2] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v8 = llvm.load %v7 : !llvm.ptr -> i64
  %v9 = arith.addi %v5, %v8 : i64
  llvm.store %v9, %v10 : i64, !llvm.ptr
  %v11 = llvm.mlir.addressof @".str180" : !llvm.ptr
  func.call @"emit"(%v11) : (!llvm.ptr) -> ()
  func.call @"emit-int"(%v1) : (i64) -> ()
  %v12 = llvm.mlir.addressof @".str181" : !llvm.ptr
  func.call @"emit"(%v12) : (!llvm.ptr) -> ()
  scf.while : () -> () {
  %v13 = llvm.load %v4 : !llvm.ptr -> i64
  %v14 = llvm.load %v10 : !llvm.ptr -> i64
  %v15 = arith.cmpi slt, %v13, %v14 : i64
  scf.condition(%v15)
  } do {
  %v16 = llvm.mlir.addressof @"src" : !llvm.ptr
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
  %v25 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v26 = llvm.load %v4 : !llvm.ptr -> i64
  %v27 = llvm.getelementptr %v25[%v26] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v28 = llvm.load %v27 : !llvm.ptr -> i8
  %v29 = func.call @"line-of"(%v2) : (i64) -> i64
  %v30 = func.call @"unescape"(%v28, %v29) : (i8, i64) -> i8
  func.call @"emit-escaped"(%v30) : (i8) -> ()
  } else {
  %v31 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v32 = llvm.load %v4 : !llvm.ptr -> i64
  %v33 = llvm.getelementptr %v31[%v32] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v34 = llvm.load %v33 : !llvm.ptr -> i8
  func.call @"emit-escaped"(%v34) : (i8) -> ()
  }
  %v35 = llvm.load %v4 : !llvm.ptr -> i64
  %v36 = arith.constant 1 : i64
  %v37 = arith.addi %v35, %v36 : i64
  llvm.store %v37, %v4 : i64, !llvm.ptr
  scf.yield
  }
  %v38 = llvm.mlir.addressof @".str182" : !llvm.ptr
  func.call @"emit"(%v38) : (!llvm.ptr) -> ()
  func.return
}
func.func @"read-source"() -> () {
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
  %v7 = llvm.mlir.addressof @"src" : !llvm.ptr
  %v8 = llvm.mlir.addressof @"src-len" : !llvm.ptr
  %v9 = llvm.load %v8 : !llvm.ptr -> i64
  %v10 = llvm.getelementptr %v7[%v9] : (!llvm.ptr, i64) -> !llvm.ptr, i8
  %v11 = llvm.mlir.addressof @"max-src" : !llvm.ptr
  %v12 = llvm.load %v11 : !llvm.ptr -> i64
  %v13 = arith.constant 1 : i64
  %v14 = arith.addi %v12, %v13 : i64
  %v15 = llvm.mlir.addressof @"src-len" : !llvm.ptr
  %v16 = llvm.load %v15 : !llvm.ptr -> i64
  %v17 = arith.subi %v14, %v16 : i64
  %v18 = func.call @"read"(%v6, %v10, %v17) : (i64, !llvm.ptr, i64) -> i64
  llvm.store %v18, %v2 : i64, !llvm.ptr
  %v19 = llvm.load %v2 : !llvm.ptr -> i64
  %v20 = arith.constant 0 : i64
  %v21 = arith.cmpi slt, %v19, %v20 : i64
  scf.if %v21 {
  %v22 = llvm.mlir.addressof @".str183" : !llvm.ptr
  func.call @"fatal"(%v22) : (!llvm.ptr) -> ()
  }
  %v23 = llvm.mlir.addressof @"src-len" : !llvm.ptr
  %v24 = llvm.load %v23 : !llvm.ptr -> i64
  %v25 = llvm.load %v2 : !llvm.ptr -> i64
  %v26 = arith.addi %v24, %v25 : i64
  %v27 = llvm.mlir.addressof @"src-len" : !llvm.ptr
  llvm.store %v26, %v27 : i64, !llvm.ptr
  %v28 = llvm.mlir.addressof @"src-len" : !llvm.ptr
  %v29 = llvm.load %v28 : !llvm.ptr -> i64
  %v30 = llvm.mlir.addressof @"max-src" : !llvm.ptr
  %v31 = llvm.load %v30 : !llvm.ptr -> i64
  %v32 = arith.constant 1 : i64
  %v33 = arith.addi %v31, %v32 : i64
  func.call @"check-room"(%v29, %v33) : (i64, i64) -> ()
  scf.yield
  }
  func.return
}
func.func @"main"() -> i64 {
  %one = arith.constant 1 : i64
  %v5 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v7 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v9 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v14 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  %v38 = llvm.alloca %one x i64 : (i64) -> !llvm.ptr
  func.call @"read-source"() : () -> ()
  func.call @"skip-blank"() : () -> ()
  %v1 = func.call @"at-end"() : () -> i1
  %v2 = arith.constant 1 : i1
  %v3 = arith.xori %v1, %v2 : i1
  scf.if %v3 {
  %v4 = func.call @"read-form"() : () -> i64
  llvm.store %v4, %v5 : i64, !llvm.ptr
  %v6 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v6, %v7 : i64, !llvm.ptr
  %v8 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v8, %v9 : i64, !llvm.ptr
  func.call @"skip-blank"() : () -> ()
  scf.while : () -> () {
  %v10 = func.call @"at-end"() : () -> i1
  %v11 = arith.constant 1 : i1
  %v12 = arith.xori %v10, %v11 : i1
  scf.condition(%v12)
  } do {
  %v13 = func.call @"read-form"() : () -> i64
  llvm.store %v13, %v14 : i64, !llvm.ptr
  %v15 = llvm.mlir.addressof @"node-next" : !llvm.ptr
  %v16 = llvm.load %v7 : !llvm.ptr -> i64
  %v17 = llvm.getelementptr %v15[%v16] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v18 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v18, %v17 : i64, !llvm.ptr
  %v19 = llvm.load %v14 : !llvm.ptr -> i64
  llvm.store %v19, %v7 : i64, !llvm.ptr
  func.call @"skip-blank"() : () -> ()
  scf.yield
  }
  scf.while : () -> () {
  %v20 = llvm.load %v9 : !llvm.ptr -> i64
  %v21 = arith.constant 0 : i64
  %v22 = arith.cmpi ne, %v20, %v21 : i64
  scf.condition(%v22)
  } do {
  %v23 = llvm.load %v9 : !llvm.ptr -> i64
  func.call @"declare"(%v23) : (i64) -> ()
  %v24 = llvm.load %v9 : !llvm.ptr -> i64
  %v25 = func.call @"next"(%v24) : (i64) -> i64
  llvm.store %v25, %v9 : i64, !llvm.ptr
  scf.yield
  }
  %v26 = llvm.load %v5 : !llvm.ptr -> i64
  llvm.store %v26, %v9 : i64, !llvm.ptr
  scf.while : () -> () {
  %v27 = llvm.load %v9 : !llvm.ptr -> i64
  %v28 = arith.constant 0 : i64
  %v29 = arith.cmpi ne, %v27, %v28 : i64
  scf.condition(%v29)
  } do {
  %v30 = llvm.load %v9 : !llvm.ptr -> i64
  %v31 = func.call @"value"(%v30) : (i64) -> i64
  %v32 = llvm.mlir.addressof @".str184" : !llvm.ptr
  %v33 = func.call @"node-is"(%v31, %v32) : (i64, !llvm.ptr) -> i1
  scf.if %v33 {
  %v34 = llvm.load %v9 : !llvm.ptr -> i64
  func.call @"define"(%v34) : (i64) -> ()
  }
  %v35 = llvm.load %v9 : !llvm.ptr -> i64
  %v36 = func.call @"next"(%v35) : (i64) -> i64
  llvm.store %v36, %v9 : i64, !llvm.ptr
  scf.yield
  }
  }
  func.call @"check-defined"() : () -> ()
  %v37 = arith.constant 0 : i64
  llvm.store %v37, %v38 : i64, !llvm.ptr
  scf.while : () -> () {
  %v39 = llvm.load %v38 : !llvm.ptr -> i64
  %v40 = llvm.mlir.addressof @"str-count" : !llvm.ptr
  %v41 = llvm.load %v40 : !llvm.ptr -> i64
  %v42 = arith.cmpi slt, %v39, %v41 : i64
  scf.condition(%v42)
  } do {
  %v43 = llvm.load %v38 : !llvm.ptr -> i64
  %v44 = llvm.mlir.addressof @"str-node" : !llvm.ptr
  %v45 = llvm.load %v38 : !llvm.ptr -> i64
  %v46 = llvm.getelementptr %v44[%v45] : (!llvm.ptr, i64) -> !llvm.ptr, i64
  %v47 = llvm.load %v46 : !llvm.ptr -> i64
  func.call @"emit-string-global"(%v43, %v47) : (i64, i64) -> ()
  %v48 = llvm.load %v38 : !llvm.ptr -> i64
  %v49 = arith.constant 1 : i64
  %v50 = arith.addi %v48, %v49 : i64
  llvm.store %v50, %v38 : i64, !llvm.ptr
  scf.yield
  }
  %v51 = arith.constant 1 : i64
  %v52 = llvm.mlir.addressof @"out" : !llvm.ptr
  %v53 = llvm.mlir.addressof @"out-len" : !llvm.ptr
  %v54 = llvm.load %v53 : !llvm.ptr -> i64
  func.call @"write-all"(%v51, %v52, %v54) : (i64, !llvm.ptr, i64) -> ()
  %v55 = arith.constant 0 : i64
  func.return %v55 : i64
}
llvm.mlir.global internal constant @".str0"("slarp: input too large, a compiler table is full\0A\00")
llvm.mlir.global internal constant @".str1"("slarp: line \00")
llvm.mlir.global internal constant @".str2"(": \00")
llvm.mlir.global internal constant @".str3"(": \00")
llvm.mlir.global internal constant @".str4"("unclosed bracket\00")
llvm.mlir.global internal constant @".str5"("unclosed string\00")
llvm.mlir.global internal constant @".str6"("space\00")
llvm.mlir.global internal constant @".str7"("newline\00")
llvm.mlir.global internal constant @".str8"("tab\00")
llvm.mlir.global internal constant @".str9"("return\00")
llvm.mlir.global internal constant @".str10"("unknown character name\00")
llvm.mlir.global internal constant @".str11"("integer literal too large\00")
llvm.mlir.global internal constant @".str12"("bad number\00")
llvm.mlir.global internal constant @".str13"("unexpected character\00")
llvm.mlir.global internal constant @".str14"("unexpected end of input\00")
llvm.mlir.global internal constant @".str15"("Unit\00")
llvm.mlir.global internal constant @".str16"("Bool\00")
llvm.mlir.global internal constant @".str17"("Byte\00")
llvm.mlir.global internal constant @".str18"("Int\00")
llvm.mlir.global internal constant @".str19"("(Ptr \00")
llvm.mlir.global internal constant @".str20"(")\00")
llvm.mlir.global internal constant @".str21"("()\00")
llvm.mlir.global internal constant @".str22"("i1\00")
llvm.mlir.global internal constant @".str23"("i8\00")
llvm.mlir.global internal constant @".str24"("i64\00")
llvm.mlir.global internal constant @".str25"("!llvm.ptr\00")
llvm.mlir.global internal constant @".str26"("Unit\00")
llvm.mlir.global internal constant @".str27"("Bool\00")
llvm.mlir.global internal constant @".str28"("Byte\00")
llvm.mlir.global internal constant @".str29"("Int\00")
llvm.mlir.global internal constant @".str30"("Ptr\00")
llvm.mlir.global internal constant @".str31"("bad type\00")
llvm.mlir.global internal constant @".str32"("bad type\00")
llvm.mlir.global internal constant @".str33"("expected \00")
llvm.mlir.global internal constant @".str34"(", got \00")
llvm.mlir.global internal constant @".str35"("wrong number of arguments\00")
llvm.mlir.global internal constant @".str36"("%v\00")
llvm.mlir.global internal constant @".str37"("  \00")
llvm.mlir.global internal constant @".str38"(" = \00")
llvm.mlir.global internal constant @".str39"("llvm.alloca %one x \00")
llvm.mlir.global internal constant @".str40"(" : (i64) -> !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str41"("llvm.load \00")
llvm.mlir.global internal constant @".str42"(" : !llvm.ptr -> \00")
llvm.mlir.global internal constant @".str43"("  llvm.store \00")
llvm.mlir.global internal constant @".str44"(", \00")
llvm.mlir.global internal constant @".str45"(" : \00")
llvm.mlir.global internal constant @".str46"(", !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str47"("arith.constant \00")
llvm.mlir.global internal constant @".str48"(" : \00")
llvm.mlir.global internal constant @".str49"(", \00")
llvm.mlir.global internal constant @".str50"(" : \00")
llvm.mlir.global internal constant @".str51"("arith.xori\00")
llvm.mlir.global internal constant @".str52"("\00")
llvm.mlir.global internal constant @".str53"("  scf.if \00")
llvm.mlir.global internal constant @".str54"(" {\0A\00")
llvm.mlir.global internal constant @".str55"("@\22\00")
llvm.mlir.global internal constant @".str56"("llvm.mlir.addressof \00")
llvm.mlir.global internal constant @".str57"(" : !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str58"(", \00")
llvm.mlir.global internal constant @".str59"("expected a name\00")
llvm.mlir.global internal constant @".str60"("unexpected array\00")
llvm.mlir.global internal constant @".str61"("llvm.mlir.addressof @\22.str\00")
llvm.mlir.global internal constant @".str62"("\22 : !llvm.ptr\0A\00")
llvm.mlir.global internal constant @".str63"("true\00")
llvm.mlir.global internal constant @".str64"("false\00")
llvm.mlir.global internal constant @".str65"("unbound symbol\00")
llvm.mlir.global internal constant @".str66"("bad let bindings\00")
llvm.mlir.global internal constant @".str67"("cannot bind Unit\00")
llvm.mlir.global internal constant @".str68"("cond needs a default\00")
llvm.mlir.global internal constant @".str69"("  } else {\0A\00")
llvm.mlir.global internal constant @".str70"("  }\0A\00")
llvm.mlir.global internal constant @".str71"("  }\0A\00")
llvm.mlir.global internal constant @".str72"("  scf.while : () -> () {\0A\00")
llvm.mlir.global internal constant @".str73"("  scf.condition(\00")
llvm.mlir.global internal constant @".str74"(")\0A  } do {\0A\00")
llvm.mlir.global internal constant @".str75"("  scf.yield\0A  }\0A\00")
llvm.mlir.global internal constant @".str76"("  }\0A\00")
llvm.mlir.global internal constant @".str77"("cannot set!\00")
llvm.mlir.global internal constant @".str78"("\00")
llvm.mlir.global internal constant @".str79"("cannot compare \00")
llvm.mlir.global internal constant @".str80"("arith.cmpi \00")
llvm.mlir.global internal constant @".str81"("arith.cmpi s\00")
llvm.mlir.global internal constant @".str82"("arith.cmpi u\00")
llvm.mlir.global internal constant @".str83"(" : \00")
llvm.mlir.global internal constant @".str84"(" to \00")
llvm.mlir.global internal constant @".str85"("expected a pointer, got \00")
llvm.mlir.global internal constant @".str86"("llvm.getelementptr \00")
llvm.mlir.global internal constant @".str87"("] : (!llvm.ptr, i64) -> !llvm.ptr, \00")
llvm.mlir.global internal constant @".str88"("unknown function\00")
llvm.mlir.global internal constant @".str89"("  \00")
llvm.mlir.global internal constant @".str90"("func.call \00")
llvm.mlir.global internal constant @".str91"(", \00")
llvm.mlir.global internal constant @".str92"(") : (\00")
llvm.mlir.global internal constant @".str93"(") -> \00")
llvm.mlir.global internal constant @".str94"("cannot call this\00")
llvm.mlir.global internal constant @".str95"("do\00")
llvm.mlir.global internal constant @".str96"("let\00")
llvm.mlir.global internal constant @".str97"("if\00")
llvm.mlir.global internal constant @".str98"("cond\00")
llvm.mlir.global internal constant @".str99"("when\00")
llvm.mlir.global internal constant @".str100"("while\00")
llvm.mlir.global internal constant @".str101"("set!\00")
llvm.mlir.global internal constant @".str102"("and\00")
llvm.mlir.global internal constant @".str103"("or\00")
llvm.mlir.global internal constant @".str104"("not\00")
llvm.mlir.global internal constant @".str105"("+\00")
llvm.mlir.global internal constant @".str106"("arith.addi\00")
llvm.mlir.global internal constant @".str107"("-\00")
llvm.mlir.global internal constant @".str108"("arith.subi\00")
llvm.mlir.global internal constant @".str109"("*\00")
llvm.mlir.global internal constant @".str110"("arith.muli\00")
llvm.mlir.global internal constant @".str111"("/\00")
llvm.mlir.global internal constant @".str112"("arith.divsi\00")
llvm.mlir.global internal constant @".str113"("mod\00")
llvm.mlir.global internal constant @".str114"("arith.remsi\00")
llvm.mlir.global internal constant @".str115"("=\00")
llvm.mlir.global internal constant @".str116"("eq,\00")
llvm.mlir.global internal constant @".str117"("/=\00")
llvm.mlir.global internal constant @".str118"("ne,\00")
llvm.mlir.global internal constant @".str119"("<\00")
llvm.mlir.global internal constant @".str120"("lt,\00")
llvm.mlir.global internal constant @".str121"("<=\00")
llvm.mlir.global internal constant @".str122"("le,\00")
llvm.mlir.global internal constant @".str123"(">\00")
llvm.mlir.global internal constant @".str124"("gt,\00")
llvm.mlir.global internal constant @".str125"(">=\00")
llvm.mlir.global internal constant @".str126"("ge,\00")
llvm.mlir.global internal constant @".str127"("Byte.to-int\00")
llvm.mlir.global internal constant @".str128"("arith.extui \00")
llvm.mlir.global internal constant @".str129"("Int.to-byte\00")
llvm.mlir.global internal constant @".str130"("arith.trunci \00")
llvm.mlir.global internal constant @".str131"("Pointer.add\00")
llvm.mlir.global internal constant @".str132"("Pointer.get\00")
llvm.mlir.global internal constant @".str133"("Pointer.set!\00")
llvm.mlir.global internal constant @".str134"("llvm.mlir.global internal \00")
llvm.mlir.global internal constant @".str135"(" : \00")
llvm.mlir.global internal constant @".str136"(") : \00")
llvm.mlir.global internal constant @".str137"("!llvm.array<\00")
llvm.mlir.global internal constant @".str138"(" x \00")
llvm.mlir.global internal constant @".str139"(">\00")
llvm.mlir.global internal constant @".str140"("bad static\00")
llvm.mlir.global internal constant @".str141"("llvm.mlir.global internal \00")
llvm.mlir.global internal constant @".str142"("() : \00")
llvm.mlir.global internal constant @".str143"(" {\0A  %z = llvm.mlir.zero : \00")
llvm.mlir.global internal constant @".str144"("\0A  llvm.return %z : \00")
llvm.mlir.global internal constant @".str145"("\0A}\0A\00")
llvm.mlir.global internal constant @".str146"("true\00")
llvm.mlir.global internal constant @".str147"("false\00")
llvm.mlir.global internal constant @".str148"("static\00")
llvm.mlir.global internal constant @".str149"("def needs a literal or (static T n)\00")
llvm.mlir.global internal constant @".str150"("Fn\00")
llvm.mlir.global internal constant @".str151"("expected (Fn [args] ret)\00")
llvm.mlir.global internal constant @".str152"("bad type\00")
llvm.mlir.global internal constant @".str153"("sig\00")
llvm.mlir.global internal constant @".str154"("func.func private \00")
llvm.mlir.global internal constant @".str155"(") -> \00")
llvm.mlir.global internal constant @".str156"("bad top-level form\00")
llvm.mlir.global internal constant @".str157"("defn\00")
llvm.mlir.global internal constant @".str158"("sig\00")
llvm.mlir.global internal constant @".str159"("register\00")
llvm.mlir.global internal constant @".str160"("def\00")
llvm.mlir.global internal constant @".str161"("unknown top-level form\00")
llvm.mlir.global internal constant @".str162"("register\00")
llvm.mlir.global internal constant @".str163"("bad register\00")
llvm.mlir.global internal constant @".str164"("already defined\00")
llvm.mlir.global internal constant @".str165"("def\00")
llvm.mlir.global internal constant @".str166"("defn without sig\00")
llvm.mlir.global internal constant @".str167"("already defined\00")
llvm.mlir.global internal constant @".str168"("parameters do not match sig\00")
llvm.mlir.global internal constant @".str169"("func.func \00")
llvm.mlir.global internal constant @".str170"(": \00")
llvm.mlir.global internal constant @".str171"(", \00")
llvm.mlir.global internal constant @".str172"(") -> \00")
llvm.mlir.global internal constant @".str173"(" {\0A  %one = arith.constant 1 : i64\0A\00")
llvm.mlir.global internal constant @".str174"("  func.return\0A}\0A\00")
llvm.mlir.global internal constant @".str175"("  func.return \00")
llvm.mlir.global internal constant @".str176"(" : \00")
llvm.mlir.global internal constant @".str177"("\0A}\0A\00")
llvm.mlir.global internal constant @".str178"("sig without defn\00")
llvm.mlir.global internal constant @".str179"("unknown string escape\00")
llvm.mlir.global internal constant @".str180"("llvm.mlir.global internal constant @\22.str\00")
llvm.mlir.global internal constant @".str181"("\22(\22\00")
llvm.mlir.global internal constant @".str182"("\5C00\22)\0A\00")
llvm.mlir.global internal constant @".str183"("slarp: cannot read input\0A\00")
llvm.mlir.global internal constant @".str184"("defn\00")
