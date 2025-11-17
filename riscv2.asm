.text			#onde roda as instruções
main:			#main
   
   li a0, 0		#incializando a0
   li a1, 0		#incializando a0
   li a7, 5		#chamando func de readInt e salva em a0
   ecall
   
   mv t0, a0		#move o valor de a0 para t0
   li a7, 5		#monta a func de leitura de novo
   ecall		#chamando a func
   
   add a0, a0, t0	#soma: a0 = a0 + t0
   li a7, 1		#monta a func de printInt
   ecall		#chamada
   
   li a0, 0 		#argumento da função como 0(torna em return 0 quando chamado)
   li a7, 93		#codigo de exit = 93 (diferença entre rars e chamada do linux?)
   ecall		#chamando func
   