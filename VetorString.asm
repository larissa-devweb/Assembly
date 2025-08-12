.data
string0: .asciiz "Digite tamanho de N: "
string1: .asciiz "Digite valor para o vetor: \n"
string2: .asciiz "Soma dos positivos: "
string3: .asciiz "Soma dos negativos: "
string4: .asciiz "Soma total: "
string5: .asciiz "Média: "
vetor: .space 40  # espaço para 10 inteiros (cada um tem 4 bytes)

.text
.globl main
main:
    li $v0, 4  # imprimir mensagem pedindo N
    la $a0, string0
    syscall

    li $v0, 5  # ler inteiro N
    syscall
    move $a1, $v0  # copiar N para $a1
#mensagem erro/neg/... aqui: Ex: bltz, $a1(negativo) / Beqz $a1(igual a zero)
    # Inicializa ponteiro do vetor
    la $s1, vetor  

    # Inicializa acumuladores
    li $s2, 0  # soma dos positivos
    li $s3, 0  # soma dos negativos
    li $s4, 0  # soma total
    li $s5, 0  # contador de números

teste:
    beqz $a1, SAI_LOOP  # Se N == 0, sai do loop

    li $v0, 4  # imprimir string pedindo valor do vetor
    la $a0, string1
    syscall

    li $v0, 5  # ler inteiro para o vetor
    syscall

    sw $v0, 0($s1)  # guarda na memória
    addi $s1, $s1, 4  # incrementa ponteiro do vetor
    
    add $s4, $s4, $v0  # soma total += valor

    # Verifica se o valor é positivo ou negativo
    bltz $v0, negativo
    add $s2, $s2, $v0  # Se nao for negativo, soma dos positivos += valor
    j continuar

negativo:
    add $s3, $s3, $v0  # soma dos negativos += valor

continuar:
    addi $a1, $a1, -1  # decrementa contador N
    j teste

SAI_LOOP:
    # Exibe "Soma dos positivos"
    li $v0, 4
    la $a0, string2
    syscall
    li $v0, 1  # imprimir soma dos positivos
    move $a0, $s2
    syscall

    # Exibe "Soma dos negativos"
    li $v0, 4
    la $a0, string3
    syscall
    li $v0, 1  # imprimir soma dos negativos
    move $a0, $s3
    syscall

    # Exibe "Soma total"
    li $v0, 4
    la $a0, string4
    syscall
    li $v0, 1  # imprimir soma total
    move $a0, $s4
    syscall

    # Cálculo da média
    div $s4, $s5  # soma total / número de elementos
    mflo $t0      # resultado da divisão
    li $v0, 4
    la $a0, string5
    syscall
    li $v0, 1  # imprimir média
    move $a0, $t0
    syscall

    j Encerra
#fim:
# li $v0, 4
# la $a0, erro
#syscall
Encerra:
    li $v0, 10  # encerrar programa
    syscall
