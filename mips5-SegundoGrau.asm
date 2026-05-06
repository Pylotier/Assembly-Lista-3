# 5.Escreva um programa que pergunte os coeficientes de uma equação de segundo grau (A, B e
# C) e:
# a) se DELTA for maior que zero: imprima “DUAS RAÍZES REAIS”;
# b) se DELTA for igual a zero: imprima apenas “UMA RAÍZ REAL”;
# c) se DELTA menor que zero: imprima a mensagem “NÃO EXISTEM RAÍZES REAIS”.
# (Não é necessário calcular as raízes caso existam).
.data
	msg01: .asciiz"Digite o valor do coeficiente A: "
	msg02: .asciiz"Digite o valor do coeficiente B: "
	msg03: .asciiz"Digite o valor do coeficiente C: "
	msgNaoExiste: .asciiz"Não existe raízes"
	msgUmaRaiz: .asciiz"Existe 1 raíz, resultado: "
	msgDuasRaizesX1: .asciiz"Existe 2 raíz, resultado de x1 (SUBTRAÇÃO): "
	msgDuasRaizesX2: .asciiz"\nresultado de x2 (ADIÇÃO): "
.text
.main
	#Peguntar o coeficiente A
	li $v0, 4
	la $a0, msg01
	syscall
	
	li $v0, 5
	syscall
	
	add $t1, $v0, 0 # Gurada coefiencia A
	
	#Peguntar o coeficiente B
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 5
	syscall
	
	add $t2, $v0, 0 # Gurada coefiencia B
	
	#Peguntar o coeficiente C
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 5
	syscall
	
	add $t3, $v0, 0 # Gurada coefiencia C
	
	# Formula: (-B+- sqr(B*B-4*A*C) )/2*A
	
	# Processo do DELTA
	mul $s1, $t2, $t2 # R1 = B*B
	
	mul $s2, $t1, $t3 # R2 = A*C
	mul $s3, $s2, 4 # R3 = R2*4
	
	sub $s4, $s1, $s3 # R1-R3
	
	bltz $s4, semRaiz
	beqz $s4, umaRaiz
	j duasRaizes
semRaiz:
	li $v0, 4
	la $a0, msgNaoExiste
	syscall
	j fim
umaRaiz:
	# Formula: -B/2*A
	
	mul $s5, $t2, -1 # B -> -B
	mul $s6, $t1, 2 # 2*A
	div $s7, $s5, $s6  # Divisão dos calculos acima
	
	li $v0, 4
	la $a0, msgUmaRaiz
	syscall
	
	li $v0, 1
	add $a0, $s7, 0
	syscall
	j fim
duasRaizes:
	# Formula: (-B+-DELTA)/2*A
	mul $s5, $t2, -1 # B -> -B
	mul $s6, $t1, 2 # 2*A
	
	# SUBTRAÇÃO
	sub $t5, $s5, $s4 # R1 = -B-DELTA
	div $t5, $t5, $s6 # R2 = R1/2*A
	
	# ADIÇÃO
	add $t6, $s5, $s4 # R1 = -B+DELTA
	div $t6, $t6, $s6 # R2 = R1/2*A
	
	li $v0, 4
	la $a0, msgDuasRaizesX1
	syscall
	
	li $v0, 1
	add $a0, $t5, 0
	syscall
	
	li $v0, 4
	la $a0, msgDuasRaizesX2
	syscall
	
	li $v0, 1
	add $a0, $t6, 0
	syscall
fim:
