# SecureVault – 8086 Assembly Password Manager

**A Menu-Driven Password Management System Developed Using 8086 Assembly Language**

## 📌 Overview

SecureVault is an academic semester project developed using 8086 Assembly Language. It provides a simple and organized environment for managing password records through a menu-driven interface.

The project demonstrates fundamental assembly language concepts, including procedures, file handling, string operations, conditional jumps, and data encryption.

## 🎯 Objectives

- Develop a password management application using 8086 Assembly Language.
- Implement master password authentication.
- Allow users to add, view, search, update, and delete password records.
- Store password data in files for future access.
- Apply basic XOR encryption to stored data.
- Understand low-level programming and DOS-based file operations.

## ✨ Features

| Feature | Description |
|---|---|
| Master Login | Secure access using a master password. |
| Account Management | Register and log in using account credentials. |
| Add Password | Store new website or application credentials. |
| View Passwords | Display saved password records. |
| Search Password | Find a specific saved record. |
| Update Password | Modify existing password records. |
| Delete Password | Remove unwanted records. |
| Change Master Password | Update the master password. |
| File Storage | Save and load records using DOS file handling. |
| XOR Encryption | Apply basic XOR encryption to stored vault data. |

## 🛠️ Technologies & Tools

- **Programming Language:** 8086 Assembly Language
- **Assembler:** JWasm
- **Emulator:** DOSBox-X
- **Editor:** Visual Studio Code
- **Version Control:** Git and GitHub
- **Platform:** Windows

## 📁 Project Structure

```text
SecureVault/
│
├── src/
│   ├── main.asm
│   ├── login.asm
│   ├── password.asm
│   ├── master.asm
│   ├── storage.asm
│   ├── encryption.asm
│   └── common.asm
│
├── tools/
│   └── JWasm/
│
├── build/
│
├── backups/
│
├── .gitignore
└── README.md
```

## ⚙️ System Architecture

SecureVault is organized into multiple assembly source files. Each file handles a specific responsibility.

| File | Responsibility |
|---|---|
| `main.asm` | Main program and menu management. |
| `login.asm` | User registration and login functionality. |
| `password.asm` | Password record operations. |
| `master.asm` | Master password management. |
| `storage.asm` | File storage and retrieval. |
| `encryption.asm` | XOR encryption and decryption. |
| `common.asm` | Shared procedures and utility functions. |

## 🔐 Encryption Mechanism

SecureVault uses a basic XOR encryption technique to transform stored vault data.

- Encryption key: `5AH`
- Each data byte is XORed with the encryption key.
- The same XOR operation is used to restore the original data.

**Encryption formula:**

```text
Encrypted Data = Original Data XOR 5AH
```

**Decryption formula:**

```text
Original Data = Encrypted Data XOR 5AH
```

Note: XOR encryption with a fixed key is a basic educational technique and is not suitable for protecting real-world sensitive passwords.

## 💾 File Storage

The application uses DOS file handling to save and retrieve information.

- Master password information is stored separately.
- Vault password records are stored in a separate file.
- Saved records can be loaded again when the application starts.

The current implementation uses separate master and vault files rather than a single `.DAT` file.

## ▶️ Compilation and Execution

### Step 1: Compile the Project

Open PowerShell in the project directory and execute:

```powershell
& ".\tools\JWasm\JWasm.exe" -0 -mz -Fo"build\SecureVault.exe" "src\main.asm"
```

### Step 2: Open DOSBox-X

Launch DOSBox-X.

### Step 3: Mount the Build Directory

```dos
mount c C:\SV
```

### Step 4: Switch to Drive C

```dos
c:
```

### Step 5: Run SecureVault

```dos
SECURE~1.EXE
```

## 🧪 Testing

The following test scenarios are relevant to the application:

| Test Case | Expected Result |
|---|---|
| Register a new account | Account credentials are accepted and saved. |
| Login with valid credentials | Access is granted. |
| Login with invalid credentials | Access is denied. |
| Add a password record | New record is saved. |
| View saved records | Stored records are displayed. |
| Search for a record | Matching record is displayed. |
| Update a record | Existing record is modified. |
| Delete a record | Selected record is removed. |
| Change master password | Master password is updated. |
| Restart application | Previously saved data can be loaded. |

## ⚠️ Limitations

- Developed specifically for the 8086 architecture.
- Uses a text-based DOS interface.
- XOR encryption with a fixed key provides limited security.
- The application is intended for academic learning rather than real-world password storage.

## 🚀 Future Enhancements

- Stronger encryption techniques.
- Improved user interface.
- Single-file account-based data storage.
- Better input validation and error handling.
- Enhanced account and data management.

## 📚 Learning Outcomes

Through this project, we gained practical experience with:

- 8086 Assembly Language programming.
- Registers, memory addressing, and instructions.
- Procedures and modular programming.
- Conditional and unconditional jumps.
- DOS interrupt-based input/output.
- File creation, reading, writing, and deletion.
- Basic XOR encryption.
- Debugging and testing assembly programs.
- Git and GitHub version control.

## 👥 Project Information

- **Project Name:** SecureVault
- **Course:** Computer Organization and Assembly Language (COAL)
- **Project Type:** Semester Project
- **Programming Language:** 8086 Assembly Language
- **Team Size:** 4 Members

## 🔗 Repository

[SecureVault – GitHub Repository](https://github.com/malikumair106/SecureVault-)

## 📝 Conclusion

SecureVault demonstrates how a basic password management system can be developed using 8086 Assembly Language. It combines authentication, password record management, file handling, and basic encryption in a modular application.

The project helped us understand low-level programming concepts and gain practical experience in developing a complete assembly language application.

---

**Developed as an academic COAL Semester Project**