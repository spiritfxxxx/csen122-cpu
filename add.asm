/*
 *    Name: Terence Zhou
 *    Class: CSEN122 (8:00-9:05 AM)
 *    Project: Structural Model of a Pipelined CPU
 *    Description: adds two vectors using ADD instructions
 */

// x1: &a[i]
// x2: &b[i]
// x3: n
// x4: 0
// x5: a[i]
// x6: b[i]
// x7: loop PC location
// x8: loop exit PC location

// save PC of important program locations
SUB x4, x3, x3
SVPC x7, 2
SVPC x8, 11

// add elements
LD x5, x1
LD x6, x2
ADD x5, x5, x6
ST x5, x1

// go to next element memory address
INC x1, x1, 1
INC x2, x2, 1
INC x3, x3, -1

// check if x3 is 0 to stop, otherwise loop again
BRZ x8
SUB x4, x4, x4
BRZ x7

// exit function
NOP