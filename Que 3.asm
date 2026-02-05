ORG 0000H

; ---- Initialize RAM ----
MOV 30H, #40H     ; 30H holds address 40H
MOV 40H, #55H     ; Actual data

; ---- Direct Addressing ----
MOV A, 30H
MOV 60H, A        ; Direct output

; ---- Indirect Addressing ----
MOV R0, #30H
MOV A, @R0
MOV R0, A
MOV A, @R0
MOV 61H, A        ; Indirect output

HERE:
SJMP HERE
