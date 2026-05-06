# 7.Ler um número inteiro e imprimir a saída da seguinte forma:
# CENTENA = x
# DEZENA = y
# UNIDADE = z
# Exemplo:
# Entrada = 517
# Saída:
# CENTENA = 5
# DEZENA = 1
# UNIDADE = 7
# *Sabe-se que a entrada deve ser um número entre 100 e 999, validar a entrada para que não
# permita números fora deste intervalo
.data
	msg01: .asciiz"Digite um número: "
	msg02: .asciiz"Valor excede 999!\n"
	msg03: .asciiz"Valor menor que 100!\n"
	msgCentena: .asciiz"CENTENA: "
	msgDezena: .asciiz"\nDEZENA: "
	msgUnidade: .asciiz"\nUNIDADE: "
.text
.main
inicio:
	# Valor
	li $v0, 4
	la $a0, msg01
	syscall
	
	li $v0, 5
	syscall
	
	add $t1, $v0, 0

	bge $t1, 1000, valorMaior999
	blt $t1, 100, valorMenor100
	j valorValido
	
valorMaior999:
	li $v0, 4
	la $a0, msg02
	syscall
	j inicio
	
valorMenor100:
	li $v0, 4
	la $a0, msg03
	syscall
	j inicio
	
valorValido:
	add $t1, $v0, 0 # Gurada valor
	
	div $s1, $t1, 100 # CENTENA
	mul $s2, $s1, 100
	sub $s3, $t1, $s2
voltar:
	rem $s4, $s3, 10
	bnez $s4, naoZero
	j continuar
naoZero:
	sub $s3, $s3, 1
	j voltar
continuar:
	div $s4, $s3, 10 # DEZENA
	
	add $s5, $s2, $s3
	sub $s6, $t1, $s5 # UNIDADE
	
	li $v0, 4
	la $a0, msgCentena
	syscall
	
	li $v0, 1
	add $a0, $s1, 0
	syscall
	
	li $v0, 4
	la $a0, msgDezena
	syscall
	
	li $v0, 1
	add $a0, $s4, 0
	syscall
	
	li $v0, 4
	la $a0, msgUnidade
	syscall
	
	li $v0, 1
	add $a0, $s6, 0
	syscall