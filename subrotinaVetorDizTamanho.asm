#Pergunta ao usuário quantos números ele deseja inserir.
#Lê os números digitados e os armazena dinamicamente no vetor.
#Chama a subrotina para inverter o vetor.
#Exibe o vetor invertido na tela.
.data
    mensagemTam: .asciiz "Digite o tamanho do vetor: "  
    mensagemNum: .asciiz "Digite um numero: "  
    mensagemVetor: .asciiz "Vetor invertido: "  
    espaco: .space 100      # Reserva espaço inicial (pode ser ajustado)

.text
.globl main

main:
    # Pergunta o tamanho do vetor
    li $v0, 4               
    la $a0, mensagemTam      
    syscall  

    # Lê o tamanho do vetor
    li $v0, 5               
    syscall  
    move $t1, $v0           # Armazena o tamanho em $t1

    # Multiplica o tamanho por 4 para alocar espaço (cada int = 4 bytes)
    sll $t2, $t1, 2          # $t2 = tamanho * 4

    # Reserva espaço dinamicamente
    li $v0, 9                # Chamada de syscall sbrk (aloca memória)
    move $a0, $t2            # Passa tamanho necessário
    syscall  
    move $t0, $v0            # Endereço do vetor alocado dinamicamente

    # Lê os números do usuário e os armazena no vetor
    move $t3, $t1           # Copia tamanho para contador

ler_numeros:
    beqz $t3, inverter      # Se todos os números foram lidos, vai inverter

    li $v0, 4              
    la $a0, mensagemNum     
    syscall                 

    li $v0, 5              
    syscall                 
    sw $v0, 0($t0)          # Armazena número no vetor

    addi $t0, $t0, 4        # Avança para o próximo índice
    subi $t3, $t3, 1        # Decrementa contador
    j ler_numeros           # Lê próximo número

# ------------------ CHAMA A SUBROTINA PARA INVERTER ------------------
inverter:
    sub $t0, $t0, $t2       # Retorna o ponteiro ao início do vetor
    jal inverter_vetor      # Chama a subrotina para inverter

    # Exibe o vetor invertido
    li $v0, 4
    la $a0, mensagemVetor
    syscall

    jal exibir_vetor        # Chama a subrotina para imprimir o vetor

    # Finaliza o programa
    li $v0, 10
    syscall

# ------------------ SUBROTINA PARA INVERTER O VETOR ------------------
inverter_vetor:
    move $t2, $t0           # Copia endereço do vetor
    move $t3, $t1           # Copia tamanho do vetor
    subi $t3, $t3, 1        # Ajusta índice do último elemento
    sll $t3, $t3, 2         # Multiplica por 4 (tamanho dos elementos)
    add $t3, $t2, $t3       # Ajusta $t3 para apontar para o último elemento

loop_inverter:
    bge $t2, $t3, fim_inversao  # Se os ponteiros se cruzam, termina

    move $a0, $t2           # Passa endereço de vetor[$t2]
    move $a1, $t3           # Passa endereço de vetor[$t3]
    jal trocar_elementos    # Chama a subrotina de troca

    addi $t2, $t2, 4        # Avança início
    addi $t3, $t3, -4       # Retrocede fim
    j loop_inverter         # Repete

fim_inversao:
    jr $ra                  # Retorna

# ------------------ SUBROTINA PARA TROCAR DOIS ELEMENTOS ------------------
trocar_elementos:
    lw $t4, 0($a0)          # Carrega vetor[$a0] em $t4
    lw $t5, 0($a1)          # Carrega vetor[$a1] em $t5
    sw $t4, 0($a1)          # Salva $t4 em vetor[$a1]
    sw $t5, 0($a0)          # Salva $t5 em vetor[$a0]
    jr $ra                  # Retorna

# ------------------ SUBROTINA PARA EXIBIR O VETOR ------------------
exibir_vetor:
    move $t2, $t0           # Endereço inicial do vetor
    move $t3, $t1           # Copia tamanho do vetor

print_loop:
    beqz $t3, fim_exibir    # Se já exibiu todos, termina

    lw $a0, 0($t2)          # Carrega valor do vetor
    li $v0, 1               # Chamada de impressão
    syscall

    li $a0, 32              # Espaço entre números (ASCII 32)
    li $v0, 11
    syscall

    addi $t2, $t2, 4        # Avança para o próximo elemento
    subi $t3, $t3, 1        # Decrementa contador
    j print_loop            # Continua imprimindo

fim_exibir:
    li $a0, 10              # Nova linha (ASCII 10)
    li $v0, 11
    syscall
    jr $ra                  # Retorna
