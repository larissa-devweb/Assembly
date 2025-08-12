.data
string0: .asciiz "Digite um valor para N: "
string1: .asciiz "Erro, número negativo\n"
string2: .asciiz "Digite um valor para o vetor:\n"
string3: .asciiz "SP: " 
string4: .asciiz "QP: "
string5: .asciiz "SI: "
string6: .asciiz "QI: "
string7: .asciiz "Soma de todos os elementos: " 
vetor: .space 40  # Espaço para até 10 inteiros (cada um ocupa 4 bytes)

.text
main:
    # Exibir mensagem pedindo N
    li $v0, 4
    la $a0, string0
    syscall

    # Ler inteiro N
    li $v0, 5
    syscall
    move $s0, $v0  # Copiar N para $s0, mas eu usaria $a1 

    # Se N < 0, imprime erro e finaliza
    bltz $s0, erro

    # Inicializa ponteiro para o vetor
    la $s1, vetor  

    # Inicializa acumuladores
    li $s2, 0  # SP (soma dos pares)
    li $s3, 0  # QP (quantidade de pares)
    li $s4, 0  # SI (soma dos ímpares)
    li $s5, 0  # QI (quantidade de ímpares)
    li $s6, 0  # ST (soma total)

    # Loop para ler N números
loop_leitura:
    # Verifica se N chegou a zero/terminou de ler vetor
    blez $s0, imprimir_resultados #pode ser beqz 

    # Exibir mensagem pedindo valor do vetor
    li $v0, 4
    la $a0, string2
    syscall

    # Ler número do vetor
    li $v0, 5
    syscall

    # Armazenar valor no vetor, que ta em s1 
    sw $v0, 0($s1)
    addi $s1, $s1, 4  # Avança para próxima posição no vetor

    # Atualizar soma total
    add $s6, $s6, $v0

    # Verificar se é par ou ímpar
    rem $t1, $v0, 2  # Calcula resto da divisão por 2

    beq $t1, $zero, eh_par  # Se resto for zero, é par

    # Caso seja ímpar
    add $s4, $s4, $v0  # Acumula SI
    addi $s5, $s5, 1   # Incrementa contador de ímpares (QI)
    j decrementa_n

eh_par:
    add $s2, $s2, $v0  # Acumula SP
    addi $s3, $s3, 1   # Incrementa contador de pares (QP)

decrementa_n:
    addi $s0, $s0, -1  # Decrementa N
    j loop_leitura

# Exibir resultados
imprimir_resultados:
    # Exibir SP
    li $v0, 4
    la $a0, string3
    syscall
    li $v0, 1
    move $a0, $s2
    syscall
    li $v0, 11  # Imprimir nova linha
    li $a0, '\n'
    syscall

    # Exibir QP
    li $v0, 4
    la $a0, string4
    syscall
    li $v0, 1
    move $a0, $s3
    syscall
    li $v0, 11
    li $a0, '\n'
    syscall

    # Exibir SI
    li $v0, 4
    la $a0, string5
    syscall
    li $v0, 1
    move $a0, $s4
    syscall
    li $v0, 11
    li $a0, '\n'
    syscall

    # Exibir QI
    li $v0, 4
    la $a0, string6
    syscall
    li $v0, 1
    move $a0, $s5
    syscall
    li $v0, 11
    li $a0, '\n'
    syscall

    # Exibir ST
    li $v0, 4
    la $a0, string7
    syscall
    li $v0, 1
    move $a0, $s6
    syscall
    li $v0, 11
    li $a0, '\n'
    syscall

    # Finalizar programa
    li $v0, 10
    syscall

erro:
    # Exibir mensagem de erro
    li $v0, 4
    la $a0, string1
    syscall

    # Finalizar programa
    li $v0, 10
    syscall
