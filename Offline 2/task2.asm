.MODEL SMALL
.STACK 100H
.DATA
    n      DW 0
    digit  DW 0
    result DW 0
    promt  DB 'Enter a number: $'
    promt2 DB 'Sum of the digits is: $'
    LF     DB 0DH,0AH,'$'
.CODE

PrintDigits PROC
                   MOV  CX, 10            ; Set divisor to 10 for decimal digits
                   MOV  BX, 0             ; Initialize digit counter
    Extract_Digits:
                   XOR  DX, DX            ; Clear any previous remainder
                   DIV  CX                ; Divide AX by 10, quotient in AX, remainder in DX
                   PUSH DX                ; Push the remainder onto the stack
                   INC  BX                ; Increment digit counter
                   CMP  AX, 0             ; Check if quotient is 0
                   JNE  Extract_Digits    ; If not, repeat the loop
                
    SUM_:          
                   CMP  BX, 0             ; Check if all digits have been printed
                   JE   Exit_             ; If so, exit the procedure
                   XOR  AX, AX            ; Clear AX for use in printing digits
                   POP  AX                ; Pop the next digit from the stack

                   ADD  AX, 30H           ; Convert the digit to ASCII
                   MOV  DL, AL            ; Move the digit to DL for printing
                   MOV  AH, 2             ; Print the digit
                   INT  21H
                   DEC  BX                ; Decrement the digit counter
                   JMP  SUM_              ; Repeat the loop
    Exit_:         
                   RET

PrintDigits ENDP

SUM PROC
                   CMP  AX, 0             ; Check if quotient is 0
                   JE   Exit              ; If so, exit the procedure
                   MOV  CX, 10            ; Set divisor to 10 for decimal digits
                   MOV  BX, 0             ; Initialize digit counter
                   XOR  DX, DX            ; Clear any previous remainder
                   DIV  CX                ; Divide AX by 10, quotient in AX, remainder in DX
                   ADD  result,DX         ; Push the remainder onto the stack
                   INC  BX                ; Increment digit counter            ; Check if quotient is 0
                   CALL SUM               ; If not, repeat the loop
    Exit:          
                   RET

                   ENDP SUM
MAIN PROC
                   MOV  AX, @DATA
                   MOV  DS, AX
                   LEA  DX, promt
                   MOV  AH,9H
                   INT  21H
                   LEA  DX, LF
                   INT  21H
    INPUT_N:       
                   MOV  AH, 1H
                   INT  21H
                   CMP  AL, 13
                   JE   PROCESS
                   CMP  AL, ' '
                   JE   PROCESS
                   SUB  AL, 30H
                   MOV  AH,0
                   MOV  CX,AX
                   MOV  digit, CX

                   MOV  AX, n
                   MOV  BX, 10
                   MUL  BX
                   MOV  CX,digit
                   ADD  AX, CX
                   MOV  n, AX
                   JMP  INPUT_N

    PROCESS:       

                   MOV  AH,9H
                   LEA  DX, promt2
                   INT  21H
                   MOV  AX, n
                   MOV  CX,10
                   CALL SUM
                   MOV  AX, result
                   CALL PrintDigits
            
                    


                   MOV  AH, 4CH
                   INT  21H
                   ENDP MAIN

END MAIN