.data
    string_a: 
        .string "entrada invalida.\n"
        
.text
    main:
        jal confere_entrada
        jal fatorar_e_tot
        j fim_prog

# s1 <= n
# t1 <= 65536
# t2 <= 1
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
# s4 <= toti
    fatorar_e_tot:
        addi sp, sp, -8
        sw ra, 4(sp)
        sw s1, 0(sp)    # salva n original
        
        # Inicializa toti = n
        mv s4, s1       # toti = n
        li t3, 2        # i = 2
        
    while:
        # Calcula i*i
        mul t4, t3, t3  # t4 = i*i
        
        # Verifica se i*i > n (condição de saída)
        bgt t4, s1, check_last_factor
        
        # Verifica se n % i == 0
        rem t5, s1, t3  # t5 = n % i
        bnez t5, increment_i
        
        # Se n % i == 0, calcula totient
        mv a0, s4       # toti
        mv a1, t3       # i
        jal calculate_totient
        mv s4, a0       # atualiza toti
        
        # Remove todas as ocorrências do fator i
    remove_factors:
        rem t5, s1, t3  # t5 = n % i
        bnez t5, increment_i  # se não divide mais, sai
        
        div s1, s1, t3  # n = n / i
        j remove_factors
        
    increment_i:
        addi t3, t3, 1  # i++
        j while
        
    check_last_factor:
        # Último fator primo (se existir)
        li t0, 1
        ble s1, t0, end_fatorar  # se n <= 1, não faz nada
        
        # toti = toti / n * (n - 1)
        mv a0, s4       # toti
        mv a1, s1       # n (último fator)
        jal calculate_totient
        mv s4, a0       # atualiza toti
        
    end_fatorar:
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
# Função: calculate_totient
# a0 = toti atual, a1 = fator primo
# Retorna: a0 = novo toti
    calculate_totient:
        # toti = toti / fator * (fator - 1)
        div t0, a0, a1      # toti / fator
        addi t1, a1, -1     # fator - 1
        mul a0, t0, t1      # (toti/fator) * (fator-1)
        ret
#--------------------------------

    fim_prog:
        li a0, 0        # valor de retorno 0
        li a7, 93       # codigo de exit rars
        ecall           # chamada de sistema