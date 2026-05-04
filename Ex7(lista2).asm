.data
	msg1: .asciiz "\nDigite um numero: "
	msg2: .asciiz "\Centena = "
	msg3: .asciiz "\nDezena = "
	msg4: .asciiz "\nUnidade = "
.text
main:
	li $v0, 4 
	la $a0, msg1
	syscall 
	li $v0, 5 
	syscall
	add $t1, $v0, 0 
	
	blt $t1, 100, main
	bgt $t1, 999, main

	div $t0, $t1, 100
	li $v0, 4
	la $a0, msg2
	syscall 
	li $v0, 1 
	add $a0, $t0, 0
	syscall
		
	 
	
enquanto: #maior ou igual a 100

	sub $t1, $t1 , 100
	bge $t1, 100, enquanto
	
dezena:
	div $t0, $t1, 10
	li $v0, 4
	la $a0, msg3
	syscall 
	li $v0, 1 
	add $a0, $t0, 0
	syscall
	
	sub $t1, $t1, 10
	bge $t1, 10 enquanto2
	
enquanto2:
	sub $t1, $t1, 10
	bge $t1, 10, enquanto2
	
unidade:
	li $v0, 4 
	la $a0, msg4
	syscall 
	li $v0, 1 
	add $a0, $t1, 0
	syscall 
	
	
	
	
	
