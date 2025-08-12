.data
    vetor: .word 1, 2, 3, 4, 5   # Vetor de entrada
    tamanho: .word 5              # Tamanho do vetor

.text
    la $t0, vetor                # Carrega o endereço do vetor em $t0
    lw $t1, tamanho              # Carrega o tamanho do vetor em $t1 (5 elementos)
    subi $t1, $t1, 1             # Decremente $t1 para ficar no índice do último elemento
    move $t2, $t0                # Copia o endereço inicial do vetor em $t2
    add $t2, $t2, $t1            # Ajusta $t2 para apontar para o último elemento

inverter:
    bge $t0, $t2, fim            # Se $t0 >= $t2, termina o loop (os ponteiros se cruzaram)
    
    # Troca os valores de vetor[$t0] e vetor[$t2]
    lw $t3, 0($t0)               # Carrega o valor de vetor[$t0] em $t3
    lw $t4, 0($t2)               # Carrega o valor de vetor[$t2] em $t4
    sw $t3, 0($t2)               # Armazena o valor de $t3 (vetor[$t0]) em vetor[$t2]
    sw $t4, 0($t0)               # Armazena o valor de $t4 (vetor[$t2]) em vetor[$t0]

    addi $t0, $t0, 4             # Avança $t0 para o próximo elemento
    addi $t2, $t2, -4            # Retrocede $t2 para o elemento anterior
    j inverter                   # Repete o loop

fim:
    # Fim do programa
    li $v0, 10                   # Chamada de sistema para terminar o programa
    syscall
