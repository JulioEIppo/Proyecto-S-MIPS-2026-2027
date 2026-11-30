# Prueba aislada de: llamadas anidadas con pila (jal/jr, -8($sp), sw/lw)
# Salida esperada en MARS y CPU: ABCR
        .text
main:   addi $a0, $zero, 65      # 'A'
        addi $v0, $zero, 11
        syscall

        addi $a0, $zero, 2       # 2 niveles de llamada anidada
        jal  nivel1              # llama a nivel1 -> nivel2 -> vuelve a nivel1 -> vuelve a main

        addi $a0, $zero, 82      # 'R' (regreso correcto a main)
        addi $v0, $zero, 11
        syscall

        addi $v0, $zero, 10
        syscall

nivel1: addi $sp, $sp, -8
        sw   $ra, 4($sp)
        sw   $a0, 0($sp)

        addi $a0, $zero, 66      # 'B' al entrar en nivel1
        addi $v0, $zero, 11
        syscall

        lw   $a0, 0($sp)
        addi $a0, $a0, -1
        beq  $a0, $zero, fin1
        jal  nivel2              # llamada anidada a nivel2

fin1:   lw   $a0, 0($sp)
        lw   $ra, 4($sp)
        addi $sp, $sp, 8
        jr   $ra

nivel2: addi $sp, $sp, -8
        sw   $ra, 4($sp)
        sw   $a0, 0($sp)

        addi $a0, $zero, 67      # 'C' al entrar en nivel2
        addi $v0, $zero, 11
        syscall

        lw   $a0, 0($sp)
        lw   $ra, 4($sp)
        addi $sp, $sp, 8
        jr   $ra