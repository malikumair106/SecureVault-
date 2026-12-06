EncryptVault PROC
    PUSH SI
    PUSH CX

    LEA SI, vaultBuffer
    MOV CX, 211

EncryptVaultLoop:
    XOR BYTE PTR [SI], 5AH
    INC SI
    LOOP EncryptVaultLoop

    POP CX
    POP SI
    RET
EncryptVault ENDP

DecryptVault PROC
    PUSH SI
    PUSH CX

    LEA SI, vaultBuffer
    MOV CX, 211

DecryptVaultLoop:
    XOR BYTE PTR [SI], 5AH
    INC SI
    LOOP DecryptVaultLoop

    POP CX
    POP SI
    RET
DecryptVault ENDP
