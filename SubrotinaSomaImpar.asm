# A única mudança do codigo de somar PARES é que inverterá condição beqz para bnez 
#(que verifica se o número não é zero, ou seja, ímpar).
.data
string:  .asciiz "Digite a quantidade de numeros: "    # Mensagem para pedir a quantidade de números
mensagemDigiteNumero: .asciiz "Digite um numero: "      # Mensagem para pedir que o usuário digite cada número
mensagemSoma: .asciiz "A soma dos numeros impares e: "  # Mensagem para exibir a soma dos números ímpares
#ler inteiro 5 é  e imprimir na tela é 1 e tem de estar no a0
.text
.globl main

main:
    # Solicitar a quantidade de números (N)
    li $v0, 4              # Chamada para imprimir string
    la $a0, string         # Carregar o endereço de 'string' para mostrar a mensagem, imprimir istring tbm tem de estar em a0
    syscall

    li $v0, 5              # Chamada para ler um número inteiro
    syscall
    move $t0, $v0          # Armazena quantidade de números em $t0 

    li $t1, 0              # $t1 = soma (inicializa com 0) dos numeros ímpares

    # Loop para ler N números e somar os ímpares
    move $t2, $t0          # Copia quantidade de números de $t0 para $t2 (contador de números)
ler_valores:
    beqz $t2, fim          # Se Numeros == 0, fim do programa

    li $v0, 4              # Chamada para imprimir a mensagem "Digite um numero"
    la $a0, mensagemDigiteNumero
    syscall

    # Ler o número
    li $v0, 5              # Chamada para ler número inteiro
    syscall
    move $t3, $v0          # Armazena o número em $t3

    # Verificar se o número é ímpar
    andi $t4, $t3, 1       # Realiza t3 AND 1 (verifica se o número é ímpar)
    bnez $t4, numero_impar # Se o resultado for diferente de 0, o número é ímpar

    j proximo_numero       # Se não for ímpar, pula para o próximo número

numero_impar:
    add $t1, $t1, $t3      # Soma o número ímpar à soma

proximo_numero:
    sub $t2, $t2, 1        # Decrementa N (número de elementos restantes)
    j ler_valores          # Repete o loop

fim:
    # Imprimir a soma dos números ímpares
    li $v0, 4
    la $a0, mensagemSoma   # Mensagem de soma
    syscall
    move $a0, $t1          # Carrega a soma dos números ímpares em $a0, precisa estra no a0 para mostrar na tela
    li $v0, 1              # Chamada de sistema para imprimir inteiro
    syscall

    # Finaliza o programa
    li $v0, 10             # Chamada padrão de sistema para sair
    syscall
