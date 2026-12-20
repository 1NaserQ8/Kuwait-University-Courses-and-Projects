# Program File: Lab5c.s
# Author: Naser Salamat
# Purpose: Keep reading and printing numbers until zero is entered
.data                               #data section
prompt:   .asciiz "Enter a number (0 to exit): "
msgNum:   .asciiz "You entered: "
newline:  .asciiz "\n"
bye:      .asciiz "Zero entered. Exiting...\n"

.text                               #code section
.globl main
main:
loop:
li        $v0, 4                    #system call for printing strings
la        $a0, prompt               #print the prompt
syscall

li        $v0, 5                    #system call for reading an integer
syscall
move      $t0, $v0                  #save the number in $t0

beq       $t0, $zero, exit          #if number = 0, leave the loop

li        $v0, 4                    #print "You entered: "
la        $a0, msgNum
syscall

li        $v0, 1                    #system call for printing an integer
move      $a0, $t0                  #number to print must be in $a0
syscall

li        $v0, 4                    #print a new line
la        $a0, newline
syscall

j         loop                      #jump back and read the next number

exit:
li        $v0, 4                    #print the exit message
la        $a0, bye
syscall

li        $v0, 10                   #system call for terminating the execution
syscall
