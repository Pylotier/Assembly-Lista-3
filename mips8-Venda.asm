# 8.Escreva um algoritmo que leia (em números inteiros) o valor da compra de um produto da Loja
# Vende Tudo. A loja só vende produtos de valor entre R$1000.00 e R$9999.99 (Que deve ser
# validado na entrada). A loja permite pagar o valor em parcelas fixas. O algoritmo deve ler
# também o valor da parcela a ser paga, que deve ser um valor entre R$100.00 e R$500.00 (Que
# deve ser validado na entrada). O algoritmo, sabendo que a última parcela pode ser de valor
# inferior às anteriores, deve calcular quantas parcelas serão pagas.

.data
	msg01: .asciiz"Digite o valor de compra: "
	msg02: .asciiz"Digite quantas parcelas será feitas: "
	msgMaiorQue1000VALOR: .asciiz"O preço de venda deve ser maior do que 1000 (1 mil)!\n"
	msgMenorQue9999VALOR: .asciiz"O preço de venda deve ser maior do que 10000 (10 mil)!\n"
	msgMaiorQue100PARCELAS: .asciiz"O preço de cada parcela deve ser maior do que 100R$!\n"
	msgMenorQue500PARCELAS: .asciiz"O preço de cada parcela deve ser menor do que 500$!\n"
	msgParcelas: .asciiz"Toal de parcelas: "
	msgParcelasSobra: .asciiz"\nSobrando: "
	Cifrao: .asciiz"R$"
.text
main:
	# Valor de compra
	li $v0, 4
	la $a0, msg01
	syscall
	
	li $v0, 5
	syscall
	
	add $t1, $v0, 0
	
	blt, $t1, 1000, menorQue1000
	bgt, $t1, 9999, maiorQue9999
	j receberParcelas
	
menorQue1000:
	li $v0, 4
	la $a0, msgMaiorQue1000VALOR
	syscall
	j main
	
maiorQue9999:
	li $v0, 4
	la $a0, msgMenorQue9999VALOR
	syscall
	j main
	
receberParcelas:
	# Quantas parcelas
	li $v0, 4
	la $a0, msg02
	syscall
	
	li $v0, 5
	syscall
	
	add $t2, $v0, 0
	
	blt, $t2, 100, menorQue100
	bgt, $t2, 500, maiorQue500
	j continuar
	
menorQue100:
	li $v0, 4
	la $a0, msgMaiorQue100PARCELAS
	syscall
	j receberParcelas
	
maiorQue500:
	li $v0, 4
	la $a0, msgMenorQue500PARCELAS
	syscall
	j receberParcelas
	
continuar:
	add $s1, $t1, 0
voltarEquanto:
	
	add $t3, $t3, 1
	sub $s1, $s1, $t2
	ble $t2, $s1, voltarEquanto
	
	beqz $s1, parcelaPerfeito
	j parcelaResto
	
parcelaPerfeito:
	li $v0, 4
	la $a0, msgParcelas
	syscall
	
	li $v0, 1
	add $a0, $t3, 0
	syscall
	j fim
	
parcelaResto:
	li $v0, 4
	la $a0, msgParcelas
	syscall
	
	li $v0, 1
	add $a0, $t3, 0
	syscall
	
	li $v0, 4
	la $a0, msgParcelasSobra
	syscall
	
	li $v0, 1
	add $a0, $s1, 0
	syscall
	
	li $v0, 4
	la $a0, Cifrao
	syscall
fim: