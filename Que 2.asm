ORG 0000H

MOV A, 50H      ; Load value at 50H
MOV R0, 51H     ; Load value at 51H

MOV R1, A       ; Copy first number
MOV A, R0
MOV R2, A       ; Copy second number

COMPARE:
DEC R1
DEC R2
JZ CHECK_R2
JNZ COMPARE

CHECK_R2:
MOV A, R2
JZ EQUAL        ; Both zero at same time ? equal
SJMP GREATER    ; Second finished first ? A > B

LESS:
MOV 60H, #0FFH  ; A < B
SJMP END

GREATER:
MOV 60H, #01H   ; A > B
SJMP END

EQUAL:
MOV 60H, #00H   ; A = B

END:
SJMP END
