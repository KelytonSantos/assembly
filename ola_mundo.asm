.data					#inicializaçao de dados
addr_string:				#endereço para a string
	.string "Ola mundo\n"		# string
	
.text					#rodando programa
main:					#main
    
   la a0, addr_string			#salvando o endereço de addr_string no registrador a1
   li a7, 4				#registrador que recebe parametros especificos para chamada de sistema
   ecall				#chamando func PrintString?
   
   li a0, 0 				#argumento da função como 0(torna em return 0 quando chamado)
   li a7, 93				#codigo de exit = 93 (diferença entre rars e chamada do linux?)
   ecall