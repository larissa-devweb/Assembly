.data
string: .asciiz "Gosto muito do meu professor de AOC-I."  # String de entrada

.text
    la $t0, string        # Carrega o endereço de memória da string em $t0
    loop:
        lb $t1, 0($t0)     # Carrega 0 da string
        beqz $t1, fim       #  BEQZ Verifica se um registrador � igual a zero,neste caso , o fim da string ,se for,  sai do loop.
        beq $t1, 32, next   # Se for um espa�o (ASCII 32), pula para a próxima iteração
        addi $t0, $t0, 1    # Se não for espaço, avança para o proximo caractere
        j loop              # Continua o loop

    next:
        addi $t0, $t0, 1    # Avança o ponteiro para o próximo caractere
        j loop              # Continua o loop

    fim:
        li $v0, 4           # C�digo da syscall para imprimir string
        la $a0, string      # Endere�o da string a ser impressa
        syscall
      li $v0, 10 
      syscall
