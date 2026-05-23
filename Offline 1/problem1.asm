.MODEL SMALL
.STACK 100H
.DATA
    input     DB  ?
    prompt    DB  "Enter a single character: $"
    capital   DB  "You entered a capital letter.$"
    lowercase DB  "You entered a lowercase letter.$"
    number    DB  "You entered a number.$"
    alpha     DB  "You entered an alphabetic character.$"
    LF        EQU 0AH
    CR        EQU 0DH
.CODE
MAIN PROC
    ; Initialization
                           MOV AX, @DATA
                           MOV DS, AX
    ; Prompt user for input
                           MOV AH, 09H
                           LEA DX, prompt
                           INT 21H
    ; Read input
                           MOV AH, 01H
                           INT 21H
    ; Move input to the input variable
                           MOV input, AL
    ; Line feed
                           MOV AH, 02H
                           MOV DL, LF
                           INT 21H
    ; Process
                           CMP input, 'A'
                           JL  not_cap_a_to_cap_Z
                           CMP input, 'Z'
                           JG  not_cap_a_to_cap_z
    ; Jump to END_MAIN if A to Z
                           JMP cap_a_to_cap_z
    not_cap_a_to_cap_z:    
                           CMP input, 'a'
                           JL  not_small_a_to_small_z
                           CMP input, 'z'
                           JG  not_small_a_to_small_z
    ; Jump to END_MAIN if a to z
                           JMP small_a_to_small_z
    not_small_a_to_small_z:
                           CMP input, '0'
                           JL  not_0_to_9
                           CMP input, '9'
                           JG  not_0_to_9
    ; Jump to END_MAIN if 0 to 9
                           JMP digit
    not_0_to_9:            
    ; Jump to END_MAIN for other cases
                           JMP other

    cap_a_to_cap_z:        
                           MOV AH, 09H
                           LEA DX, capital
                           INT 21H
                           MOV AH, 02H
                           MOV DL, LF
                           INT 21H
                           JMP END_MAIN

    small_a_to_small_z:    
                           MOV AH, 09H
                           LEA DX, lowercase
                           INT 21H
                           MOV AH, 02H
                           MOV DL, LF
                           INT 21H
                           JMP END_MAIN

    digit:                 
                           MOV AH, 09H
                           LEA DX, number
                           INT 21H
                           MOV AH, 02H
                           MOV DL, LF
                           INT 21H
                           JMP END_MAIN

    other:                 
                           MOV AH, 09H
                           LEA DX, alpha
                           INT 21H
                           MOV AH, 02H
                           MOV DL, LF
                           INT 21H

    END_MAIN:              
    ; Exit
                           MOV AH, 4CH
                           INT 21H

MAIN ENDP
END MAIN
