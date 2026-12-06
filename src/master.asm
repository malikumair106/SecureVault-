LoadMasterPassword PROC

    LEA DX, masterFileName
    MOV AX, 3D00H
    INT 21H
    JC LoadMasterDone

    MOV BX, AX
    MOV AH, 3FH
    MOV CX, 9
    LEA DX, masterFileBuffer
    INT 21H

    CMP AX, 9
    JNE LoadMasterClose

    MOV AL, masterFileBuffer
    CMP AL, 1
    JB LoadMasterClose
    CMP AL, 8
    JA LoadMasterClose

    MOV masterPasswordLength, AL

    LEA SI, masterFileBuffer+1
    LEA DI, masterPassword
    MOV CX, 8
    REP MOVSB

LoadMasterClose:
    MOV AH, 3EH
    INT 21H

LoadMasterDone:
    RET

LoadMasterPassword ENDP

SaveMasterPassword PROC

    MOV AL, masterPasswordLength
    MOV masterFileBuffer, AL

    LEA SI, masterPassword
    LEA DI, masterFileBuffer+1
    MOV CX, 8
    REP MOVSB

    LEA DX, masterFileName
    MOV CX, 0
    MOV AH, 3CH
    INT 21H
    JC SaveMasterDone

    MOV BX, AX
    MOV AH, 40H
    MOV CX, 9
    LEA DX, masterFileBuffer
    INT 21H

    MOV AH, 3EH
    INT 21H

SaveMasterDone:
    RET

SaveMasterPassword ENDP

ChangeMasterPassword PROC

    LEA DX, newMasterPrompt
    CALL PrintString

    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    CMP BYTE PTR [inputBuffer+1], 0
    JE InvalidMasterPassword

    CMP BYTE PTR [inputBuffer+1], 8
    JA InvalidMasterPassword

    LEA SI, inputBuffer+2
    LEA DI, masterPassword

    XOR CX, CX
    MOV CL, [inputBuffer+1]

    MOV masterPasswordLength, CL

    REP MOVSB

    CALL SaveMasterPassword

    LEA DX, masterChangeSuccess
    CALL PrintString
    RET

InvalidMasterPassword:

    LEA DX, masterChangeError
    CALL PrintString
    RET

ChangeMasterPassword ENDP
