# Q2: add two numbers and print their sum
.data
num1: .word 15
num2: .word 27
msg:  .asciiz "Sum = "

.text
.globl main
main:
	lw $t0, num1      # load first number
	lw $t1, num2      # load second number
	add $t2, $t0, $t1 # t2 = t0 + t1

	li $v0, 4         # print "Sum = "
	la $a0, msg
	syscall

	li $v0, 1         # print integer
	move $a0, $t2
	syscall

	li $v0, 10        # exit
	syscall
