.data
	msg1: .asciiz "\nCoeficiente A = "
	msg2: .asciiz "\nCoeficiente B = "
	msg3: .asciiz "\nCoeficiente C = "
	msg4: .asciiz "\Duas raizes reais"
	msg5: .asciiz "\nUma raiz real"
	msg6: .asciiz "\nNao existem raizes reais"
.text
main:
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0, 5
	syscall 
	add $t1, $v0, 0 
	
	li $v0, 4
	la $a0, msg2
	syscall 
	li $v0, 5
	syscall 
	add $t2, $v0, 0 
	
	li $v0, 4
	la $a0, msg3
	syscall 
	li $v0, 5
	syscall 
	add $t3, $v0, 0 
	
	mul $t2, $t2, $t2
	mul $t1, $t1, 4
	mul $t3, $t3, $t1
	sub $t0, $t2, $t3
	
	bgtz $t0, se
	beqz $t0, se2
	bltz $t0, se3
	j fim	
se:
	li $v0, 4
	la $a0, msg4
	syscall
	j fim
	
se2:
	li $v0, 4
	la $a0, msg5
	syscall 
	j fim
	
se3:	
	li $v0, 4
	la $a0, msg6
	syscall 

	
fim:
	
	
	