.data
    newline: .asciiz "\n"

.text
.globl main

main:
    li $t0, 10           # Carrega o número 10
    li $t1, 20           # Carrega o número 20

    # Empilhar (PUSH)
    addi $sp, $sp, -4    # Move stack pointer (reserva espaço)
    sw $t0, 0($sp)       # Armazena 10 na pilha

    addi $sp, $sp, -4    # Move stack pointer (reserva espaço)
    sw $t1, 0($sp)       # Armazena 20 na pilha

    # Desempilhar (POP)
    lw $t2, 0($sp)       # Pega o último valor (20)
    addi $sp, $sp, 4     # Libera espaço na pilha

    lw $t3, 0($sp)       # Pega o primeiro valor (10)
    addi $sp, $sp, 4     # Libera espaço na pilha

    # Imprimir os valores desempilhados
    li $v0, 1            # Chamada de sistema para imprimir inteiro
    move $a0, $t2        # Passa o valor de $t2 (20)
    syscall

    li $v0, 4            # Chamada de sistema para imprimir nova linha
    la $a0, newline
    syscall

    li $v0, 1            # Chamada de sistema para imprimir inteiro
    move $a0, $t3        # Passa o valor de $t3 (10). Nao entendi pq a0, devi ser a1
    syscall

    # Encerrar programa
    li $v0, 10           # Chamada de sistema para finalizar o programa
    syscall
