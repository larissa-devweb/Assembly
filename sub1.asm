    .text
    li $a0, 5      # Primeiro número (5)
    li $a1, 3      # Segundo número (3)
    jal soma       # Usa jal soma para chamar a subrotina soma.Dentro da subrotina, soma $a0 e $a1, armazenando o resultado em $v0.

    move $t0, $v0  # Armazena o resultado da soma em $t0

    li $v0, 10     # Finaliza o programa
    syscall

# ------------------ Subrotina "soma" ------------------
soma:
    add $v0, $a0, $a1  # Soma os valores recebidos ($a0 + $a1); se fosse subtração:  sub $v0, $a0, $a1  # Faz $a0 - $a1 e armazena em $v0
    jr $ra             # Usa jr $ra para retornar ao ponto onde foi chamada.
