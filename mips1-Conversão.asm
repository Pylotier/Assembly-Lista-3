# 1.Elaborar um programa que apresente o valor da conversão em real (R$) de um valor lido em
# dólar (US$). O programa deve considerar a cotação do dólar em R$5 (Usar apenas números
# inteiros).

.data
	msg01: .asciiz"Digite a quantidade de reais (R$) para converter a dolares (US$): "
	msg02: .asciiz"O valor da conversão é: "	
.text
.main()
	# Pergunta valor em reais
	li $v0, 4
	la $a0, msg01
	syscall
	
	li $v0 5
	syscall
	
	# Guardar valor de reais
	add $t1, $v0, 0
	
	# Coversão de R$ -> US$
	div $s1, $t1, 5
	
	# Fala a resposta
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 1
	add $a0, $s1, 0
	syscall
	
	