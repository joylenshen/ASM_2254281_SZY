.MODEL SMALL
.STACK 100H
.DATA
    sumsave DW 0
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    XOR AX, AX
    MOV CX, 100
AGAIN:
    ADD AX, CX
    LOOP AGAIN
    MOV sumsave, AX
    PUSH AX
    POP BX
    MOV AX, BX
    CALL print_ax
    MOV DL, 0DH
    MOV AH, 02H
    INT 21H
    MOV DL, 0AH
    MOV AH, 02H
    INT 21H
    MOV AX, 4C00H
    INT 21H
MAIN ENDP

print_ax PROC NEAR
    PUSH BX
    PUSH CX
    PUSH DX
    XOR CX, CX
    MOV BX, 10
PDIV:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PDIV
POUT:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP POUT
    POP DX
    POP CX
    POP BX
    RET
print_ax ENDP

END MAIN
