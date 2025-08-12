#mostrar na tela impares e pares
#$t5 ? Contador de números pares
#$t6 ? Contador de números ímpares
.data
string:  .asciiz "Digite a quantidade de numeros: "        # Mensagem para pedir a quantidade de números
mensagemDigiteNumero: .asciiz "Digite um numero: "          # Mensagem para pedir que o usuário digite cada número
mensagemPares: .asciiz "Quantidade de numeros pares: "      # Mensagem para exibir a quantidade de pares
mensagemImpares: .asciiz "Quantidade de numeros impares: "  # Mensagem para exibir a quantidade de ímpares

.text
.globl main

main:
    # Solicitar a quantidade de números (N)
    li $v0, 4              # Chamada para imprimir string
    la $a0, string         # Carregar o endereço de 'string' para mostrar a mensagem
    syscall

    li $v0, 5              # Chamada para ler um número inteiro
    syscall
    move $t0, $v0          # Armazena quantidade de números em $t0 

    li $t5, 0              # Inicializa contador de números pares
    li $t6, 0              # Inicializa contador de números ímpares

    # Loop para ler N números e contar os pares e ímpares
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

    # Verificar se o número é par ou ímpar
    andi $t4, $t3, 1       # Realiza t3 AND 1 (verifica se o número é ímpar)
    bnez $t4, numero_impar # Se o resultado for diferente de 0, é ímpar

    # Se for par
    addi $t5, $t5, 1       # Incrementa o contador de pares
    j proximo_numero

numero_impar:
    addi $t6, $t6, 1       # Incrementa o contador de ímpares

proximo_numero:
    sub $t2, $t2, 1        # Decrementa N (número de elementos restantes)
    j ler_valores          # Repete o loop

fim:
    # Imprimir a quantidade de números pares
    li $v0, 4
    la $a0, mensagemPares   # Mensagem de quantidade de pares
    syscall
    move $a0, $t5          # Carrega a quantidade de pares em $a0
    li $v0, 1              # Chamada de sistema para imprimir inteiro
    syscall

    # Nova linha para separar os resultados
    li $v0, 11
    li $a0, 10
    syscall

    # Imprimir a quantidade de números ímpares
    li $v0, 4
    la $a0, mensagemImpares # Mensagem de quantidade de ímpares
    syscall
    move $a0, $t6          # Carrega a quantidade de ímpares em $a0
    li $v0, 1              # Chamada de sistema para imprimir inteiro
    syscall

    # Finaliza o programa
    li $v0, 10             # Chamada padrão de sistema para sair
    syscall
