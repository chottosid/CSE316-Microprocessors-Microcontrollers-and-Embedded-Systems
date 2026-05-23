.MODEL SMALL
.STACK 100H
.DATA
    CR   EQU 0DH
    LF   EQU 0AH

.CODE
    ;description
MAIN PROC
                MOV  AX, @DATA
                MOV  DS, AX

                MOV  AH, 01H
                INT  21H
                SUB  AL, '0'
                MOV  CL, AL
                MOV  AH, 02H
                MOV  DL, CR
                INT  21H
                MOV  DL, LF
                INT  21H
                call Recurse

                MOV  AH, 4CH
                INT  21H
MAIN ENDP
Recurse PROC
                CMP  CL, 0
                JE   done
                call printNumber
                SUB  CL, 1
                call Recurse
    done:       
                RET
Recurse ENDP
printNumber PROC                    ;print whats in cl
                MOV  AH, 02H
                ADD  CL, '0'
                MOV  DL, CL
                INT  21H
                MOV  DL, ' '
                INT  21H
                SUB  CL, '0'
                RET
printNumber ENDP
END MAIN