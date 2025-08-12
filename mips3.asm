.data 

string1: .asciiz "Km percorridos:"
string2: .asciiz "Litros consumidos:"
string3: .asciiz "Média de consumo:"
palavra: .word 0
resultado: .space 40



.text
loop: li $v0,4 #imprime string
      la $a0,string1 
      syscall 
      
      li $v0, 5 # syscall ler inteiro
      syscall
      
      move $t0,$v0 #define $t0=Km percorridos
      beq $t0,$zero,Fim
      
      li $v0,4 #imprime string (Litros percorridos)
      la $a0,string2
      syscall
      
      li $v0, 5 # syscall ler inteiro (litros)
      syscall
      move $t1,$v0 #define $t1=litros
      
      div $t0,$t1
      mflo $t2 # média de consumo
      
      li $v0,4 #imprime string (Média de consumo)
      la $a0,string3
      syscall
      
      li $v0,1 #imprimir inteiro
      move $a0,$t2
      syscall 
      
      la $s0,resultado #end. memoria p/ armazenar consumos calculados
      sw $t2,0($s0)
      addi $s0,$s0,4 # atualizo end. memoria p/ proximo consumo
      j loop
      
 Fim: li $v0,10
      syscall     
      
