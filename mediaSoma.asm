.data
msg1:   .asciiz "Digite um número: "  
msg2:   .asciiz "A soma total é: "  
msg3:   .asciiz "A média é: "  
vetor: .word 10    # Quantidade de números a serem lidos

.text
main:
ler_numeros:
    li $v0, 4
    la $a0, msg1
    syscall
 # Lê um número inteiro
    li $v0, 5
    syscall
    
    li $t0, 0          # Inicializa contador (i = 0)
    li $t1, 0          # Inicializa soma total (soma = 0)
    lw $t2,vetor
    # Soma o número lido à soma total
    add $t1, $t1, $v0  

    # Incrementa o contador
    addi $t0, $t0, 1  

    # Se ainda não leu 10 números, repete o loop
    blt $t0, $t2, ler_numeros

    # Imprime a soma total
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    # Calcula a média
    div $t1, $t2      # soma_total / 10 ou  div $t1, 10
    mflo $t3          # Armazena o resultado da divisão (média)

    # Imprime a mensagem "A média é: "
    li $v0, 4
    la $a0, msg3
    syscall

    # Imprime o valor da média
    li $v0, 1
    move $a0, $t3        
    syscall

    # Finaliza o programa
    li $v0, 10
    syscall
