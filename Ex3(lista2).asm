.data
	msg1: .asciiz "\nMes de nascimento = "
	msg2: .asciiz "\nAno de nascimento = "
	msg3: .asciiz "\nMes atual = "
	msg4: .asciiz "\nAno atual = "
	msg5: .asciiz "\nIdade em meses = "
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
	
	li $v0, 4
	la $a0, msg4
	syscall 
	li $v0, 5 
	syscall 
	add $t4, $v0, 0
	
	
	beq $t1, $t3, se
	bgt $t1, $t3, se2
	blt $t1, $t3, se3
	
se: #mesmo mês
	sub $t0, $t4, $t2
	mul $t0, $t0, 12
	j fimse
	
se2: #Mês de nascimento maior
	beq $t2, $t4, main 
	sub $t0, $t4, $t2
	mul $t0, $t0, 12
	sub $t5, $t1, $t3
	sub $t0, $t0, $t5
	j fimse	
	
se3: #Mês de nascimento menor 
	sub $t0, $t4, $t2
	mul $t0, $t0, 12
	sub $t5, $t3, $t1
	add $t0, $t0, $t5
	j fimse		
	
fimse: 
	li $v0, 4 
	la $a0, msg5
	syscall 
	li $v0, 1 
	add $a0, $t0, 0 
	syscall
	
	
	
	