.data
    tamanho: .word 12
    vetor:   .word 4, -2, 33, 52, 1, 17, 11, 7, 90, -7, 8, -13
    soma:    .word
    valPos:  .word
    valNeg:  .word

.text
    # Carregar valores do vetor e tamanho
    lw $a0, tamanho   # $a0 = tamanho do vetor
    la $a1, vetor     # $a1 = endereço base do vetor
    
    # Chamar subrotina para calcular somas
    jal soma_vetor  

    # Armazena os resultados na memória
    sw $v0, soma      # Soma total
    sw $v1, valPos    # Soma dos positivos
    sw $t0, valNeg    # Soma dos negativos

    # Encerrar o programa
    li $v0, 10        
    syscall

# ---------------- Subrotina soma_vetor -----------------
soma_vetor:
    # Salvar registradores na pilha (push)
    addi $sp, $sp, -16  # Aloca espaço na pilha
    sw $ra, 12($sp)     # Salva endereço de retorno
    sw $s0, 8($sp)      # Salva $s0 (contador)
    sw $s1, 4($sp)      # Salva $s1 (endereço do vetor)
    sw $s2, 0($sp)      # Salva $s2 (tamanho)

    move $s0, $zero     # Contador = 0
    move $s1, $a1       # Ponteiro para vetor
    move $s2, $a0       # Tamanho do vetor

    li $t1, 0           # contador = 0 para Soma total
    li $t2, 0           #contador = 0 para  Soma dos positivos
    li $t3, 0           # contador = 0 para Soma dos negativos

loop:
    beq $s0, $s2, fim   # Se contador == tamanho, termina

    lw $t4, 0($s1)      # Carrega valores do vetor e guarda em t4
    add $t1, $t1, $t4   # Soma total

    bltz $t4, negativo  # Se for negativo, pula
    add $t2, $t2, $t4   # Soma positivos e guarda em seu contador t2 
    j continuar

negativo:
    add $t3, $t3, $t4   # Soma negativos

continuar:
    addi $s0, $s0, 1    # Incrementa contador
    addi $s1, $s1, 4    # Avança para o próximo elemento
    j loop

fim:
    # Retorna valores nos registradores de retorno
    move $v0, $t1       # Soma total
    move $v1, $t2       # Soma positivos
    move $t0, $t3       # Soma negativos

    # Restaurar registradores da pilha (pop)
    lw $s2, 0($sp)     
    lw $s1, 4($sp)      
    lw $s0, 8($sp)      
    lw $ra, 12($sp)     

    addi $sp, $sp, 16  # Libera espaço da pilha
    jr $ra             # Retorna da subrotina
