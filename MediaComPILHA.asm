.data
msg1:   .asciiz "Digite o primeiro número: "  
msg2:   .asciiz "Digite o segundo número: "  
msg3:   .asciiz "A média é: "  

.text
main:
    # Imprime a mensagem e lê o primeiro número
    li $v0, 4            
    la $a0, msg1         
    syscall              

    li $v0, 5            
    syscall              
    move $a1, $v0        

    # Imprime a segunda mensagem e lê o segundo número
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    move $a2, $v0        

    # **PUSH: Salvar registradores na pilha antes da subrotina**
    #addi $sp, $sp, -8   # Reserva espaço na pilha
    #sw $ra, 4($sp)      # Salva endereço de retorno
    #sw $s0, 0($sp)      # Salva $s0 (caso seja modificado na subrotina)
	addi $sp, $sp, -4
	sw $a1, 0($sp)
	addi $sp, $sp, -4
	sw $a2, 0($sp)
    # Chama a subrotina para calcular a média
    jal media_dois       

    move $t5, $v0        # Armazena o retorno da função (média) em $t5

    # **POP: Restaurar registradores após a subrotina**
    #lw $s0, 0($sp)      # Restaura $s0
    #lw $ra, 4($sp)      # Restaura endereço de retorno
    #addi $sp, $sp, 8    # Libera espaço da pilha
	lw $a1,0($sp)
	addi $sp,$sp,4
	
	lw $a2,0($sp)
	addi $sp,$sp,4
    # Imprime a mensagem "A média é: "
    li $v0, 4
    la $a0, msg3
    syscall

    # Imprime o valor da média
    li $v0, 1
    move $v0, $t5        
    syscall

    # Finaliza o programa
    li $v0, 10
    syscall

# ------------------ Subrotina para calcular a média ------------------
media_dois:
    add $t0, $a1, $a2    # Soma os dois números
    li $t1, 2            # Define o divisor (2)
    div $t0, $t1         # Divide soma por 2
    mflo $v0             # Armazena o resultado da divisão em $v0 (valor de retorno)
    jr $ra               # Retorna para a chamada da função
