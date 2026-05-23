.MODEL SMALL
.STACK 100H
.DATA
    letter1 DB  ?
    letter2 DB  ?
    letter3 DB  ?
    ans     DB  ?
    equal   DB  "All letters are equal", "$"
    CR      EQU 0DH
    LF      EQU 0AH
    prompt  DB  "Enter three letters: ", "$"
.CODE
MAIN PROC
    ;init
                       MOV AX, @DATA
                       MOV DS, AX
    ;promt
                       LEA DX, prompt
                       MOV AH, 9H
                       INT 21H
                       MOV AH, 21H
                       MOV DL, LF
                       INT 21H
    ;input
                       MOV AH, 1H
                       INT 21H
                       MOV letter1, AL

                       MOV AH, 2H
                       MOV DL, ' '
                       INT 21H

                       MOV AH, 1H
                       INT 21H
                       MOV letter2, AL

                       MOV AH, 2H
                       MOV DL, ' '
                       INT 21H


                       MOV AH, 1H
                       INT 21H
                       MOV letter3, AL

                       MOV AH, 2H
                       MOV DL, ' '
                       INT 21H
    ;compare
                       MOV AL, letter1
                       CMP AL, letter2
                       JG  L1_greater_than_L2
                       JE  L1_equal_to_L2
                       JMP L1_less_than_L2

    L1_greater_than_L2:
                       MOV AL, letter3
                       CMP AL, letter1
                       JG  print_L1
                       JE  print_L2
                       MOV AL, letter3
                       CMP AL, letter2
                       JGE print_L3
                       JMP print_L2

    L1_equal_to_L2:    
                       MOV AL, letter3
                       CMP AL, letter1
                       JG  print_L1
                       JE  print_equal
                       JMP print_L3

    L1_less_than_L2:   
                       MOV AL, letter3
                       CMP AL, letter2
                       JG  print_L2
                       JE  print_L1
                       CMP AL, letter1
                       JGE print_L3
                       JMP print_L1

    print_L1:          
                       MOV AH, 2H
                       MOV DL, LF
                       INT 21H
                       MOV DL, letter1
                       INT 21H
                       MOV DL, LF
                       INT 21H
                       JMP RETURN

    print_L2:          
                       MOV AH, 2H
                       MOV DL, LF
                       INT 21H
                       MOV DL, letter2
                       INT 21H
                       MOV DL, LF
                       INT 21H
                       JMP RETURN

    print_L3:          
                       MOV AH, 2H
                       MOV DL, LF
                       INT 21H
                       MOV DL, letter3
                       INT 21H
                       MOV DL, LF
                       INT 21H
                       JMP RETURN

    print_equal:       
                       MOV AH, 2H
                       MOV DL, LF
                       INT 21H
                       LEA DX, equal
                       MOV AH, 9H
                       INT 21H
                       MOV AH, 2H
                       MOV DL, LF
                       INT 21H
                       JMP RETURN

    RETURN:            
                       MOV AH, 4CH
                       INT 21H
MAIN ENDP
END MAIN