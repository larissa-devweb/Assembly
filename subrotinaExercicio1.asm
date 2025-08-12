.data
msg1:   .asciiz "Digite o primeiro número: "  
msg2:   .asciiz "Digite o segundo número: "  
msg3:   .asciiz "Digite o terceiro número: "  
msg4:   .asciiz "A média é: "  
.text
main:
    # Imprime a mensagem e lê o primeiro número
    li $v0, 4            # Código da syscall para imprimir string
    la $a0, msg1         # Carrega a mensagem "Digite o primeiro número:"
    syscall              # Imprime mensagem

    li $v0, 5            # Código da syscall para ler inteiro
    syscall              # Lê um número do usuário
    move $a1, $v0        # Salva o primeiro número em $a1

    # Imprime a segunda mensagem e lê o segundo número
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    move $a2, $v0        # Salva o segundo número em $a2

    # Imprime a terceira mensagem e lê o terceiro número
    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 5
    syscall
    move $a3, $v0        # Salva o terceiro número em $a3

    # Chama a subrotina para calcular a média
    jal media_tres       # Salta para a função media_tres e retorna depois

    move $t5, $v0        # Armazena o retorno da função (média) em $t5

    # Imprime a mensagem "A média é: "
    li $v0, 4
    la $a0, msg4
    syscall

    # Imprime o valor da média
    li $v0, 1
    move $a0, $t5        # Passa o valor da média para imprimir
    syscall

    # Finaliza o programa
    li $v0, 10
    syscall
# ------------------ Subrotina para calcular a média ------------------
media_tres:
    add $t0, $a1, $a2    # Soma os dois primeiros números
    add $t0, $t0, $a3    # Soma o terceiro número
    li $t1, 3            # Define o divisor (3)
    div $t0, $t1         # Divide soma por 3
    mflo $v0             # Armazena o resultado da divisão em $v0 (valor de retorno)
    jr $ra               # Retorna para a chamada da função
