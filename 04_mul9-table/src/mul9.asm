.MODEL SMALL
.STACK 100H
.DATA
    headmsg DB 'The 9mul9 table:', 0DH, 0AH, '$'
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    LEA DX, headmsg
    MOV AH, 09H
    INT 21H
    MOV BL, 9
OUTER:
    MOV CL, 1
INNER:
    MOV DL, BL
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    MOV DL, '*'
    MOV AH, 02H
    INT 21H
    MOV DL, CL
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    MOV DL, '='
    MOV AH, 02H
    INT 21H
    MOV AL, BL
    MUL CL
    CALL print_ax
    MOV DL, 09H
    MOV AH, 02H
    INT 21H
    INC CL
    CMP CL, BL
    JBE INNER
    MOV DL, 0DH
    MOV AH, 02H
    INT 21H
    MOV DL, 0AH
    MOV AH, 02H
    INT 21H
    DEC BL
    JNZ OUTER
    MOV AX, 4C00H
    INT 21H
MAIN ENDP

print_ax PROC NEAR
    PUSH BX
    PUSH CX
    PUSH DX
    XOR CX, CX
    MOV BX, 10
PDIV3:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PDIV3
POUT3:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP POUT3
    POP DX
    POP CX
    POP BX
    RET
print_ax ENDP

END MAIN
