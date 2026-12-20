# Program File: Lab5b.s
# Author: Naser Salamat
# Purpose: Read A and B, print "A is Greater" if A > B, else "A is smaller"
.data                               #data section
msgA:     .asciiz "Enter A: "
msgB:     .asciiz "Enter B: "
greater:  .asciiz "A is Greater\n"
smaller:  .asciiz "A is smaller\n"

.text                               #code section
.globl main
main:
li        $v0, 4                    #system call for printing strings
la        $a0, msgA                 #print the prompt for A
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

slt       $t2, $t1, $t0             #$t2 = 1 if B < A (i.e. A > B), else 0
li        $v0, 4                    #both branches print a string
beq       $t2, $zero, else_label    #if A is not greater, go to else
la        $a0, greater              #A > B : load "A is Greater"
j         end_label                 #skip the else part

else_label:
la        $a0, smaller              #A <= B : load "A is smaller"

end_label:
syscall                             #print the chosen message

li        $v0, 10                   #system call for terminating the execution
syscall
