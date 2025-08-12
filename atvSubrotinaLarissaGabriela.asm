.data
string:  .asciiz "Digite a quantidade de numeros: "    # Mensagem para pedir a quantidade de números
mensagemDigiteNumero: .asciiz "Digite um numero: "      # Mensagem para pedir que o usuário digite cada número
mensagemSoma: .asciiz "A soma dos numeros pares e: "    # Mensagem para exibir a soma dos números pares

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

    li $t1, 0              # $t1 = soma (inicializa com 0) dos numeros pares

    # Loop para ler N números e somar os pares
    move $t2, $t0          # Copia quantidades de numeros de t0 para $t2 (contador de números)
ler_valores:
    beqz $t2, fim          # Se Numeros == 0, fim do programa

    li $v0, 4              # Chamada para imprimir a mensagem "Digite um numero"
    la $a0, mensagemDigiteNumero
    syscall

    # Ler o número
    li $v0, 5              # Chamada para ler número inteiro
    syscall
    move $t3, $v0          # Armazena o número em $t3

    # Verificar se o número é par
    andi $t4, $t3, 1       # Realiza t3 AND 1 (verifica se o número é par) , podia fazer divisao com resto 0, mas nao sei prosseguir 
    beqz $t4, numero_par   # Se o resultado for 0, o número é par

    j proximo_numero       # Se não for par, pula para o próximo número

numero_par:
    add $t1, $t1, $t3      # Soma o número par à soma

proximo_numero:
    sub $t2, $t2, 1        # Decrementa N (número de elementos restantes)
    j ler_valores          # Repete o loop

fim:
    # Imprimir a soma dos números pares
    li $v0, 4
    la $a0, mensagemSoma   # Mensagem de soma
    syscall
    move $a0, $t1          # Carrega a soma dos números pares em $a0
    li $v0, 1              # Chamada de sistema para imprimir inteiro
    syscall

    # Finaliza o programa
    li $v0, 10             # Chamada padrão de sistema para sair
    syscall
