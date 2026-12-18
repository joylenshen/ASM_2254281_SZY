.MODEL SMALL
.STACK 100H
.DATA
    prompt DB 'N (1-100): $'
    showmsg DB 0DH, 0AH, 'SUM = $'
    errmsg DB 0DH, 0AH, 'Invalid input!', 0DH, 0AH, '$'
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    LEA DX, prompt
    MOV AH, 09H
    INT 21H
    XOR BX, BX
READL:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH
    JE DONE
    CMP AL, '0'
    JB BAD
    CMP AL, '9'
    JA BAD
    SUB AL, '0'
    XOR AH, AH
    MOV CX, AX
    MOV AX, BX
    MOV DX, 10
    MUL DX
    ADD AX, CX
    MOV BX, AX
    CMP BX, 100
    JA BAD
    JMP READL
DONE:
    CMP BX, 1
    JB BAD
    CMP BX, 100
    JA BAD
    XOR AX, AX
    MOV CX, BX
SUM1:
    ADD AX, CX
    LOOP SUM1
    PUSH AX
    LEA DX, showmsg
    MOV AH, 09H
    INT 21H
    POP AX
    CALL print_ax
    MOV DL, 0DH
    MOV AH, 02H
    INT 21H
    MOV DL, 0AH
    MOV AH, 02H
    INT 21H
    JMP EXITP
BAD:
    LEA DX, errmsg
    MOV AH, 09H
    INT 21H
EXITP:
    MOV AX, 4C00H
    INT 21H
MAIN ENDP

print_ax PROC NEAR
    PUSH BX
    PUSH CX
    PUSH DX
    XOR CX, CX
    MOV BX, 10
PDIV2:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PDIV2
POUT2:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP POUT2
    POP DX
    POP CX
    POP BX
    RET
print_ax ENDP

END MAIN
