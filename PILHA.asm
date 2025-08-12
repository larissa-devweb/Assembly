#O programa pede ao usuário para digitar dois números.
#Esses números são armazenados na pilha usando PUSH (reduz sp e usa sw).
#Depois, os números são removidos da pilha usando POP (usa lw e soma sp de volta).
#A soma dos dois números é calculada e exibida na tela.
.data
msg1: .asciiz "Digite o primeiro número: "
msg2: .asciiz "Digite o segundo número: "
msg3: .asciiz "A soma dos números é: "

.text
main:
    # Pedir primeiro número
    li $v0, 4          # Código para imprimir string
    la $a0, msg1       # Carrega mensagem
    syscall            # Exibe mensagem

    li $v0, 5          # Código para ler inteiro
    syscall            # Lê número
    move $a1, $v0      # Armazena em $t0

    # Empilhar primeiro número (PUSH)
    addi $sp, $sp, -4  # Move stack pointer (reserva espaço na pilha)
    sw $a1, 0($sp)     # Armazena $t0 na pilha

    # Pedir segundo número
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    move $a2, $v0      # Armazena em $t1

    # Empilhar segundo número (PUSH)
    addi $sp, $sp, -4  # Move stack pointer (reserva espaço na pilha)
    sw $a2, 0($sp)     # Armazena $t1 na pilha

    # Desempilhar segundo número (POP)
    lw $a2, 0($sp)     # Recupera valor do topo da pilha
    addi $sp, $sp, 4   # Ajusta stack pointer (remove valor da pilha)

    # Desempilhar primeiro número (POP)
    lw $t0, 0($sp)     # Recupera o segundo número armazenado
    addi $sp, $sp, 4   # Ajusta stack pointer

    # Soma os valores
    add $t2, $a1, $a2  # $t2 = $t0 + $t1

    # Exibir mensagem de resultado
    li $v0, 4
    la $a0, msg3
    syscall

    # Exibir soma
    li $v0, 1
    move $a0, $t2
    syscall

    # Finalizar programa
    li $v0, 10
    syscall

