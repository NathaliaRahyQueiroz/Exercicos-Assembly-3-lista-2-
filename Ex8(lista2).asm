.data
	msg1: .asciiz "\nValor do produto: "
	msg2: .asciiz "\nValor da parcela: "
	msg3: .asciiz "\nQuantidade de parcelas: "
.text
main:
	li $v0, 4 
	la $a0, msg1
	syscall 
	li $v0, 5 
	syscall
	add $t1, $v0, 0
	
	blt $t1, 1000, main 
	bgt $t1, 9999, main
	
parcela:
	li $v0, 4 
	la $a0, msg2
	syscall 
	li $v0, 5 
	syscall
	add $t2, $v0, 0
	
	blt $t2, 100, parcela
	bgt $t2, 500, parcela
	
	div $t0, $t1, $t2
	rem $t3, $t1, $t2
	bnez $t3, se
	j fimse
	
se:
	add $t0, $t0, 1
	
fimse:
	 li $v0, 4
	 la $a0, msg3
	 syscall 
	 li $v0, 1 
	 add $a0, $t0, 0 
	 syscall