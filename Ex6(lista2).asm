.data
	msg1: .asciiz "\nDigite um numero: "
	msg2: .asciiz "\nOs numeros sao iguais"
	msg3: .asciiz "\nOs numeros sao diferentes: maior = "
	msg4: .asciiz "; menor = "
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0, 5 
	syscall 
	add $t1, $v0, 0 
	
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0, 5
	syscall 
	add $t2, $v0, 0 
	
	beq $t1, $t2, se
	j senao
	
	
se:
	li $v0, 4
	la $a0, msg2
	syscall 
	j fimse
	
senao:
	li $v0, 4
	la $a0, msg3
	syscall 
	
	bgt $t1, $t2, se2
	
	li $v0, 1
	add $a0, $t2, 0
	syscall 
	li $v0, 4 
	la $a0, msg4 	
	syscall 
	li $v0, 1 
	add $a0, $t1, 0
	syscall
	j fimse
	
	
se2:
	li $v0, 1
	add $a0, $t1, 0
	syscall 
	li $v0, 4 
	la $a0, msg4 	
	syscall 
	li $v0, 1 
	add $a0, $t2, 0
	syscall 

	
fimse:	
	
	
	