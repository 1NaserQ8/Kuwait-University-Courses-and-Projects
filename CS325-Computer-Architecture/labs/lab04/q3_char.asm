# Q3: print a character stored in memory
.data
ch:  .byte 'A'
msg: .asciiz "Character = "

.text
.globl main
main:
	li $v0, 4         # print message
	la $a0, msg
	syscall

	lb $a0, ch        # load the character from memory
	li $v0, 11        # print character
	syscall

	li $v0, 10        # exit
	syscall
