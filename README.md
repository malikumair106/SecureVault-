# SecureVault
## 8086 Assembly Language Semester Project

### Project Overview
SecureVault is a password management application developed using 8086 Assembly Language. It allows users to securely manage website and application credentials through a master password.

### Features
- Master password authentication
- Add new website credentials
- View saved credentials
- Search credentials by website name
- Update saved passwords
- Delete saved records
- Change master password
- Persistent master password storage
- Persistent vault storage
- XOR-based password encryption and decryption

### Technologies and Tools
- 8086 Assembly Language
- JWasm Assembler
- DOSBox-X Emulator
- DOS Interrupts (INT 21H)

### Project Structure
- `src/` - Main assembly source code
- `build/` - Compiled executable and data files
- `tools/` - JWasm assembler
- `backups/` - Previous source code backups
- `report/` - Project documentation

### Build Instructions
Open PowerShell in the project directory and run:

```powershell
& ".\tools\JWasm\JWasm.exe" -0 -mz -Fo"build\SecureVault.exe" "src\main.asm"
```

### Run Instructions
Launch DOSBox-X and execute:

```dos
mount c C:\SV
c:
SECURE~1.EXE
```

### Encryption Note
SecureVault uses XOR encryption with a demonstration key for educational purposes. This is not production-grade encryption and should not be used to protect real credentials.

### Academic Purpose
This project demonstrates procedures, stack operations, arrays, string instructions, DOS interrupts, file handling, conditional logic, and basic encryption concepts in 8086 Assembly Language.
