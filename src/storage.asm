LoadVault PROC

    LEA DX, vaultFileName
    MOV AX, 3D00H
    INT 21H
    JC LoadVaultDone

    MOV BX, AX
    MOV AH, 3FH
    MOV CX, 211
    LEA DX, vaultBuffer
    INT 21H

    CMP AX, 211
    JNE LoadVaultClose


    CALL DecryptVault


    MOV AL, vaultBuffer
    CMP AL, 5
    JA LoadVaultClose

    MOV recordCount, AL

    LEA SI, vaultBuffer+1
    LEA DI, siteLengths
    MOV CX, 5
    REP MOVSB

    LEA SI, vaultBuffer+6
    LEA DI, passwordLengths
    MOV CX, 5
    REP MOVSB

    LEA SI, vaultBuffer+11
    LEA DI, siteNames
    MOV CX, 100
    REP MOVSB

    LEA SI, vaultBuffer+111
    LEA DI, savedPasswords
    MOV CX, 100
    REP MOVSB

LoadVaultClose:
    MOV AH, 3EH
    INT 21H

LoadVaultDone:
    RET

LoadVault ENDP

SaveVault PROC

    MOV AL, recordCount
    MOV vaultBuffer, AL

    LEA SI, siteLengths
    LEA DI, vaultBuffer+1
    MOV CX, 5
    REP MOVSB

    LEA SI, passwordLengths
    LEA DI, vaultBuffer+6
    MOV CX, 5
    REP MOVSB

    LEA SI, siteNames
    LEA DI, vaultBuffer+11
    MOV CX, 100
    REP MOVSB

    LEA SI, savedPasswords

    LEA DI, vaultBuffer+111

    MOV CX, 100

    REP MOVSB


    CALL EncryptVault

    LEA DX, vaultFileName
    MOV CX, 0
    MOV AH, 3CH
    INT 21H
    JC SaveVaultDone

    MOV BX, AX
    MOV AH, 40H
    MOV CX, 211
    LEA DX, vaultBuffer
    INT 21H

    MOV AH, 3EH
    INT 21H

SaveVaultDone:
    RET

SaveVault ENDP

