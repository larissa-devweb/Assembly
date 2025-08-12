# ONE-TIME PAD 
# Este programa implementa o método de criptografia One-Time Pad
# O usuário insere uma mensagem e uma chave do mesmo tamanho
# O programa criptografa a mensagem usando XOR e depois a descriptografa

# REGISTRADORES UTILIZADOS:
# $a0 - Endereço da string de entrada (mensagem)
# $a1 - Endereço da chave de criptografia
# $a2 - Endereço do buffer de saída (criptografado)
# $t0 - Contador do loop
# $t1 - Byte atual da mensagem
# $t2 - Byte atual da chave
# $t3 - Resultado da operação XOR

.data
    mensagem: .space 100       # Buffer para armazenar a mensagem (máx 100 caracteres)
    chave: .space 100          # Buffer para armazenar a chave (máx 100 caracteres)
    criptografado: .space 100  # Buffer para armazenar o texto criptografado
    descriptografado: .space 100 # Buffer para armazenar o texto descriptografado
    msg: .asciiz "Digite a mensagem: "
    key: .asciiz "Digite a chave (mesmo tamanho): "
    output_enc: .asciiz "Mensagem criptografada: "
    output_dec: .asciiz "Mensagem descriptografada: "

.text
.globl main
main:
    # Solicita a mensagem ao usuário
    li $v0, 4               # Código para imprimir string
    la $a0, msg      # Carrega o endereço do prompt
    syscall

    li $v0, 8               # Código para ler string
    la $a0, mensagem        # Carrega o endereço do buffer
    li $a1, 100             # Tamanho máximo da entrada
    syscall

    # Solicita a chave ao usuário
    li $v0, 4               # Imprimir string
    la $a0, key      # Endereço do prompt
    syscall

    li $v0, 8               # Ler string
    la $a0, chave           # Endereço do buffer
    li $a1, 100             # Tamanho máximo da entrada
    syscall

    # Criptografia: mensagem XOR chave => criptografado
    la $a0, mensagem        # Carrega o endereço da mensagem
    la $a1, chave           # Carrega o endereço da chave
    la $a2, criptografado   # Endereço do buffer de saída
    jal criptografa

    # Exibir mensagem criptografada
    li $v0, 4               # Imprimir string
    la $a0, output_enc      # Endereço do prompt
    syscall
    
    li $v0, 4               # Imprimir string
    la $a0, criptografado   # Mensagem criptografada
    syscall

    # Descriptografia: criptografado XOR chave => mensagem original
    la $a0, criptografado   # Mensagem criptografada
    la $a1, chave           # Chave original
    la $a2, descriptografado # Buffer de saída
    jal criptografa

    # Exibir mensagem descriptografada
    li $v0, 4               # Imprimir string
    la $a0, output_dec      # Endereço do prompt
    syscall
    
    li $v0, 4               # Imprimir string
    la $a0, descriptografado # Mensagem descriptografada
    syscall

    # Encerrar programa
    li $v0, 10              # Código para sair
    syscall