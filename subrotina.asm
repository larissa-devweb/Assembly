#Escreva um programa equivalente ao código C abaixo com o assembly do MIPS. 
#Assim como no exemplo em C, utilize duas subrotinas (soma3n e soma). 
#Armazene os valores em $t0, $t1, $t2 e $t3, para X, Y, Z e R, respectivamente.

#main()
#{ int X=150; int Y=230; int Z=991; int R=0; R = soma3n(X, Y, Z); } 
#int soma3n(int n1, int n2, int n3){ return( soma(n3, soma(n1, n2))); } 
#int soma(int A, int B){ return( A+B ); }


.text
li $t0, 150		#int X=150;
li $t1, 230		#int Y=230
li $t2, 991		#int Z=991
li $t3, 0		#int R=0

#passagem de argumetnos para função soma3n
move $a0, $t0
move $a1, $t1
move $a2, $t2

#chamada da função soma3n
jal soma3n	

#leitura do vaor restornado pela função soma3n
move $t3, $v0

#imprimir resultado na tela
li $v0, 1		
move $a0, $t3
syscall

#terminao do programa
li $v0, 10
syscall




#subrotina soma3n
soma3n:
add $sp, $sp, -4	#push na pilha para salvar o return address
sw $ra, 0($sp)
jal soma		#chama função soma(X, Y)
move $a0, $v0	#resultado da soma vai pra a0
move $a1, $a2	#Z vai para a1
jal soma		#chama função soma(X+Y, Z)
move $v0, $v0	#redundante apenas par amostrar que o valo de retorno está em $v0
lw $ra, 0($sp)	#pop na pilha para recuperar o return address
add $sp, $sp, 4	
jr $ra


#subrotina soma
soma:
move $t8, $a0	#uso registradores $t8 e $t9 para os cálculos
move $t9, $a1
add $t8, $t8, $t9
move $v0, $t8	#retorno do valor em $v0
jr $ra