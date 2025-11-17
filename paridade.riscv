.data
string_entrada_incorreta:		# montagem da string
	.string "entrada incorreta\n"	# string em si

string_bit_paridade:
	.string "bit-paridade: "

string_saida:
	.string "saida: "
.text
  main:
  
  	li a7, 5	# Carrega código 5 em a7 (codigo 5: ler inteiro)
  	ecall		# chamada de sistema
  	mv s1, a0       # salva o número original em s1
  	
  	li t0, 128	# load immediate 128 in register t0
  	
  	bge s1, t0, func_entrada_incorreta
  	
  	#la a1, vetor	# carrega endereço da primeira posit do vetor
  	mv a0, s1       # Passa número original como parâmetro
  	
  	jal convert_dec_para_bin
  	mv s2, a0       # Salva contador de bits em s2
  	
  	andi t0, s2, 1     # t0 = 1 se quantidade de bits 1 for ímpar ex: 0101 & 0001 (o ultimo digito marca o impar)
  	beqz t0, par       # Se for par, bit_paridade = 0
  	li t0, 1           # Se for ímpar, bit_paridade = 1
  	j montar_numero
  par:
  	li t0, 0           # Bit de paridade = 0
  	
  montar_numero:
  
  	mv s3, t0
  	
  	jal monta_resposta_para_bit_paridade 	# chama a func de montar a resposta com string
  	mv a0, s3 				# salva no argumento da função o valor do bit de paridade
  	li a7, 1				# serviço de printInt
  	ecall					# chamada de sistema
  	
  	li a0, 10				# codigo do \n
  	li a7, 11      				# serviço de printCaracter
  	ecall					# chamando de sistema
  	
  	jal monta_resposta_para_saida
  	slli t0, t0, 7  # Coloca bit na posição 7 (mais significativa; desloca com logical left shift)
  	or a0, s1, t0   # Combina com número original
  	
  	li a7, 1	# Serviço de print (codigo 1: printInt)
  	ecall		# chamda de sistema
  	
  	li a0, 10	# Carrega \n no registrador a0
  	li a7, 11	# Serviço de printCaracter (carrega o codigo ASCII que tiver em a0)
  	ecall		# Chamada de sistema
  	
  	j fim_programa	#jump para o final do programa

  convert_dec_para_bin:
   	#addi sp, sp, -16       # abaixa o stack pointer em 16 bytes
    	#sw ra, 12(sp)          # salvamos na pilha o endereço de retorno
    	#sw s0, 8(sp)           # salva s0 pra utilizar como base
    	#mv s0, sp              # base frame pointer (onde estamos localizados na pilha)

    	#li t0, 0               # i = 0
    	li t1, 0               # contador_de_num_bits = 0
	li t4, 2               # CARREGA 2 EM REGISTRADOR

  loop:
    	beqz a0, fim_loop      # se num == 0, sair

	    # resto = num % 2
    	rem t2, a0, t4          # t2 = a0 % 2
    	div a0, a0, t4         # num = num / 2

    	# guardar no vetor: vec[i] = resto
    	# add t3, a1, t0         # endereço vec + i (desloca para o endereço correto)
    	# sb t2, 0(t3)           # armazena o bit (joa o valor de t2 no end 0(t3), ou seja no valor de t3 direto)

    	# se resto == 1 → contador_de_num_bits++
    	beqz t2, skip_inc
    	addi t1, t1, 1		# guardamos apenas o valor da quantidade de 1's e depois retornamos em a0
  
  skip_inc:
    	j loop

  fim_loop:
   	mv a0, t1              # retorno = contador_de_num_bits (retorna aqui)
    	ret

  func_entrada_incorreta:		# função que carrega a string
	la a0, string_entrada_incorreta	# salva o endereço do primeiro caracter em a0
	li a7, 4			# serviço de printString
	ecall				# chamada de sistema

	j fim_programa			# jump para fim do programa
	
  monta_resposta_para_bit_paridade:
  	la a0, string_bit_paridade 	# salva o endereço do primeiro caracter em a0
  	li a7, 4 			# serviço de printString
  	ecall				# chamada de sistema
  	ret
  
  monta_resposta_para_saida:
  	la a0, string_saida 	# salva o endereço do primeiro caracter em a0
  	li a7, 4 			# serviço de printString
  	ecall				# chamada de sistema
	ret

  fim_programa:
	li a0, 0	# argumento da função como 0(torna em return 0 quando chamado)
	li a7, 93	# codigo de exit = 93
	ecall		# chamada de sistema