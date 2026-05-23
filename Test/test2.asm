.MODEL SMALL 
.STACK 100H 
.DATA
    msg1 DB  "Enter a lowercase char: $"
    msg2 DB  "The Upper case char is: $"
    CR   EQU 0DH
    LF   EQU 0AH
    CHAR DB  ?,'$'
.CODE
MAIN PROC
    ;init
         MOV AX, @DATA
         MOV DS, AX

    ;print msg1
         MOV AH, 09H
         LEA DX, msg1
         INT 21H

    ;read char
         MOV AH, 01H
         INT 21H

    ;convert to upper case
         MOV BL, AL
         SUB BL, 32
         MOV CHAR, BL

    ; print newline
         MOV DL, CR
         MOV AH, 02H
         INT 21H

         MOV DL, LF
         INT 21H

    ;print msg2
         MOV AH, 09H
         LEA DX, msg2
         INT 21H

    ; print newline
         MOV DL, CR
         MOV AH, 02H
         INT 21H

         MOV DL, LF
         INT 21H

    ;print char
         MOV DL, CHAR
         MOV AH, 02H
         INT 21H

    ; exit
         MOV AH, 4CH
         INT 21H
MAIN ENDP
END MAIN
