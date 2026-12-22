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

# Test the tests: break each checker rule in turn, the tests must notice (1 min).
mutants: build/slarpc
	tests/mutants.py build/slarpc

# Check the proof in formal/ and compare the compiler with the model it is about
# (20 s, needs elan). Try other programs with SEED=n.
SEED = 1
lean: build/slarpc
	cd formal && lake build
	tests/conformance.py build/slarpc formal/.lake/build/bin/cases $(SEED)

# Compile and run the examples in README.md and docs/, check that nothing is missing.
docs-test: build/slarpc
	tests/docs.py build/slarpc

# Make the current compiler, once it passes the tests, the new bootstrap.
bootstrap: test
	cp build/stage2.mlir bootstrap/slarpc.mlir

# Check that the committed bootstrap was not edited by hand.
check-bootstrap:
	tests/bootstrap.sh

# Read docs/ in a browser, at http://localhost:8000 (needs Python 3).
docs:
	python3 -m http.server -b 127.0.0.1 -d docs

clean:
	rm -rf build

.PHONY: test mutants lean docs-test bootstrap check-bootstrap docs clean
