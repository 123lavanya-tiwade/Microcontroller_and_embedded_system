ORG 0000H

CLR A              ; A = 00

; ---- Form 19 logically ----
ORL A, #10H        ; A = 16
ORL A, #03H        ; A = 19

; ---- Multiply by 100 ----
MOV B, #64H        ; 100
MUL AB             ; AB = 1900

; ---- Add 04 ----
ADD A, #04H        ; A = lower byte
MOV 60H, A         ; store low byte
MOV 61H, B         ; store high byte

HERE:
SJMP HERE
