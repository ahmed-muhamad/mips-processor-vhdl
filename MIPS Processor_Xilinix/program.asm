# Test program loaded into instruction memory (memfile.dat holds the machine code).
# If the processor works, the last instruction writes the value 7 to address 84.

main:   addi $2, $0, 5        # $2 = 5                          20020005
        addi $3, $0, 12       # $3 = 12                         2003000c
        addi $7, $3, -9       # $7 = 3                          2067fff7
        or   $4, $7, $2       # $4 = 3 OR 5 = 7                 00e22025
        and  $5, $3, $4       # $5 = 12 AND 7 = 4               00642824
        add  $5, $5, $4       # $5 = 4 + 7 = 11                 00a42820
        beq  $5, $7, end      # not taken                       10a7000a
        slt  $4, $3, $4       # $4 = 12 < 7 = 0                 0064202a
        beq  $4, $0, around   # taken                           10800001
        addi $5, $0, 0        # skipped                         20050000
around: slt  $4, $7, $2       # $4 = 3 < 5 = 1                  00e2202a
        add  $7, $4, $5       # $7 = 1 + 11 = 12                00853820
        sub  $7, $7, $2       # $7 = 12 - 5 = 7                 00e23822
        sw   $7, 68($3)       # mem[80] = 7                     ac670044
        lw   $2, 80($0)       # $2 = mem[80] = 7                8c020050
        j    end              # taken                           08000011
        addi $2, $0, 1        # skipped                         20020001
end:    sw   $2, 84($0)       # mem[84] = 7                     ac020054
