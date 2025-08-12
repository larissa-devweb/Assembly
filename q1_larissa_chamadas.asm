.data
    dizer_nota: .asciiz "Digite uma nota: "
    dizer_media: .asciiz "Media:\n"
    dizer_situacao: .asciiz "\nSituacao: "
    msg_reprovado: .asciiz "Reprovado\n"
    msg_exame: .asciiz "Exame\n"
    msg_aprovado: .asciiz "Aprovado\n"
    msg_continuar: .asciiz "Digite 0 para continuar ou 1 para sair: "

.text
main:
    # Imprimir mensagem e ler nota 1
    li $v0, 4  
    la $a0, dizer_nota  
    syscall  
    li $v0, 5  
    syscall  
    move $t0, $v0  

    # Imprimir mensagem e ler nota 2
    li $v0, 4  
    la $a0, dizer_nota  
    syscall  
    li $v0, 5  
    syscall  
    move $t1, $v0  

    # Imprimir mensagem e ler nota 3
    li $v0, 4  
    la $a0, dizer_nota  
    syscall  
    li $v0, 5  
    syscall  
    move $t2, $v0  

    # Calcular média: (nota1 + nota2 + nota3) / 3
    add $t3, $t0, $t1  
    add $t3, $t3, $t2  
    li $t4, 3  
    div $t3, $t4  
    mflo $t5  

    # Imprimir a média
    li $v0, 4  
    la $a0, dizer_media  
    syscall  
    li $v0, 1  
    move $a0, $t5  
    syscall  

    # Verificar a situação 
    li $v0, 4  
    la $a0, dizer_situacao  
    syscall  

    blt $t5, 3, reprovado   
    blt $t5, 7, exame       
    b aprovado              

reprovado:
    li $v0, 4  
    la $a0, msg_reprovado  
    syscall  
    j continuar

exame:
    li $v0, 4  
    la $a0, msg_exame  
    syscall  
    j continuar

aprovado:
    li $v0, 4  
    la $a0, msg_aprovado  
    syscall  

continuar:
    li $v0, 4  
    la $a0, msg_continuar  
    syscall  
    li $v0, 5  
    syscall  
    beq $v0, 0, main  

    # Encerrando programa
    li $v0, 10  
    syscall  
