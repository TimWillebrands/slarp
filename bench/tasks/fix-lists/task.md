# Repair: functions for every type

`lists.slarp` has functions that should work for arrays of every type that can be copied, such as numbers, texts and functions. The compiler rejects the file, or a program that uses it, for more than one reason: some errors only show when a
function is used, for example with texts. Repair `lists.slarp`, so that every function does what its comment says, for every type that its `sig` allows. Keep the types, and the names of the functions. A `sig` is right, unless the compiler
says that there cannot be such a type: then write what was meant. The file has no `main`.
