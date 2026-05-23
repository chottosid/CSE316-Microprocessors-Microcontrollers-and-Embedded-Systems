.MODEL SMALL
.STACK 100H
.DATA
    MSG  DB  'Mara Kha$'
    CR   EQU 0DH
    LF   EQU 0AH
.CODE
    ;description
MAIN PROC
            MOV  AX, @DATA
            MOV  DS, AX
            CALL Test1
            MOV  AH,4CH
            INT  21H
MAIN ENDP
NEWLINE PROC
            MOV  DL, CR
            MOV  AH, 02H
            INT  21H
            MOV  DL, LF
            MOV  AH, 02H
            INT  21H
            RET
NEWLINE ENDP
TEST1 PROC
            mov  ah, 09h
            lea  dx, MSG
            int  21h
            call NEWLINE
            ret
TEST1 ENDP
    ;description
END MAIN