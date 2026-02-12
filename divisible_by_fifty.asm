.data
	newLine : .asciiz "\n"
.text
	li $t0, 0
	li $t3, 3
loop:
	slti $t1, $t0, 51 # Set t1 = 1 if $t0 is less than 4
	beq  $t1, $zero, Exit
	
	div $t0, $t3
	mfhi $t2
	beq $t2, 0, print
	
	
	add $t0, $t0, 1
	j loop

print:S
	li $v0, 1 
	move $a0, $t0
	syscall
	li $v0, 4
	la $a0, newLine
	add $t0, $t0, 1
	syscall
	j loop
	syscall
	
Exit:

	


