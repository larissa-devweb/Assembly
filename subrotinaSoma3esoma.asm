    .text
main:
    # Inicializa os valores de X, Y e Z
    li $t0, 150   # X = 150
    li $t1, 230   # Y = 230
    li $t2, 991   # Z = 991
    li $t3, 0     # R = 0

    # Chama soma3n(X, Y, Z)
    move $a0, $t0  # Passa X (n1) para $a0
    move $a1, $t1  # Passa Y (n2) para $a1
    move $a2, $t2  # Passa Z (n3) para $a2
    jal soma3n     # Chama a subrotina soma3n, o retorno e salva no registraçao 31 ou ra

    move $t3, $v0  # Armazena o resultado em R ($t3)

    li $v0, 10     # Encerra o programa
    syscall

# ----------------- SUBROTINA soma3n -----------------
soma3n:
    # Parâmetros: $a0 = n1, $a1 = n2, $a2 = n3

    # Chama soma(n1, n2)
    move $a0, $a0   # Primeiro parâmetro já está em $a0
    move $a1, $a1   # Segundo parâmetro já está em $a1
    jal soma        # Chama soma(n1, n2)

    move $t4, $v0   # Armazena soma(n1, n2) em $t4

    # Chama soma(n3, resultado de soma(n1, n2))
    move $a0, $a2   # Passa n3 como primeiro parâmetro
    move $a1, $t4   # Passa soma(n1, n2) como segundo parâmetro
    jal soma        # Chama soma(n3, soma(n1, n2))

    jr $ra          # Retorna com resultado em $v0

# ----------------- SUBROTINA soma -----------------
soma:
    # Parâmetros: $a0 = A, $a1 = B
    add $v0, $a0, $a1  # v0 = A + B
    jr $ra             # Retorna para a função chamadora
