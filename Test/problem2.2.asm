.MODEL SMALL
.STACK 100H
.DATA
    letter1 DB  ?
    letter2 DB  ?
    letter3 DB  ?
    result  DB  ?
    equal   DB  "All letters are equal", "$"
    CR      EQU 0DH
    LF      EQU 0AH
.CODE
MAIN PROC
    ; Initialization
                  MOV AX, @DATA
                  MOV DS, AX

    ; Input
                  MOV AH, 1H
                  INT 21H
                  MOV letter1, AL

                  MOV AH, 1H
                  INT 21H
                  MOV letter2, AL

                  MOV AH, 1H
                  INT 21H
                  MOV letter3, AL

    ; Compare letters
                  CMP letter1, letter2
                  JNE not_equal

                  CMP letter2, letter3
                  JNE not_equal

    ; All letters are equal
                  LEA DX, equal
                  MOV AH, 9H
                  INT 21H
                  JMP END_MAIN

    not_equal:    
    ; Find the second largest letter
    ; (Assuming ASCII values, so we can compare directly)
                  MOV AH, letter1
                  CMP AH, letter2
                  JL  check_letter3
                  MOV result, letter1
                  JMP print_result

    check_letter3:
                  MOV AH, letter2
                  CMP AH, letter3
                  JL  set_result
                  MOV result, letter2
                  JMP print_result

    set_result:   
                  MOV result, letter3

    print_result: 
    ; Print the second largest letter
                  MOV AH, 2H
                  MOV DL, result
                  INT 21H
                  MOV DL, LF
                  INT 21H

    END_MAIN:     
    ; Exit
                  MOV AH, 4CH
                  INT 21H

MAIN ENDP
END MAIN
