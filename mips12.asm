.data
    msg_tam: .asciiz "Digite o tamanho do vetor: "
    msg_num: .asciiz "Digite um número: "
    msg_soma: .asciiz "Soma total: "
    msg_pos: .asciiz "Soma dos positivos: "
    msg_neg: .asciiz "Soma dos negativos: "
    msg_media: .asciiz "Média: "
    
    tamanho: .word 0
    vetor:   .space 40   # Espaço para armazenar até 10 inteiros (4 bytes cada)
    soma:    .word 0
    valPos:  .word 0
    valNeg:  .word 0
    media:   .word 0

.text
    li $v0, 4
    la $a0, msg_tam     # Exibe mensagem para inserir o tamanho do vetor
    syscall

    li $v0, 5
    syscall
    sw $v0, tamanho     # Armazena o tamanho do vetor

    la $t0, vetor       # Ponteiro para o vetor
    lw $t1, tamanho     # Carrega tamanho do vetor
    li $t2, 0           # Contador i = 0

# Leitura dos valores do usuário
ler_valores:
    beq $t2, $t1, calcular_soma  # Se i == tamanho, vai calcular soma

    li $v0, 4
    la $a0, msg_num     # Exibe mensagem para inserir um número
    syscall

    li $v0, 5
    syscall
    sw $v0, 0($t0)      # Armazena número no vetor

    addi $t0, $t0, 4    # Avança para próxima posição do vetor
    addi $t2, $t2, 1    # i++
    j ler_valores       # Volta para ler próximo número

# ------------------ Cálculo das somas ------------------
calcular_soma:
    la $t0, vetor       # Ponteiro para vetor
    lw $t1, tamanho     # Carrega tamanho do vetor
    li $t2, 0           # Contador i = 0
    li $t3, 0           # Soma total
    li $t4, 0           # Soma positivos
    li $t5, 0           # Soma negativos

loop:		
    beq $t2, $t1, fim   # Se i == tamanho, termina loop

    lw $t6, 0($t0)      # Carrega valor do vetor
    add $t3, $t3, $t6   # Soma total

    bltz $t6, negativo  # Se for negativo, pula
    add $t4, $t4, $t6   # Soma positivos
    j continuar

negativo:
    add $t5, $t5, $t6   # Soma negativos

continuar:
    addi $t2, $t2, 1    # i++
    addi $t0, $t0, 4    # Avança no vetor
    j loop

fim:
    sw $t3, soma        # Armazena soma total
    sw $t4, valPos      # Armazenando soma dos positivos
    sw $t5, valNeg      # Armazenando soma dos negativos

    # Cálculo da média
    lw $t3, soma        # Carrega soma total
    lw $t1, tamanho     # Carrega tamanho do vetor
    div $t3, $t1        # Realiza a divisão (soma / tamanho)
    mflo $t3            # Move o resultado (quociente) para $t3
    sw $t3, media       # Armazena a média

    # Exibe "Soma total"
    li $v0, 4
    la $a0, msg_soma
    syscall

    # Exibe valor da soma total
    li $v0, 1
    lw $a0, soma
    syscall

    # Nova linha
    li $v0, 11
    li $a0, 10
    syscall

    # Exibe "Soma dos positivos"
    li $v0, 4
    la $a0, msg_pos
    syscall

    # Exibe valor da soma dos positivos
    li $v0, 1
    lw $a0, valPos
    syscall

    # Nova linha
    li $v0, 11
    li $a0, 10
    syscall

    # Exibe "Soma dos negativos"
    li $v0, 4
    la $a0, msg_neg
    syscall

    # Exibe valor da soma dos negativos
    li $v0, 1
    lw $a0, valNeg
    syscall

    # Nova linha
    li $v0, 11
    li $a0, 10
    syscall

    # Exibe "Média"
    li $v0, 4
    la $a0, msg_media
    syscall

    # Exibe valor da média
    li $v0, 1
    lw $a0, media
    syscall

    # Finaliza programa
    li $v0, 10
    syscall
