.data
dato:   .word 0

        .text
main:   la   $s0, dato
        addi $t0, $zero, 65      # 'A' -> lo que debe quedar en memoria
        sw   $t0, 0($s0)         # escribe 'A' en memoria
        addi $a0, $zero, 66      # 'B' -> valor previo en $a0 para detectar si lw no escribe
        lw   $a0, 0($s0)         # lee de memoria y debe pisar $a0 con 'A'
        addi $v0, $zero, 11
        syscall                  # imprime 'A' solo si sw y lw funcionaron
        addi $v0, $zero, 10
        syscall