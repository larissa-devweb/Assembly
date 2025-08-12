.data
    mensagem_entrada: .asciiz "Digite um número: "
    mensagem_resultado: .asciiz " x " #mensagem de saida
    mensagem_igual: .asciiz " = "
    mensagem_linha_nova: .asciiz "\n"

.text
main:
    # dizer número 
    li $v0, 4
    la $a0, mensagem_entrada
    syscall

    # Ler o número e guardar em $t0
    li $v0, 5
    syscall
    move $t0, $v0  # Guardar numero lido em $t0

    li $t1, 1  # Iniciando multiplicaçao da tabuada (que vai de 1 a 10)

loop:
    # Exibir o numero digitado
    li $v0, 1
    move $a0, $t0
    syscall

    # Exibir " x " da multiplicaçao
    li $v0, 4
    la $a0, mensagem_resultado
    syscall

    # Exibir "multiplicador" (1 a 10)
    li $v0, 1
    move $a0, $t1
    syscall

    # Exibir " = " : numero x multiplicador = 
    li $v0, 4
    la $a0, mensagem_igual
    syscall

    # Multiplicar número pelo multiplicador
    mul $t2, $t0, $t1  # $t2 = $t0 * $t1

    # Exibir resultado
    li $v0, 1
    move $a0, $t2
    syscall

    # Exibir nova linha
    li $v0, 4
    la $a0,  mensagem_linha_nova
    syscall

    # Incrementa multiplicador, para ir ate o 10. (1,2,3...10)
    addi $t1, $t1, 1

    # Se $t1 <= 10, repetir loop ate dar o 10 :)
    ble $t1, 10, loop

    # Encerrar
    li $v0, 10
    syscall
