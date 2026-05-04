.data
	msg1: .asciiz "\nDigite o valor em dolar: US$ "
	msg2: .asciiz "\nValor em reais: R$ "
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall
	li $v0, 5
	syscall
	add $t1, $v0, 0
	
	mul $t0, $t1, 5
	
	li $v0, 4
	la $a0, msg2
	syscall
	li $v0, 1
	add $a0, $t0, 0
	syscall 