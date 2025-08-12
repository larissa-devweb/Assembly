.data
string0: .asciiz "Digite um valor para N: "
string1: .asciiz "Erro, numero negativo\n"
string2: .asciiz "Digite um valor: "
string3: .asciiz "SP: "
string4: .asciiz "QP: "
string5: .asciiz "SI: "
string6: .asciiz "QI: "
string7: .asciiz "Todos: "
newline: .asciiz "\n"

.text
.globl main

main:
    # Pedir N
    li $v0, 4
    la $a0, string0
    syscall

    # Ler N
    li $v0, 5
    syscall
    move $s0, $v0  # Guardar N

    # Verificar se N é negativo
    blt $s0, $zero, erro

    # Inicializar variáveis
    li $s1, 0  # SP (Soma dos pares)
    li $s2, 0  # QP (Quantidade de pares)
    li $s3, 0  # SI (Soma dos ímpares)
    li $s4, 0  # QI (Quantidade de ímpares)
    li $s5, 0  # ST (Soma total)

    # Ler os números e empilhar
    li $t1, 0  # Contador do loop
loop_leitura:
    beq $t1, $s0, loop_processa  # Se já leu N valores, vai para o processamento

    # Pedir valor
    li $v0, 4
    la $a0, string2
    syscall

    # Ler número
    li $v0, 5
    syscall
    move $t0, $v0  # Guardar número lido

    # PUSH na pilha
    addi $sp, $sp, -4
    sw $t0, 0($sp)

    # Somar ao total ST
    add $s5, $s5, $t0

    # Incrementar contador
    addi $t1, $t1, 1
    j loop_leitura

# Desempilhar (POP) e processar os números
loop_processa:
    beq $t1, $zero, exibir_resultados  # Se não há mais números, exibe os resultados

    # POP
    lw $t0, 0($sp)  # Pegar o valor do topo da pilha
    addi $sp, $sp, 4  # Liberar espaço

    # Verificar paridade
    rem $t2, $t0, 2  # Resto da divisão por 2
    beq $t2, $zero, eh_par

    # ÍMPAR
    add $s3, $s3, $t0  # Soma dos ímpares
    addi $s4, $s4, 1    # Contador de ímpares
    j proximo_valor

eh_par:
    add $s1, $s1, $t0  # Soma dos pares
    addi $s2, $s2, 1    # Contador de pares

proximo_valor:
    addi $t1, $t1, -1
    j loop_processa

# Exibir resultados
exibir_resultados:
    li $v0, 4
    la $a0, string3
    syscall
    li $v0, 1
    move $a0, $s1  # SP
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 4
    la $a0, string4
    syscall
    li $v0, 1
    move $a0, $s2  # QP
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 4
    la $a0, string5
    syscall
    li $v0, 1
    move $a0, $s3  # SI
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 4
    la $a0, string6
    syscall
    li $v0, 1
    move $a0, $s4  # QI
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 4
    la $a0, string7
    syscall
    li $v0, 1
    move $a0, $s5  # ST
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    j fim

# Se N for negativo
erro:
    li $v0, 4
    la $a0, string1
    syscall

fim:
    li $v0, 10
    syscall
