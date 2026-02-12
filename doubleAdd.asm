.data
	myDouble: .double 7.02
	zeroDouble: .double 0.0

.text
	# Here MIPS Syscall is designed to print flaot values from $f12 register
	# If u use another float register it wont work 
	
	ldc1  $f2, myDouble
	ldc1  $f0, zeroDouble

	add.d $f12, $f2, $f0
	# 3 means i have to print the flaot value from $ff12 register
	li $v0 3
	syscall
