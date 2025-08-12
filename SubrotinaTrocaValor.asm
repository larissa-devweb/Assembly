.data
    vetor: .word 1, 2, 3, 4, 5   # Vetor de entrada
    tamanho: .word 5             # Tamanho do vetor

.text
    la $t0, vetor                # Carrega o endereço do vetor em $t0
    lw $t1, tamanho              # Carrega o tamanho do vetor em $t1 (5 elementos)

    jal inverter_vetor            # Chama a subrotina para inverter o vetor

    # Fim do programa
    li $v0, 10                   
    syscall

# ------------------ SUBROTINA PARA INVERTER O VETOR ------------------
#Em Assembly MIPS, cada inteiro ocupa 4 bytes na memória. Como os endereços na memória são em bytes, 
#precisamos multiplicar o índice por 4 para acessar corretamente cada elemento.
#Se tentássemos acessar vetor[1] apenas com 1 (sem multiplicar), estaríamos pegando o byte 1

#SOBRE ADD: Em MIPS, um vetor na memória é uma sequência contínua de elementos. 
#Para acessar o próximo elemento, basta somar 4 ao endereço atual.
#SOBRE SUBI: subi é usada para ajustar índices e endereços de memória. 
inverter_vetor:
    subi $t1, $t1, 1             # Ajusta $t1 para índice do último elemento
    move $t2, $t0                # Copia o endereço inicial do vetor em $t2
    sll $t1, $t1, 2              # Multiplica $t1 por 4 para obter deslocamento em bytes
    add $t2, $t2,4            # Ajusta $t2 para apontar para o último elemento, somando 4. Poderia usar  $t1 tbm, que tem valor 4

loop_inverter:
    bge $t0, $t2, fim    # Se $t0 >= $t2, termina o loop e BGE é CONDICIONAL PARA um valor for maior ou igual a outro. 

    # Chama subrotina para trocar os elementos
    move $a0, $t0                # Passa endereço de vetor[$t0] como argumento
    move $a1, $t2                # Passa endereço de vetor[$t2] como argumento
    jal trocar_elementos         # Chama a subrotina de troca

    addi $t0, $t0, 4             # Avança $t0 para o próximo elemento
    addi $t2, $t2, -4            # Retrocede $t2 para o elemento anterior
    j loop_inverter              # Repete o loop

fim:
    jr $ra                       # Retorna para a chamada anterior

# ------------------ SUBROTINA PARA TROCAR DOIS ELEMENTOS ------------------
trocar_elementos:
    lw $t3, 0($a0)               # Carrega o valor de vetor[$a0] em $t3
    lw $t4, 0($a1)               # Carrega o valor de vetor[$a1] em $t4
    sw $t3, 0($a1)               # Armazena o valor de $t3 em vetor[$a1]
    sw $t4, 0($a0)               # Armazena o valor de $t4 em vetor[$a0]
    jr $ra                       # Retorna para a chamada anterior
