# 2.Ler dois valores para 2 registradores e efetuar a troca dos valores de forma que o valor do
# primeiro registrador passe ao segundo e o segundo passe ao primeiro. Apresentar os valores
# após a efetivação do processamento da troca.

.data
	msg01: .asciiz"Digite o 1° valor: "
	msg02: .asciiz"Digite o 2° valor: "
	msg03: .asciiz"Valor do 1° valor após troca: "
	msg04: .asciiz"\nValor do 2° valor após troca: "
.text
.main
	# Receber valor 1
	li $v0, 4
	la, $a0, msg01
	syscall
	
	li $v0, 5
	syscall
	
	add $t1, $v0, 0
	
	# Receber valor 2
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 5
	syscall
	
	add $t2, $v0, 0
	
	# Troca de valores
	add $s1, $t1, 0 # Guarda o valor de t1
	add $t1, $t2, 0 # Entra o valor de t2 a t1
	add $t2, $s1, 0 # Entra o valor de t1 a t2
	
	li $v0, 4
	la $a0, msg03
	syscall
	
	li $v0, 1
	add $a0, $t1, 0
	syscall
	
	li $v0, 4
	la $a0, msg04
	syscall
	
	li $v0, 1
	add $a0, $t2, 0
	syscall