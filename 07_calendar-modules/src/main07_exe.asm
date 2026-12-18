.MODEL SMALL
.STACK 200H
.DATA
 promptY DB 'Please input year (1900-2099): $'
 promptM DB 'Please input month (1-12): $'
 errm DB 0DH,0AH,'Invalid input!',0DH,0AH,'$'
 header DB 'Su Mo Tu We Th Fr Sa',0DH,0AH,'$'
 mnames DB 'January  $','February $','March    $','April    $','May      $','June     $','July     $','August   $','September$','October  $','November $','December $'
 yearv DW 0
 monthv DW 0
 daysv DW 0
 firstv DW 0
.CODE
main PROC
 MOV AX,@DATA
 MOV DS,AX
 LEA DX,promptY
 MOV AH,09H
 INT 21H
 CALL read_dec
 MOV yearv,AX
 MOV DL,0DH
 MOV AH,02H
 INT 21H
 MOV DL,0AH
 MOV AH,02H
 INT 21H
 LEA DX,promptM
 MOV AH,09H
 INT 21H
 CALL read_dec
 MOV monthv,AX
 MOV DL,0DH
 MOV AH,02H
 INT 21H
 MOV DL,0AH
 MOV AH,02H
 INT 21H
 MOV AX,yearv
 CMP AX,1900
 JB badinput
 CMP AX,2099
 JA badinput
 MOV AX,monthv
 CMP AX,1
 JB badinput
 CMP AX,12
 JA badinput
 MOV BX,yearv
 MOV CX,monthv
 CALL FAR PTR days_in_month
 MOV daysv,AX
 MOV BX,yearv
 MOV CX,monthv
 CALL FAR PTR first_weekday
 MOV firstv,AX
 MOV AX,yearv
 CALL FAR PTR print_num
 MOV DL,' '
 MOV AH,02H
 INT 21H
 MOV AX,monthv
 DEC AX
 MOV BX,10
 MUL BX
 LEA DX,mnames
 ADD DX,AX
 MOV AH,09H
 INT 21H
 MOV DL,0DH
 MOV AH,02H
 INT 21H
 MOV DL,0AH
 MOV AH,02H
 INT 21H
 LEA DX,header
 MOV AH,09H
 INT 21H
 PUSH daysv
 PUSH firstv
 CALL print_cal
 ADD SP,4
 MOV AX,4C00H
 INT 21H
badinput:
 LEA DX,errm
 MOV AH,09H
 INT 21H
 MOV AX,4C00H
 INT 21H
main ENDP
read_dec PROC NEAR
 XOR BX,BX
 XOR DI,DI
rdl2:
 MOV AH,01H
 INT 21H
 CMP AL,0DH
 JE rddone
 CMP AL,0AH
 JE rdl2
 CMP AL,'0'
 JB rd0
 CMP AL,'9'
 JA rd0
 SUB AL,'0'
 XOR AH,AH
 PUSH AX
 MOV AX,BX
 MOV DX,10
 MUL DX
 POP CX
 ADD AX,CX
 MOV BX,AX
 INC DI
 JMP rdl2
rd0:
 XOR AX,AX
 RET
rddone:
 MOV AX,BX
 RET
read_dec ENDP
print_cal PROC NEAR
 PUSH BP
 MOV BP,SP
 SUB SP,4
 PUSH AX
 PUSH BX
 PUSH CX
 PUSH DX
 MOV WORD PTR [BP-2],1
 MOV AX,[BP+4]
 MOV [BP-4],AX
 MOV BX,0
pcspc:
 MOV AX,[BP-4]
 CMP BX,AX
 JAE pcal0
 MOV DL,' '
 MOV AH,02H
 INT 21H
 MOV DL,' '
 MOV AH,02H
 INT 21H
 MOV DL,' '
 MOV AH,02H
 INT 21H
 INC BX
 JMP pcspc
pcal0:
pcnext:
 MOV AX,[BP-2]
 CALL FAR PTR print_num
 MOV DL,' '
 MOV AH,02H
 INT 21H
 INC WORD PTR [BP-2]
 INC WORD PTR [BP-4]
 CMP WORD PTR [BP-4],7
 JB pcnext2
 MOV WORD PTR [BP-4],0
 CALL FAR PTR print_crlf
pcnext2:
 MOV AX,[BP-2]
 CMP AX,[BP+6]
 JBE pcnext
 CMP WORD PTR [BP-4],0
 JE pcdone
 CALL FAR PTR print_crlf
pcdone:
 POP DX
 POP CX
 POP BX
 POP AX
 ADD SP,4
 POP BP
 RET
print_cal ENDP

savedw DW 0

days_in_month PROC FAR
 PUSH BX
 PUSH CX
 PUSH DX
 CMP CX,2
 JE feb
 CMP CX,4
 JE d30
 CMP CX,6
 JE d30
 CMP CX,9
 JE d30
 CMP CX,11
 JE d30
 MOV AX,31
 JMP dret
d30: MOV AX,30
 JMP dret
feb:
 MOV AX,BX
 XOR DX,DX
 MOV CX,400
 DIV CX
 CMP DX,0
 JE leap
 MOV AX,BX
 XOR DX,DX
 MOV CX,100
 DIV CX
 CMP DX,0
 JE nleap
 MOV AX,BX
 XOR DX,DX
 MOV CX,4
 DIV CX
 CMP DX,0
 JE leap
nleap: MOV AX,28
 JMP dret
leap: MOV AX,29
dret:
 POP DX
 POP CX
 POP BX
 RETF
days_in_month ENDP
first_weekday PROC FAR
 PUSH BX
 PUSH CX
 PUSH DX
 PUSH SI
 PUSH DI
 MOV AX,CX
 CMP AX,3
 JGE fwok
 ADD CX,12
 DEC BX
fwok:
 MOV AX,BX
 XOR DX,DX
 MOV SI,100
 DIV SI
 MOV DI,AX
 MOV SI,DX
 MOV AX,CX
 INC AX
 MOV DX,13
 MUL DX
 XOR DX,DX
 MOV BX,5
 DIV BX
 MOV BX,AX
 MOV AX,1
 ADD AX,BX
 ADD AX,SI
 MOV savedw,AX
 MOV AX,SI
 XOR DX,DX
 MOV BX,4
 DIV BX
 ADD savedw,AX
 MOV AX,DI
 XOR DX,DX
 MOV BX,4
 DIV BX
 ADD savedw,AX
 MOV AX,DI
 MOV BX,5
 MUL BX
 ADD savedw,AX
 MOV AX,savedw
 XOR DX,DX
 MOV BX,7
 DIV BX
 MOV AX,DX
 ADD AX,6
 XOR DX,DX
 MOV BX,7
 DIV BX
 MOV AX,DX
 POP DI
 POP SI
 POP DX
 POP CX
 POP BX
 RETF
first_weekday ENDP

print_num PROC FAR
 PUSH BX
 PUSH CX
 PUSH DX
 XOR CX,CX
 MOV BX,10
pndiv: XOR DX,DX
 DIV BX
 PUSH DX
 INC CX
 CMP AX,0
 JNE pndiv
pnout: POP DX
 ADD DL,'0'
 MOV AH,02H
 INT 21H
 LOOP pnout
 POP DX
 POP CX
 POP BX
 RETF
print_num ENDP

print_crlf PROC FAR
 MOV DL,0DH
 MOV AH,02H
 INT 21H
 MOV DL,0AH
 MOV AH,02H
 INT 21H
 RETF
print_crlf ENDP
END main
