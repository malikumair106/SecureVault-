; ==========================================
; SECUREVAULT - MULTI USER LOGIN MODULE
; ==========================================

AccountMenu PROC

AccountMenuStart:
    LEA DX, accountMenuText
    CALL PrintString
    CALL ReadChoice

    CMP AL, '1'
    JE AccountLoginOption
    CMP AL, '2'
    JE AccountRegisterOption
    CMP AL, '3'
    JE AccountExitOption

    LEA DX, invalidMsg
    CALL PrintString
    JMP AccountMenuStart

AccountLoginOption:
    CALL MasterLogin
    RET

AccountRegisterOption:
    CALL RegisterUser
    JMP AccountMenuStart

AccountExitOption:
    LEA DX, exitMsg
    CALL PrintString
    MOV AH, 4CH
    INT 21H

AccountMenu ENDP


; ==========================================
; CLEAR CURRENT USER VAULT DATA
; ==========================================

ClearVaultData PROC

    MOV recordCount, 0

    LEA DI, siteNames
    MOV CX, 100
    XOR AL, AL
    REP STOSB

    LEA DI, savedPasswords
    MOV CX, 100
    XOR AL, AL
    REP STOSB

    LEA DI, siteLengths
    MOV CX, 5
    XOR AL, AL
    REP STOSB

    LEA DI, passwordLengths
    MOV CX, 5
    XOR AL, AL
    REP STOSB

    RET

ClearVaultData ENDP


; ==========================================
; READ AND VALIDATE USERNAME
; ==========================================

ReadUserName PROC

    LEA DX, usernamePrompt
    CALL PrintString

    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    MOV AL, [inputBuffer+1]
    CMP AL, 1
    JB InvalidUserName
    CMP AL, 8
    JA InvalidUserName

    MOV userNameLength, AL

    LEA SI, inputBuffer+2
    LEA DI, userName
    XOR CX, CX
    MOV CL, userNameLength

ReadUserNameLoop:
    MOV AL, [SI]

    CMP AL, 'a'
    JB CheckUppercase
    CMP AL, 'z'
    JA CheckUppercase
    SUB AL, 20H

CheckUppercase:
    CMP AL, 'A'
    JB CheckDigit
    CMP AL, 'Z'
    JBE StoreUserCharacter

CheckDigit:
    CMP AL, '0'
    JB InvalidUserName
    CMP AL, '9'
    JA InvalidUserName

StoreUserCharacter:
    MOV [DI], AL
    INC SI
    INC DI
    LOOP ReadUserNameLoop

    CLC
    RET

InvalidUserName:
    LEA DX, invalidUsernameMsg
    CALL PrintString
    STC
    RET

ReadUserName ENDP


; ==========================================
; CREATE USER FILENAMES
; ==========================================

BuildUserFileNames PROC

    LEA SI, userName
    LEA DI, masterFileName
    XOR CX, CX
    MOV CL, userNameLength
    REP MOVSB

    MOV BYTE PTR [DI], '.'
    INC DI
    MOV BYTE PTR [DI], 'M'
    INC DI
    MOV BYTE PTR [DI], 'S'
    INC DI
    MOV BYTE PTR [DI], 'T'
    INC DI
    MOV BYTE PTR [DI], 0

    LEA SI, userName
    LEA DI, vaultFileName
    XOR CX, CX
    MOV CL, userNameLength
    REP MOVSB

    MOV BYTE PTR [DI], '.'
    INC DI
    MOV BYTE PTR [DI], 'T'
    INC DI
    MOV BYTE PTR [DI], 'X'
    INC DI
    MOV BYTE PTR [DI], 'T'
    INC DI
    MOV BYTE PTR [DI], 0

    RET

BuildUserFileNames ENDP


; ==========================================
; REGISTER NEW USER
; ==========================================

RegisterUser PROC

    CALL ReadUserName
    JC RegisterDone

    CALL BuildUserFileNames

    ; Check duplicate username
    LEA DX, masterFileName
    MOV AX, 3D00H
    INT 21H
    JC NewRegistration

    MOV BX, AX
    MOV AH, 3EH
    INT 21H

    LEA DX, accountExistsMsg
    CALL PrintString
    RET

NewRegistration:

    ; Ask for password for EVERY new user
    LEA DX, registerPasswordPrompt
    CALL PrintString

    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    CMP BYTE PTR [inputBuffer+1], 0
    JE InvalidRegisterPassword

    CMP BYTE PTR [inputBuffer+1], 8
    JA InvalidRegisterPassword

    MOV AL, [inputBuffer+1]
    MOV masterPasswordLength, AL

    LEA SI, inputBuffer+2
    LEA DI, masterPassword
    XOR CX, CX
    MOV CL, masterPasswordLength
    REP MOVSB

    CALL SaveMasterPassword

    ; Migrate old vault only for first UMAIR account
    CMP userNameLength, 5
    JNE CreateEmptyVault

    CMP BYTE PTR userName, 'U'
    JNE CreateEmptyVault
    CMP BYTE PTR userName+1, 'M'
    JNE CreateEmptyVault
    CMP BYTE PTR userName+2, 'A'
    JNE CreateEmptyVault
    CMP BYTE PTR userName+3, 'I'
    JNE CreateEmptyVault
    CMP BYTE PTR userName+4, 'R'
    JNE CreateEmptyVault

    MOV BYTE PTR vaultFileName, 'V'
    MOV BYTE PTR vaultFileName+1, 'A'
    MOV BYTE PTR vaultFileName+2, 'U'
    MOV BYTE PTR vaultFileName+3, 'L'
    MOV BYTE PTR vaultFileName+4, 'T'
    MOV BYTE PTR vaultFileName+5, '.'
    MOV BYTE PTR vaultFileName+6, 'T'
    MOV BYTE PTR vaultFileName+7, 'X'
    MOV BYTE PTR vaultFileName+8, 'T'
    MOV BYTE PTR vaultFileName+9, 0

    CALL ClearVaultData
    CALL LoadVault

    CALL BuildUserFileNames
    CALL SaveVault
    JMP RegistrationSuccess

CreateEmptyVault:
    CALL ClearVaultData
    CALL SaveVault

RegistrationSuccess:
    LEA DX, accountCreatedMsg
    CALL PrintString
    RET

InvalidRegisterPassword:
    LEA DX, masterChangeError
    CALL PrintString

RegisterDone:
    RET

RegisterUser ENDP


; ==========================================
; USER LOGIN
; ==========================================

MasterLogin PROC

LoginAgain:

    CALL ReadUserName
    JC LoginAgain

    CALL BuildUserFileNames

    LEA DX, masterFileName
    MOV AX, 3D00H
    INT 21H
    JC UserNotFound

    MOV BX, AX
    MOV AH, 3EH
    INT 21H

    CALL LoadMasterPassword

    LEA DX, loginPrompt
    CALL PrintString

    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    MOV AL, masterPasswordLength
    CMP [inputBuffer+1], AL
    JNE WrongLogin

    LEA SI, inputBuffer+2
    LEA DI, masterPassword
    XOR CX, CX
    MOV CL, masterPasswordLength

ComparePassword:
    MOV AL, [SI]
    CMP AL, [DI]
    JNE WrongLogin

    INC SI
    INC DI
    LOOP ComparePassword

    LEA DX, loginSuccess
    CALL PrintString

    CALL ClearVaultData
    CALL LoadVault

    RET

UserNotFound:
    LEA DX, accountNotFoundMsg
    CALL PrintString
    JMP LoginAgain

WrongLogin:
    LEA DX, loginError
    CALL PrintString
    JMP LoginAgain

MasterLogin ENDP

