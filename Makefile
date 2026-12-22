# Self-hosted compiler. The checked-in MLIR is a previous version of the
# compiler; it builds stage1, stage1 builds stage2, and stage2 must reproduce
# itself. Stage1 may differ from stage2 when code generation has changed.
build/slarpc: src/slarpc.slarp bootstrap/slarpc.mlir slarp
	mkdir -p build
	./slarp bootstrap/slarpc.mlir -o build/bootstrap
	SLARPC=build/bootstrap ./slarp src/slarpc.slarp -o build/stage1
	SLARPC=build/stage1 ./slarp src/slarpc.slarp -o build/stage2
	build/stage2 < src/slarpc.slarp | cmp - build/stage2.mlir
	cp build/stage2 build/slarpc

test: build/slarpc
	tests/run.sh build/slarpc

# Make the current compiler, once it passes the tests, the new bootstrap.
bootstrap: test
	cp build/stage2.mlir bootstrap/slarpc.mlir

clean:
	rm -rf build

.PHONY: test bootstrap clean
