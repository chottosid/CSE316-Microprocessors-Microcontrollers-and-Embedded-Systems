.MODEL SMALL
.STACK 100H
.DATA
    MSG  DB "Hello World!$"
    num  DB 5
.CODE
    ;description
MAIN PROC
         MOV AX, @DATA
         MOV DS, AX

         MOV AX,10
         MOV BX,2
         DIV BX

         MOV num,AL
         MOV AH,01H
         MOV num,5
         MOV DL,num
         INT 21H


         MOV AH,4CH
         INT 21H
    
MAIN ENDP
    ;description
END MAIN