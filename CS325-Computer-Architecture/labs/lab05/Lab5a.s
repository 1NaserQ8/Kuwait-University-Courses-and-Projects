# Program File: Lab5a.s
# Author: Naser Salamat
# Purpose: Read two integers A and B, then print A + B and B - A
.data                               #data section
msgA:     .asciiz "Enter A: "
msgB:     .asciiz "Enter B: "
msgSum:   .asciiz "A + B = "
msgDiff:  .asciiz "\nB - A = "
newline:  .asciiz "\n"

.text                               #code section
.globl main
main:
li        $v0, 4                    #system call for printing strings
la        $a0, msgA                 #load the address of msgA into $a0
syscall

li        $v0, 5                    #system call for reading an integer
syscall
move      $t0, $v0                  #save A in $t0

li        $v0, 4                    #print the prompt for B
la        $a0, msgB
syscall

li        $v0, 5                    #read B
syscall
move      $t1, $v0                  #save B in $t1

add       $t2, $t0, $t1             #$t2 = A + B
sub       $t3, $t1, $t0             #$t3 = B - A

li        $v0, 4                    #print "A + B = "
la        $a0, msgSum
syscall

li        $v0, 1                    #system call for printing an integer
move      $a0, $t2                  #integer to print must be in $a0
syscall

li        $v0, 4                    #print "B - A = "
la        $a0, msgDiff
syscall

li        $v0, 1                    #print B - A
move      $a0, $t3
syscall

li        $v0, 4                    #print a new line
la        $a0, newline
syscall

li        $v0, 10                   #system call for terminating the execution
syscall
