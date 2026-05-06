# 6.Escreva um programa que pergunte dois números e indique se são iguais ou diferentes. Caso
# sejam diferentes, mostre o maior e o menor (nesta ordem).
.data
	msg01: .asciiz"Digite o 1° valor: "
	msg02: .asciiz"Digite o 2° valor: "
	msgIguais: .asciiz"Os digitos são iguais!"
	msgDiferentes: .asciiz"Os digitos são diferente!\n"
	msgDiferentesMaior: .asciiz"Maior número: "	
	msgDiferentesMenor: .asciiz"\nMenor número: "		
.text
.main
	# 1° VALOR
	li $v0, 4
	la $a0, msg01
	syscall
	
	li $v0, 5
	syscall
	
	add $t1, $v0, 0 # Guardar 1° valor
	
	# 2° VALOR
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 5
	syscall
	
	add $t2, $v0, 0 # Guardar 2° valor
	
	bne $t1, $t2, comparar
	j iguais
	
comparar:
	bgt $t1, $t2, mudaValor
	add $s1, $t2, 0 # MAIOR NÚMERO
	add $s2, $t1, 0 # MENOR NUMERO
	j continuar
	
mudaValor:
	add $s1, $t1, 0 # MAIOR NÚMERO
	add $s2, $t2, 0 # MENOR NUMERO
	
continuar:
	li $v0, 4
	la $a0, msgDiferentes
	syscall
	
	la $a0, msgDiferentesMaior
	syscall
	
	li $v0, 1
	add $a0, $s1, 0
	syscall
	
	li $v0, 4
	la $a0, msgDiferentesMenor
	syscall
	
	li $v0, 1
	add $a0, $s2, 0
	syscall
	j fim
iguais:
	li $v0, 4
	la $a0, msgIguais
	syscall
	
fim: