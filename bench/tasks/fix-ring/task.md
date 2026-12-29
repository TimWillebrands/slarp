# Repair: the last few lines

`ring.slarp` keeps the last values that it got, for a log. It compiles, but `./slarp test ring-test.slarp` says that tests fail: some end in the middle.
Repair `ring.slarp`, so that it does what its comments say. Keep the type and the names of the functions, and what they take and give. The tests in `ring-test.slarp` are right,
but they do not try everything.
