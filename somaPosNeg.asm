.data
	tamanho: .word 12
	vetor: 	 .word  4, -2, 33, 52, 1, 17, 11, 7, 90, -7, 8, -13
	soma: 	 .word
	space1:  .space 4
	valPos:  .word
	space2:  .space 4
	valNeg:  .word

.text
	li $t1, 0		#inicializa contador em t1
	lw $t2, tamanho		#inicializa tamanho do vetor em t2
	li $t3, 0		#inicializa soma em t3
	li $t4, 0		#inicializa somaPos em t4
	li $t5, 0		#inicializa somaNeg em t5
	la $s1, vetor 		#$s1 = primeiro endereco do vetor

loop:		
	beq $t1, $t2, fim	#testa se contador chegou ao fim
	lw $t6, 0($s1) 		#$t6 = primeiro valor do vetor = 4
	add $t3, $t3, $t6	#soma os valores do vetor
	slt $t7, $t6, $zero	#testa se valor e menor que zero
	bne $t7, $zero, Neg	#pula para Neg se valor e negativo (zero esta sendo contado como positivo) 
			
Pos:	
	add, $t4, $t4, $t6	#adiciona valor atual do vetor ao valor de positivos
	addi $t1, $t1, 1	#incrementa o contador
	addi $s1, $s1, 4	#incrementa o endereco do vetor
	j loop			#volta ao loop

Neg:
	add, $t5, $t5, $t6 	#adiciona valor atual do vetor ao valor de negativos
	addi $t1, $t1, 1	#incrementa o contador
	addi $s1, $s1, 4	#incrementa o endereco do vetor
	j loop 			#volta ao loop
	
fim:
	sw $t3, soma		#armazena resultado da soma total no espaco reservado no .data
	sw $t4, valPos		#armazena resultado da soma positiva no espaco reservado no .data
	sw $t5, valNeg		#armazena resultado da soma negativa no espaco reservado no .data
