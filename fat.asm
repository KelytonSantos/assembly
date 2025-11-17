.data
	erro_string: 
		.string "Entrada invalida."
		
.text
	main:
		jal confere_entrada
		jal fat
		j fim_prog	
	
	fat:
		li s1, 2					# carrega 2 em s1
		mv s2, s0					# move pra s2
		
        li t1, 1
        ble s2, t1, end_fat  		# Se n <= 1, retorna
		
		while:
    		mul t0, s1, s1		    	# t0 = i * i
    		bgt t0, s2, confere_resto	# Se (i*i > n), entra em conf_rest
    
    		rem t2, s2, s1			# t2 = s2 % s1
    		
    		beqz t2, att_n			# se resto equals 0 divide 
    		
    		addi s1, s1, 1      # i++
    		j while              # Volta para o início do loop

		end_while:
	
	    att_n:
        # IMprimi fat i
        mv a0, s1
        li a7, 1
        ecall
        
        #imprime \n
        li a0, 10
        li a7, 11	# print caracter
        ecall
        
        # n /= i
        div s2, s2, s1       # s2 = s2 / i
        j while 
        
	 confere_resto:
        # Verifica se sobrou algum primo > 1
        li t1, 1
        ble s2, t1, end_fat
        
        # Imprime o primo restante
        mv a0, s2
        li a7, 1
        ecall
        
        # Nova linha
        li a0, 10
        li a7, 11
        ecall
	 
	 end_fat:
        ret
	
	confere_entrada:
		li a7, 5			# Ler inteiro
		ecall				# chamada de sistema
		mv s0, a0			# nove de a0 pra t1
		
		li t2, 1
		li t3, 32768
		
		bge s0,t3, print_string
		ble s0, t2, print_string 
		ret
		
	print_string:
		la a0, erro_string	# carrega endereço de erro_string
		li a7, 4			# serviço de print String
		ecall
		j fim_prog
	
	fim_prog:
		li a0, 0			# setando 0 no param da chamada (return)
		li a7, 93			# carrega o numero da syscall exit
		ecall				# chamada de sistema