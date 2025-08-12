.data
    m0: .asciiz "Digite o tamanho do vetor: "
    m1: .asciiz "Digite um numero: "
    m3: .asciiz "Soma total: "
    m4: .asciiz "Soma dos positivos: "
    m5: .asciiz "Soma dos negativos: "
   tamanho: .word 0  # Tamanho do vetor
    vetor: .space 400 # Espaço reservado para até 100 inteiros (4 bytes cada)
    soma: .word 0
    valPos: .word 0
    valNeg: .word 0

.text
	li $v0, 4
	la $a0, m0
	syscall
	
	li $v0,5
	syscall
	move $a1,$v0
	
	la $t0, vetor     # Ponteiro para armazenar os números
    	lw $t1, tamanho   # Carrega o tamanho
    	li $t2, 0         # Índice
    
ler_numeros:
    bge $t2, $t1, calcular  # Se já leu todos os números, vai calcular
    
	li $v0, 4
	la $a0, m1
	syscall
	
	li $v0,5
	syscall			# nao usa move $a2,$v0 em pilha, acho
	
	sw $v0, 0($t0)    # Armazena no vetor
    	addi $t0, $t0, 4  # Avança o ponteiro no vetor
    	addi $t2, $t2, 1  # Incrementa o contador
   	j ler_numeros     # Volta para ler o próximo número		
calcular:
    lw $a0, tamanho   # $a0 = tamanho do vetor
    la $a1, vetor     # $a1 = endereço base do vetor
    jal soma_vetor    # Chama a subrotina

    sw $v0, soma      # Soma total
    sw $v1, valPos    # Soma dos positivos
    sw $t0, valNeg    # Soma dos negativos

imprimir_resultados:
	 # Exibir resultados
    li $v0, 4
    la $a0, m3
    syscall
    li $v0, 1
    lw $a0, soma
    syscall

    li $v0, 4
    la $a0, m4
    syscall
    li $v0, 1
    lw $a0, valPos
    syscall

    li $v0, 4
    la $a0,m5
    syscall
    li $v0, 1
    lw $a0, valNeg
    syscall

#encerrar
	li $v0,10
	syscall	
	
soma_vetor:
	addi $sp, $sp, -16
	sw $ra, 12($sp)
    sw $s0, 8($sp)
    sw $s1, 4($sp)
    sw $s2, 0($sp)

    move $s0, $zero  # Contador = 0
    move $s1, $a1    # Ponteiro para vetor
    move $s2, $a0    # Tamanho do vetor

    li $t1, 0  # Soma total
    li $t2, 0  # Soma positivos
    li $t3, 0  # Soma negativos

loop:
    beq $s0, $s2, fim
    lw $t4, 0($s1)
    add $t1, $t1, $t4

    bltz $t4, negativo
    add $t2, $t2, $t4
    j continuar

negativo:
    add $t3, $t3, $t4

continuar:
    addi $s0, $s0, 1
    addi $s1, $s1, 4
    j loop

fim:
    move $v0, $t1  # Soma total
    move $v1, $t2  # Soma positivos
    move $t0, $t3  # Soma negativos

    lw $s2, 0($sp)
    lw $s1, 4($sp)
    lw $s0, 8($sp)
    lw $ra, 12($sp)
    addi $sp, $sp, 16
    jr $ra
 