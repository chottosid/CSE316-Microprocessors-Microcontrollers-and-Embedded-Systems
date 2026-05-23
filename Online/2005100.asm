.MODEL SMALL
.STACK 100H

.DATA
    string       DB 'aioummmmmmmooo$'
    vowelcnt     DB 0
    consonantcnt DB 0
    prompt1      DB 'Vowel Count: $'
    prompt2      DB 'Consonant Count: $'
    newline      DB 10,13,'$'
.CODE

PrintDigits PROC
                   MOV  CX, 10               ; Set divisor to 10 for decimal digits
                   MOV  BX, 0                ; Initialize digit counter
    Extract_Digits:
                   XOR  DX, DX               ; Clear any previous remainder
                   DIV  CX                   ; Divide AX by 10, quotient in AX, remainder in DX
                   PUSH DX                   ; Push the remainder onto the stack
                   INC  BX                   ; Increment digit counter
                   CMP  AX, 0                ; Check if quotient is 0
                   JNE  Extract_Digits       ; If not, repeat the loop
                
    SUM_:          
                   CMP  BX, 0                ; Check if all digits have been printed
                   JE   Exit_                ; If so, exit the procedure
                   XOR  AX, AX               ; Clear AX for use in printing digits
                   POP  AX                   ; Pop the next digit from the stack

                   ADD  AX, 30H              ; Convert the digit to ASCII
                   MOV  DL, AL               ; Move the digit to DL for printing
                   MOV  AH, 2                ; Print the digit
                   INT  21H
                   DEC  BX                   ; Decrement the digit counter
                   JMP  SUM_                 ; Repeat the loop
    Exit_:         
                   RET

PrintDigits ENDP

MAIN PROC
                   MOV  AX, @DATA
                   MOV  DS, AX
                   MOV  SI, offset string
                   MOV  CX,0
                   MOV  vowelcnt, 00H
                   MOV  consonantcnt, 00H
    START:         
                   XOR  AX,AX
                   MOV  AX,[SI]
                   MOV  AH, 00H
                   CMP  AX, '$'
                   JE   EXIT
                   CMP  AX, 'a'
                   JE   VOWEL
                   CMP  AX, 'e'
                   JE   VOWEL
                   CMP  AX, 'i'
                   JE   VOWEL
                   CMP  AX, 'o'
                   JE   VOWEL
                   CMP  AX, 'u'
                   JE   VOWEL
                   INC  consonantcnt
                   ADD  SI, 1
                   JMP  START
    VOWEL:         
                   INC  vowelcnt
                   ADD  SI, 1
                   JMP  START

    EXIT:          
                   MOV  AH, 09H
                   LEA  DX, prompt1
                   INT  21H

                   XOR  AX, AX
                   MOV  BH, 0
                   MOV  BL, vowelcnt
                   MOV  AX, BX
                   CALL PrintDigits

                   MOV  AH, 09H
                   LEA  DX, newline
                   INT  21H

                   MOV  AH, 09H
                   LEA  DX, prompt2
                   INT  21H

                   XOR  AX, AX
                   MOV  BH,0
                   MOV  BL, consonantcnt
                   MOV  AX, BX
                   CALL PrintDigits

                   MOV  AH, 09H
                   LEA  DX, newline
                   INT  21H

                   MOV  AH, 4CH
                   INT  21H

MAIN ENDP
END MAIN
