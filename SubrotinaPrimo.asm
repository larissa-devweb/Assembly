.data
string1: .asciiz "Digite um número: "
string2: .asciiz "O número é primo."
string3: .asciiz "O número não é primo."

.text
main:
    # Solicitar ao usuário para digitar um número
    li $v0, 4               # Chamada de sistema para imprimir string
    la $a0, string1         # Endereço da string "Digite um número: "
    syscall                 # Imprimir string

    li $v0, 5               # Chamada de sistema para ler um inteiro
    syscall                 # Ler número
    move $a1, $v0           # Armazenar o número em $a1

    # Chamar a subrotina para verificar se o número é primo
    jal eh_primo           # Chamar a subrotina is_prime

    # Se o número for primo (retorno em $v0 == 1)
    beq $v0, $zero, nao_primo # Se não for primo, pular para a parte "não é primo"
    
    # Se for primo, imprimir a mensagem "O número é primo"
    li $v0, 4               # Chamada de sistema para imprimir string
    la $a0, string2         # Endereço da string "O número é primo."
    syscall                 # Imprimir string
    j fim                 # Pular para o final do programa

nao_primo:
    # Se o número não for primo, imprimir a mensagem "O número não é primo"
    li $v0, 4               # Chamada de sistema para imprimir string
    la $a0, string3         # Endereço da string "O número não é primo."
    syscall                 # Imprimir string

fim:
    # Finalizar o programa
    li $v0, 10              # Chamada de sistema para terminar o programa
    syscall                 # Finalizar

# --------------------- Subrotina is_prime ---------------------
# Verifica se o número é primo
eh_primo:
    # Checar se o número é menor que 2
    blt $a1, 2, nao_primo   # Se $a0 (número) for menor que 2, não é primo

    # Inicializar divisor para 2
    li $t0, 2               # $t0 = 2, primeiro divisor

loop:
    # Verificar se o número é divisível por $t0
    divu $a1, $t0           # Dividir número por divisor
    mfhi $t1                # Armazenar o resto da divisão em $t1

    beq $t1, $zero, nao_primo # Se o resto for 0, não é primo, pular para not_prime

    # Verificar se divisor é maior que a raiz quadrada de $a0
    mul $t2, $t0, $t0       # Calcular divisor * divisor
    bgt $t2, $a0, eh_primo_end # Se divisor * divisor > número, é primo

    # Incrementar divisor
    addi $t0, $t0, 1        # $t0 = $t0 + 1
    j loop            # Repetir o loop

eh_primo_end:
    # Se chegou aqui, o número é primo
    li $v0, 1               # Retornar 1 (verdadeiro) para indicar que é primo
    jr $ra                  # Retornar para a função principal

nao_primo:
    # Se não for primo, retornar 0
    li $v0, 0               # Retornar 0 (falso)
    jr $ra                  # Retornar para a função principal
