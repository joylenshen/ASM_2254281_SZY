; DEBUG -e 手写字节对应的可读版(COM,ORG 100H)
; 实际在DEBUG里敲: B8 .. .. 8E D8 BA .. .. B4 09 CD 21 B8 00 4C CD 21, 后跟字符串
.MODEL TINY
.CODE
ORG 100H
START:
    MOV AX, CS
    MOV DS, AX
    LEA DX, MSG
    MOV AH, 09H
    INT 21H
    MOV AX, 4C00H
    INT 21H
MSG DB 'Hello, World!', 0DH, 0AH, '$'
END START
