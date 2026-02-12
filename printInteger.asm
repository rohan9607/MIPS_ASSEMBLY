.data
	# Use word for integer because word is 32 bit
	myInt : .word 19
	myInt2 : .word 10
	newLine : .asciiz "\n"

.text
	li $t0 3
	li $t1 9
	add $t5, $t0, $t1
	# $v0, 1 tells we have to print the word not String
	li $v0, 1
	addi $t0, $t0, 4
	#lw means load word, load address we use for String values
	
	# move loads data in $t0 intot the $a0 
	#  lw means load word, load address we use for String values
	lw $a0, myInt
	# move $a0, $t0
	syscall
	# 4 for the string
	li $v0 4
	la $a0, newLine
	syscall
	
	#again 1 for the integer
	li $v0 1
	move $a0 $t5
	syscall
	
