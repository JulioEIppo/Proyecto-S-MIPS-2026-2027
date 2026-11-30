# Prueba aislada de: jal/jr, pila con offset negativo (-8($sp)), y slti con negativo
        .text
main:   addi $a0, $zero, 65      # 'A' (valor inicial)
        jal  subrutina           # guarda PC+4 en $ra y salta

        # Si jr $ra volvio bien, imprime 'B'
        addi $a0, $zero, 66      # 'B'
        addi $v0, $zero, 11
        syscall

        # Prueba de slti con negativo: -5 < 10 debe dar 1 -> imprime 'C'
        addi $t0, $zero, -5
        slti $t1, $t0, 10
        beq  $t1, $zero, fin     # si slti fallo (dio 0), salta 'C'
        addi $a0, $zero, 67      # 'C'
        addi $v0, $zero, 11
        syscall

fin:    addi $v0, $zero, 10
        syscall

subrutina:
        addi $sp, $sp, -8        # baja $sp desde 0x3FFC a 0x3FF4
        sw   $ra, 4($sp)         # guarda $ra en 0x3FF8
        sw   $a0, 0($sp)         # guarda 'A' en 0x3FF4

        addi $a0, $zero, 88      # ensucia $a0 con 'X' para comprobar lw luego
        lw   $a0, 0($sp)         # recupera 'A' de 0x3FF4
        lw   $ra, 4($sp)         # recupera $ra de 0x3FF8
        addi $sp, $sp, 8         # restaura $sp a 0x3FFC

        addi $v0, $zero, 11
        syscall                  # imprime 'A' si sw/lw con -8($sp) funcionaron
        jr   $ra                 # vuelve a main