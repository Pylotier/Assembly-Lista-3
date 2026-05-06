# 4.O proprietário da empresa ABC LTDA precisa de um programa de computador para calcular o
# novo salário que seus funcionários irão receber a partir do mês que vem. Sabendo que o
# aumento de salário para todos os funcionários será de 25%, faça um programa que lê o valor do
# salário atual do funcionário e informa o seu novo salário acrescido de 25% (Por se tratar de 
# apenas número inteiros, para calcular 25% deve-se multiplicar o valor por 25 e dividir por 100).

.data
	msg01: .asciiz"Digite seu salário: "
	msg02: .asciiz"Seu salário após o aumento: "
.text
.main
	li $v0, 4
	la $a0, msg01
	syscall
	
	li $v0, 5
	syscall
	
	add $t1, $v0, 0
	
	mul $s1, $t1, 25
	div $s2, $s1, 100
	add $s3, $s2, $t1
	
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 1
	add $a0, $s3, 0
	syscall 