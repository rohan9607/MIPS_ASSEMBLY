.data
	PI : .float 3.14

.text
	# we use 2 for a float values
	li    $v0, 2
	# we use lwc1 to use co processor 1
	# Processor has a different logic circuit to process float values hence it is not avaliable in registers
	# Generally we use $f12 register to store float values
	lwc1  $f12, PI
	syscall 