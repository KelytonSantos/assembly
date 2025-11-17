.data
    string_a: 
        .string "entrada invalida.\n"
        
.text
    main:
        jal confere_entrada
        jal fatorar_e_tot
        j fim_prog

#--------------------------------
    confere_entrada:
        li a7, 5        # le int
        ecall           # syscall
        mv s1, a0       # move de a0 para s1
        
        li t1, 65536
        li t2, 1
        
        bge s1, t1, print_string
        ble s1, t2, print_string
        
        ret
    
    print_string:
        la a0, string_a    # carrega primeiro endereço em a0
        li a7, 4        # serviço de print string
        ecall           # chamada de sistema
        
        j fim_prog
#--------------------------------

# t3 <= i = 2 (inicial)
# t4 <= i*i
# t5 <= n % i    
# s2 <= (i-1)
# s3 <= i*s2 = i * (i-1)
# s4 <= toti
    fatorar_e_tot:
        addi sp, sp, -8    # desloca 8 bytes na pilha
        sw ra, 4(sp)    # salva o ra de return nos primeiros 4 bytes
        sw s1, 0(sp)    # salva n tambem na pilha
        
        mv s4, s1       # toti = n
        li t3, 2        # i = 2
        
    while:
        # Calcula i*i e verifica condição
        mul t4, t3, t3      # i*i
        bgt t4, s1, check_last_factor  # se i*i > n, sai do loop
        
        # Verifica se i é fator primo
        rem t5, s1, t3      # t5 = n % i
        bnez t5, increment_i # se não é divisor, incrementa i
        
        # Se é divisor, processa o fator
        jal tot
        
    increment_i:
        addi t3, t3, 1      # i++
        j while
        
    check_last_factor:
        # Último fator primo (se existir)
        li t0, 1
        ble s1, t0, print_result  # se n <= 1, não faz nada
        
        # toti = toti / n * (n - 1)
        addi s2, s1, -1     # (n-1)
        div s4, s4, s1      # toti / n
        mul s4, s4, s2      # * (n-1)
        
    print_result:
        # Imprime o resultado
        mv a0, s4
        li a7, 1
        ecall
        
        # Imprime newline
        li a0, 10
        li a7, 11
        ecall
        
        lw s1, 0(sp)
        lw ra, 4(sp)
        addi sp, sp, 8
        ret
            
#--------------------------------
# s5 <= n % i
    tot:
        addi sp, sp, -4
        sw ra, 0(sp)
        
        # toti = toti / i * (i - 1)
        addi s2, t3, -1     # (i-1)
        div s4, s4, t3      # toti / i
        mul s4, s4, s2      # * (i-1)
        
        # remove as ocorrencias desse fator
    while2:
        rem s5, s1, t3      # n % i
        bnez s5, end_while2 # se n % i != 0, sai do loop
        div s1, s1, t3      # n = n/i
        j while2
        
    end_while2:
        lw ra, 0(sp)
        addi sp, sp, 4
        ret
#--------------------------------

    fim_prog:
        li a0, 0        # valor de retorno 0
        li a7, 93       # codigo de exit rars
        ecall           # chamada de sistema