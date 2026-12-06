PrintString PROC

    MOV AH, 09H
    INT 21H
    RET

PrintString ENDP

ReadChoice PROC

    MOV AH, 01H
    INT 21H

    CMP AL, 13
    JE ReadChoiceDone

    MOV BL, AL

ReadChoiceClear:

    MOV AH, 01H
    INT 21H

    CMP AL, 13
    JNE ReadChoiceClear

    MOV AL, BL

ReadChoiceDone:

    RET

ReadChoice ENDP
