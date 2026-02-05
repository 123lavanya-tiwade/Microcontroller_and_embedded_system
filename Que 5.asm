ORG 0000H

MOV R0, #40H     ; Source pointer
MOV R1, #40H     ; Destination pointer

SCAN:
MOV A, @R0       ; Read current data
CJNE A, #0FFH, COPY
SJMP SKIP        ; If FFH, skip

COPY:
MOV @R1, A       ; Copy valid data
INC R1           ; Move destination pointer

SKIP:
INC R0           ; Move source pointer
CJNE R0, #60H, SCAN

; ---- Fill remaining memory with 00H ----
FILL:
MOV A, R1
CJNE A, #60H, FILL_ZERO
SJMP END

FILL_ZERO:
MOV @R1, #00H
INC R1
SJMP FILL

END:
SJMP END
