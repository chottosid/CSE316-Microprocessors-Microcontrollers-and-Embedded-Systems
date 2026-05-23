.MODEL SMALL
.STACK 100H
.DATA
    LF        DB 0AH
    n         DW 0                                              ; Use DW for 16-bit variables
    k         DW 0                                              ; Use DW for 16-bit variables
    digit     DW 0
    result    DW 0
    resultMsg DB 'Result: $'
    prompt    DB 'Enter two numbers separeted by newline: $'
.CODE
PrintDigits PROC
                  MOV  CX, 10           ; Set divisor to 10 for decimal digits
                  MOV  BX, 0            ; Initialize digit counter

    ExtractDigits:
                  XOR  DX, DX           ; Clear any previous remainder
                  DIV  CX               ; Divide AX by 10, quotient in AX, remainder in DX
                  PUSH DX               ; Push the remainder onto the stack
                  INC  BX               ; Increment digit counter
                  CMP  AX, 0            ; Check if quotient is 0
                  JNE  ExtractDigits    ; If not, repeat the loop
                
    Print:        
                  CMP  BX, 0            ; Check if all digits have been printed
                  JE   Exit             ; If so, exit the procedure
                  XOR  AX, AX           ; Clear AX for use in printing digits
                  POP  AX               ; Pop the next digit from the stack

                  ADD  AX, 30H          ; Convert the digit to ASCII
                  MOV  DL, AL           ; Move the digit to DL for printing
                  MOV  AH, 2            ; Print the digit
                  INT  21H
                  DEC  BX               ; Decrement the digit counter
                  JMP  Print            ; Repeat the loop
    Exit:         
                  RET

PrintDigits ENDP

MAIN PROC
                  MOV  AX, @DATA
                  MOV  DS, AX
                  MOV  n, 0
                  MOV  k, 0
                  MOV  digit, 0
                  MOV  result, 0
                  LEA  DX, prompt
                  MOV  AH, 9H
                  INT  21H
                    

    INPUT_N:      
                  MOV  AH, 1H
                  INT  21H
                  CMP  AL, 13
                  JE   INPUT_K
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

    INPUT_K:      
                  MOV  AH, 1H
                  INT  21H
                  CMP  AL, 13           ; Compare with the ASCII value for carriage return
                  JE   CALC
                  SUB  AL, 30H
                  MOV  AH,0
                  MOV  CX,AX
                  MOV  digit, CX

                  MOV  AX, k
                  MOV  BX, 10
                  MUL  BX
                  ADD  AX, digit
                  MOV  k, AX
                  JMP  INPUT_K

    CALC:         
                  LEA  DX, resultMsg
                  MOV  AH, 9H
                  INT  21H
                  MOV  CX, k
    FNC:          
                  XOR  AX, AX
                  MOV  AX, n
                  ADD  result, AX
                  MOV  DX, 0
                  DIV  CX
                  MOV  n, AX
                  CMP  n, 0
                  JNE  FNC

                  MOV  AX, result
                  CALL PrintDigits
                  MOV  AH, 4CH
                  INT  21H
                  ENDP MAIN

END MAIN