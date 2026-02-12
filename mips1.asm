.data
    greet: .asciiz "Hello COMPSCI 458!\n"
.text
    li $v0 4
    la $a0 greet
    syscall
    
    li $v0 10
    syscall