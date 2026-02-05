ORG 0000H

; Step 1: Form 11
MOV A, #05H      ; A = 5
ADD A, #06H      ; A = 11

; Step 2: Multiply by 100
MOV B, #64H      ; B = 100
MUL AB           ; AB = 11 × 100 = 1100

; Step 3: Add 30 to the result
MOV R0, A        ; Save lower byte of 1100
MOV R1, B        ; Save higher byte of 1100

MOV A, #1EH      ; A = 30
ADD A, R0        ; Add to lower byte
MOV R0, A

MOV A, R1
ADDC A, #00H     ; Add carry if any
MOV R1, A

; Final result
MOV A, R0        ; Lower byte of 1130
MOV B, R1        ; Higher byte of 1130

END:
SJMP END
