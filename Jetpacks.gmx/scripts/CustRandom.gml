// RND_MACHINE: the object holding a random sequence
// argument0: index for the machine
// argument1: max random number to generate

var rnd = 7 * RND_MACHINE[argument0] mod (argument1 + 1);
RND_MACHINE[argument0] += 1; // Increments pointer value
return rnd;
