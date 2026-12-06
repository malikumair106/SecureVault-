; ==========================================
; SECUREVAULT - PASSWORD MANAGEMENT MODULE
; ==========================================

; SECTION 1: ADD PASSWORD

AddPassword PROC

    CMP recordCount, 5
    JAE VaultFull

    LEA DX, sitePrompt
    CALL PrintString
    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    XOR AX, AX
    MOV AL, recordCount
    MOV BL, 20
    MUL BL
    LEA DI, siteNames
    ADD DI, AX

    XOR BX, BX
    MOV BL, recordCount
    MOV AL, [inputBuffer+1]
    MOV siteLengths[BX], AL

    LEA SI, inputBuffer+2
    XOR CX, CX
    MOV CL, [inputBuffer+1]
    REP MOVSB

    LEA DX, passwordPrompt
    CALL PrintString
    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    XOR AX, AX
    MOV AL, recordCount
    MOV BL, 20
    MUL BL
    LEA DI, savedPasswords
    ADD DI, AX

    XOR BX, BX
    MOV BL, recordCount
    MOV AL, [inputBuffer+1]
    MOV passwordLengths[BX], AL

    LEA SI, inputBuffer+2
    XOR CX, CX
    MOV CL, [inputBuffer+1]
    REP MOVSB

    INC recordCount
    CALL SaveVault

    LEA DX, savedMsg
    CALL PrintString
    RET

VaultFull:
    LEA DX, fullMsg
    CALL PrintString
    RET

AddPassword ENDP


; SECTION 2: VIEW ALL PASSWORDS

ViewPasswords PROC

    CMP recordCount, 0
    JE EmptyVault

    XOR BX, BX

ViewLoop:
    CALL PrintRecord
    INC BL
    CMP BL, recordCount
    JB ViewLoop
    RET

EmptyVault:
    LEA DX, emptyVaultMsg
    CALL PrintString
    RET

ViewPasswords ENDP


; SECTION 3: SEARCH PASSWORD

SearchPassword PROC

    CMP recordCount, 0
    JE SearchNotFound

    LEA DX, searchPrompt
    CALL PrintString
    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    CALL FindSite
    JC SearchNotFound

    LEA DX, foundMsg
    CALL PrintString
    CALL PrintRecord
    RET

SearchNotFound:
    LEA DX, notFoundMsg
    CALL PrintString
    RET

SearchPassword ENDP


; SECTION 4: UPDATE PASSWORD

UpdatePassword PROC

    CMP recordCount, 0
    JE UpdateNotFound

    LEA DX, updateSearchPrompt
    CALL PrintString
    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    CALL FindSite
    JC UpdateNotFound

    MOV selectedIndex, BL

    LEA DX, newPasswordPrompt
    CALL PrintString
    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    XOR AX, AX
    MOV AL, selectedIndex
    MOV CX, 20
    MUL CX

    LEA DI, savedPasswords
    ADD DI, AX

    XOR BX, BX
    MOV BL, selectedIndex
    MOV AL, [inputBuffer+1]
    MOV passwordLengths[BX], AL

    LEA SI, inputBuffer+2
    XOR CX, CX
    MOV CL, [inputBuffer+1]
    REP MOVSB

    CALL SaveVault

    LEA DX, updateSuccessMsg
    CALL PrintString
    RET

UpdateNotFound:
    LEA DX, updateNotFoundMsg
    CALL PrintString
    RET

UpdatePassword ENDP


; SECTION 5: DELETE PASSWORD

DeletePassword PROC

    CMP recordCount, 0
    JE DeleteNotFound

    LEA DX, deletePrompt
    CALL PrintString
    LEA DX, inputBuffer
    MOV AH, 0AH
    INT 21H

    CALL FindSite
    JC DeleteNotFound

    MOV selectedIndex, BL

DeleteShiftLoop:

    XOR BX, BX
    MOV BL, selectedIndex

    MOV AL, recordCount
    DEC AL
    CMP BL, AL
    JAE DeleteClear

    XOR AX, AX
    MOV AL, selectedIndex
    MOV CX, 20
    MUL CX

    LEA DI, siteNames
    ADD DI, AX
    LEA SI, siteNames
    ADD SI, AX
    ADD SI, 20
    MOV CX, 20
    REP MOVSB

    LEA DI, savedPasswords
    ADD DI, AX
    LEA SI, savedPasswords
    ADD SI, AX
    ADD SI, 20
    MOV CX, 20
    REP MOVSB

    XOR BX, BX
    MOV BL, selectedIndex
    INC BL
    MOV AL, siteLengths[BX]
    DEC BL
    MOV siteLengths[BX], AL

    INC BL
    MOV AL, passwordLengths[BX]
    DEC BL
    MOV passwordLengths[BX], AL

    INC selectedIndex
    JMP DeleteShiftLoop

DeleteClear:

    DEC recordCount

    XOR BX, BX
    MOV BL, recordCount
    MOV siteLengths[BX], 0
    MOV passwordLengths[BX], 0

    CALL SaveVault

    LEA DX, deleteSuccessMsg
    CALL PrintString
    RET

DeleteNotFound:
    LEA DX, deleteNotFoundMsg
    CALL PrintString
    RET

DeletePassword ENDP


; SECTION 6: COMMON SEARCH HELPER

; Input: inputBuffer
; Output: BL = matching record index
; CF = 0 if found, CF = 1 if not found

FindSite PROC

    XOR BX, BX

FindSiteLoop:

    MOV AL, siteLengths[BX]
    CMP AL, [inputBuffer+1]
    JNE FindSiteNext

    XOR AX, AX
    MOV AL, BL
    MOV CX, 20
    MUL CX

    LEA SI, siteNames
    ADD SI, AX
    LEA DI, inputBuffer+2

    XOR CX, CX
    MOV CL, siteLengths[BX]

FindSiteCompare:

    JCXZ FindSiteFound

    MOV AL, [SI]
    CMP AL, [DI]
    JNE FindSiteNext

    INC SI
    INC DI
    LOOP FindSiteCompare

FindSiteFound:
    CLC
    RET

FindSiteNext:
    INC BL
    CMP BL, recordCount
    JB FindSiteLoop

    STC
    RET

FindSite ENDP


; SECTION 7: COMMON DISPLAY HELPER

; Input: BL = record index

PrintRecord PROC

    PUSH AX
    PUSH BX
    PUSH CX
    PUSH SI

    XOR BH, BH

    LEA DX, siteLabel
    CALL PrintString

    XOR AX, AX
    MOV AL, BL
    MOV CX, 20
    MUL CX

    LEA SI, siteNames
    ADD SI, AX

    XOR CX, CX
    MOV CL, siteLengths[BX]

PrintRecordSite:

    JCXZ PrintRecordPasswordLabel

    MOV DL, [SI]
    MOV AH, 02H
    INT 21H
    INC SI
    LOOP PrintRecordSite

PrintRecordPasswordLabel:

    LEA DX, passwordLabel
    CALL PrintString

    XOR AX, AX
    MOV AL, BL
    MOV CX, 20
    MUL CX

    LEA SI, savedPasswords
    ADD SI, AX

    XOR CX, CX
    MOV CL, passwordLengths[BX]

PrintRecordPassword:

    JCXZ PrintRecordDone

    MOV DL, [SI]
    MOV AH, 02H
    INT 21H
    INC SI
    LOOP PrintRecordPassword

PrintRecordDone:

    POP SI
    POP CX
    POP BX
    POP AX
    RET

PrintRecord ENDP
