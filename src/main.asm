.MODEL SMALL
.STACK 100H

.DATA

menuText DB 13,10
         DB '================================',13,10
         DB '          SECUREVAULT           ',13,10
         DB '     8086 ASSEMBLY PROJECT      ',13,10
         DB '================================',13,10
         DB '1. Add New Password',13,10
         DB '2. View All Passwords',13,10
         DB '3. Search Password',13,10
         DB '4. Update Password',13,10
         DB '5. Delete Password',13,10
         DB '6. Change Master Password',13,10
         DB '7. Exit',13,10
         DB '================================',13,10
         DB 'Enter Your Choice: $'

addMsg DB 13,10,'Add Password feature selected.',13,10,'$'
viewMsg DB 13,10,'View Passwords feature selected.',13,10,'$'
searchMsg DB 13,10,'Search Password feature selected.',13,10,'$'
updateMsg DB 13,10,'Update Password feature selected.',13,10,'$'
deleteMsg DB 13,10,'Delete Password feature selected.',13,10,'$'
changeMsg DB 13,10,'Change Master Password selected.',13,10,'$'
newMasterPrompt DB 13,10,'Enter New Master Password (1-8 characters): $'
masterChangeSuccess DB 13,10,'Master Password Changed Successfully!',13,10,'$'
masterChangeError DB 13,10,'Password must be 1 to 8 characters!',13,10,'$'
invalidMsg DB 13,10,'Invalid choice! Try again.',13,10,'$'
exitMsg DB 13,10,'Thank you for using SecureVault!',13,10,'$'
loginPrompt DB 13,10,'Enter Master Password: $'
loginSuccess DB 13,10,'Login Successful!',13,10,'$'
loginError DB 13,10,'Incorrect Password! Try Again.',13,10,'$'
masterPassword DB 'admin123'
masterPasswordLength DB 8
masterFileName DB 13 DUP(0)
masterFileBuffer DB 9 DUP(0)
vaultFileName DB 13 DUP(0)
vaultBuffer DB 211 DUP(0)
inputBuffer DB 20,0,20 DUP(?)


recordCount DB 0
siteNames DB 100 DUP('$')
savedPasswords DB 100 DUP('$')
siteLengths DB 5 DUP(0)
passwordLengths DB 5 DUP(0)
siteLabel DB 13,10,'Website/App: $'
passwordLabel DB 13,10,'Password: $'
emptyVaultMsg DB 13,10,'No passwords saved yet.',13,10,'$'

sitePrompt DB 13,10,'Enter Website/App Name: $'
passwordPrompt DB 13,10,'Enter Account Password: $'
savedMsg DB 13,10,'Password saved successfully!',13,10,'$'
fullMsg DB 13,10,'Vault is full! Maximum 5 records.',13,10,'$'
searchPrompt DB 13,10,'Enter Website/App Name to Search: $'
notFoundMsg DB 13,10,'Record not found!',13,10,'$'
foundMsg DB 13,10,'Record found!',13,10,'$'
updateSearchPrompt DB 13,10,'Enter Website/App Name: $'
newPasswordPrompt DB 13,10,'Enter New Password: $'
updateSuccessMsg DB 13,10,'Password updated successfully!',13,10,'$'
updateNotFoundMsg DB 13,10,'Website/App not found!',13,10,'$'
deletePrompt DB 13,10,'Enter Website/App Name to Delete: $'
deleteSuccessMsg DB 13,10,'Password deleted successfully!',13,10,'$'
deleteNotFoundMsg DB 13,10,'Record not found!',13,10,'$'
selectedIndex DB 0

accountMenuText DB 13,10
                DB '================================',13,10
                DB '          SECUREVAULT           ',13,10
                DB '================================',13,10
                DB '1. Login',13,10
                DB '2. Register New Account',13,10
                DB '3. Exit',13,10
                DB '================================',13,10
                DB 'Enter Your Choice: $'

usernamePrompt DB 13,10,'Enter Username (1-8 characters): $'
registerPasswordPrompt DB 13,10,'Create Master Password (1-8 characters): $'
accountExistsMsg DB 13,10,'Username already exists!',13,10,'$'
accountCreatedMsg DB 13,10,'Account Created Successfully!',13,10,'$'
invalidUsernameMsg DB 13,10,'Invalid Username!',13,10,'$'
accountNotFoundMsg DB 13,10,'Account not found!',13,10,'$'

userName DB 8 DUP(0)
userNameLength DB 0

.CODE

MAIN PROC

    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX
    CLD
    CALL AccountMenu

MainMenu:

    LEA DX, menuText
    CALL PrintString

    CALL ReadChoice

    CMP AL, '1'
    JE OptionAdd

    CMP AL, '2'
    JE OptionView

    CMP AL, '3'
    JE OptionSearch

    CMP AL, '4'
    JE OptionUpdate

    CMP AL, '5'
    JE OptionDelete

    CMP AL, '6'
    JE OptionChange

    CMP AL, '7'
    JE OptionExit

    JMP InvalidChoice

OptionAdd:

    CALL AddPassword
    JMP MainMenu

OptionView:

    CALL ViewPasswords
    JMP MainMenu

OptionSearch:

    CALL SearchPassword
    JMP MainMenu

OptionUpdate:

    CALL UpdatePassword
    JMP MainMenu

OptionDelete:

    CALL DeletePassword
    JMP MainMenu

OptionChange:

    CALL ChangeMasterPassword
    JMP MainMenu

InvalidChoice:

    LEA DX, invalidMsg
    CALL PrintString
    JMP MainMenu

OptionExit:

    LEA DX, exitMsg
    CALL PrintString

    MOV AH, 4CH
    INT 21H

MAIN ENDP



INCLUDE src\common.asm
INCLUDE src\login.asm
INCLUDE src\password.asm
INCLUDE src\encryption.asm
INCLUDE src\storage.asm
INCLUDE src\master.asm
END MAIN



