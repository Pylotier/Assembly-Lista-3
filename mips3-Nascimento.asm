# 3. Crie um programa que lê o mês e o ano de nascimento de uma pessoa e o mês e ano atual.
# Calcule e mostre qual é: a idade da pessoa em meses.
.data
	msg01: .asciiz"Digite seu ano de nascimento: "
	msg02: .asciiz"Digite seu mês de nascimento: "
	msg03: .asciiz"Digite o ano atual: "
	msg04: .asciiz"Digite o mês atual: "
	msgFinal1: .asciiz"Você tem "
	msgFinal2: .asciiz" anos e "
	msgFinal3: .asciiz" meses"
.text
.main
	# Receber ano de nascimento
	li $v0, 4
	la $a0, msg01
	syscall
	
	li $v0, 5
	syscall
	
	add $t1, $v0, 0
	
	# Receber mês de nascimento
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 5
	syscall
	
	add $t2, $v0, 0
	
	# Receber ano atual
	li $v0, 4
	la $a0, msg03
	syscall
	
	li $v0, 5
	syscall
	
	add $t3, $v0, 0
	
	# Receber mês atual
	li $v0, 4
	la $a0, msg04
	syscall
	
	li $v0, 5
	syscall
	
	add $t4, $v0, 0
	
	sub $s1, $t3, $t1 # anoAtual - anoNassci
	
	sub $s2, $t4, $t2 # mesAtual - mesNasci
	
	blt $s2, $zero, consertarMes 
	j fim
	
consertarMes:
	add $s3, $s2, 12
fim:	
	li $v0, 4
	la $a0, msgFinal1
	syscall
	
	li $v0, 1
	add $a0, $s1, 0
	syscall
	
	li $v0, 4
	la $a0, msgFinal2
	syscall
	
	li $v0, 1
	add $a0, $s3, 0
	syscall
	
	li $v0, 4
	la $a0, msgFinal3
	syscall
	