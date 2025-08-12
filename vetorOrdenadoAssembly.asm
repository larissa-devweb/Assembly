.data
    vetor: .word 1, 3, 5, 7, 9, 10, 12, 15, 18, 20  # Exemplo de vetor ordenado
    flag:  .word 0  # Flag para armazenar se o vetor está ordenado (0 ou 1)

.text
    la $t1, vetor          # Carrega o endereço do vetor em $t1
    li $t0, 1              # Assume que o vetor está ordenado, então define $t0 = 1 (flag)
    li $t2, 9              # Número de elementos - 1 (já que o vetor tem 10 elementos)
    
verifica_ordem:
    lw $t3, 0($t1)         # Carrega o valor do vetor na posição $t1 em $t3 (vetor[i])
    lw $t4, 4($t1)         # Carrega o valor do próximo elemento em $t4 (vetor[i+1])
    
    bge $t3, $t4, nao_ordenado  # Se vetor[i] >= vetor[i+1], o vetor não está ordenado

    addi $t1, $t1, 4       # Avança para o próximo elemento do vetor
    subi $t2, $t2, 1       # Decrementa o contador
    bnez $t2, verifica_ordem # Se não chegou ao final do vetor, continua verificando
    
    j fim                  # Se o vetor estiver ordenado, vai para o final

nao_ordenado:
    li $t0, 0              # Se vetor não estiver ordenado, define $t0 = 0 (flag)

fim:
    sw $t0, flag           # Armazena o valor de $t0 (1 ou 0) na variável flag
