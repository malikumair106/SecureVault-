# 🔐 SecureVault – 8086 Assembly Password Manager

\<p align="center">   \*\*A Menu-Driven Password Management System Developed Using 8086 Assembly Language\*\* \</p>

## 📌 Overview

SecureVault is an academic semester project developed using 8086 Assembly Language. It is designed to provide a simple and organized environment for managing password records through a menu-driven interface.

The application provides master password authentication and password management operations, including adding, viewing, searching, updating, and deleting stored records.

It also demonstrates fundamental security concepts through XOR-based encryption and decryption, along with DOS file handling for persistent data storage.

## 🎯 Project Objectives

- Develop a practical application using 8086 Assembly Language.
- Implement master password authentication.
- Provide essential password management operations.
- Demonstrate basic encryption and decryption techniques.
- Implement file-based data storage and retrieval.
- Apply modular programming using Assembly procedures.
- Gain practical experience with low-level programming and DOS interrupts.

## ✨ Features

| Feature                | Description                                             |
| ---------------------- | ------------------------------------------------------- |
| Master Login           | Protects access through a master password.              |
| Account Management     | Provides account registration and login functionality.  |
| Add Password           | Adds new password records.                              |
| View Passwords         | Displays stored password records.                       |
| Search Password        | Searches for a particular record.                       |
| Update Password        | Modifies existing records.                              |
| Delete Password        | Removes selected records.                               |
| Change Master Password | Allows the master password to be changed.               |
| File Storage           | Stores information for future access.                   |
| XOR Encryption         | Applies a basic XOR-based transformation to vault data. |

## 🛠️ Technologies and Tools

- **Programming Language:** 8086 Assembly Language
- **Assembler:** JWasm
- **Execution Environment:** DOSBox-X
- **Code Editor:** Visual Studio Code
- **Command-Line Environment:** PowerShell
- **Version Control:** Git
- **Repository Hosting:** GitHub

## 🏗️ Project Structure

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
│       └── JWasm.exe
│
├── build/
│   └── SecureVault.exe
│
├── backups/
│
├── .gitignore
└── README.md
```

## ⚙️ System Architecture

SecureVault follows a modular programming approach. Different source files handle different responsibilities.

| Source File      | Responsibility                          |
| ---------------- | --------------------------------------- |
| `main.asm`       | Main program execution and menu control |
| `login.asm`      | Login and account-related functionality |
| `password.asm`   | Password record management              |
| `master.asm`     | Master password operations              |
| `storage.asm`    | File reading and writing                |
| `encryption.asm` | XOR encryption and decryption           |
| `common.asm`     | Common input and output procedures      |

## 🔒 Encryption Mechanism

SecureVault demonstrates XOR-based encryption using a fixed hexadecimal key:

`5AH`

**Encryption:**

```text
Encrypted Data = Original Data XOR 5AH
```

**Decryption:**

```text
Original Data = Encrypted Data XOR 5AH
```

XOR is a reversible operation. Applying the same key again restores the original data.

**Security Note:** This is a basic educational encryption implementation. A fixed XOR key does not provide strong protection against modern attacks and should not be used to secure real-world passwords.

## 💾 File Handling and Data Storage

The application uses DOS file-handling services to perform operations such as:

- Creating and opening files.
- Reading stored information.
- Writing updated records.
- Closing files.

The current storage design uses separate files for master password information and encrypted vault records:

- `.MST` / `MASTER.TXT` – Master password information.
- `.TXT` / `VAULT.TXT` – Encrypted password vault records.

A single `.DAT` file per user is a possible future enhancement and is not part of the current implementation.

## 🚀 Compilation and Execution

### Prerequisites

- Windows operating system.
- JWasm assembler.
- DOSBox-X.
- SecureVault project source files.

### Step 1: Compile the Project

Open PowerShell in the project directory and execute:

```powershell
& ".\tools\JWasm\JWasm.exe" -0 -mz -Fo"build\SecureVault.exe" "src\main.asm"
```

### Step 2: Launch DOSBox-X

Open DOSBox-X.

### Step 3: Mount the Build Directory

```dos
mount c C:\SV
```

### Step 4: Switch Drive

```dos
c:
```

### Step 5: Run SecureVault

```dos
SECURE~1.EXE
```

## 🧪 Testing

The following test scenarios can be used to evaluate the application:

1. Master password authentication with correct and incorrect credentials.
2. Adding a new password record.
3. Viewing saved records.
4. Searching for an existing record.
5. Updating a stored record.
6. Deleting a record.
7. Changing the master password.
8. Restarting the application to verify data persistence.
9. Checking the encrypted vault file.

## ⚠️ Limitations

- The application uses a text-based DOS interface.
- XOR encryption uses a fixed key and is not suitable for production security.
- Storage uses separate master-password and vault files.
- The application is intended for academic and educational purposes.

## 🔮 Future Enhancements

- Implement stronger encryption algorithms.
- Introduce a single `.DAT` storage file per user.
- Improve input validation and error handling.
- Expand password record capacity.
- Improve the user interface.
- Implement secure backup and recovery features.

## 📚 Learning Outcomes

This project provides practical experience in:

- 8086 Assembly Language programming.
- Registers and memory management.
- Procedures and modular programming.
- DOS interrupts and system calls.
- File handling.
- Conditional jumps and loops.
- Basic encryption and decryption.
- Compilation and debugging.
- Git and GitHub version control.

## 👥 Project Information

**Project Name:** SecureVault – 8086 Assembly Password Manager

**Project Type:** Computer Organization and Assembly Language (COAL) Semester Project

**Repository:** [SecureVault on GitHub](https://github.com/malikumair106/SecureVault-)

**Team Size:** 4 Members

## 📝 Conclusion

SecureVault demonstrates the development of a password management application using 8086 Assembly Language. It combines authentication, password record management, file handling, modular programming, and basic encryption.

The project provides practical exposure to low-level software development and demonstrates how fundamental computer architecture and programming concepts can be applied to build a functional application.

---

\<p align="center">
&#x20; \*\*Developed as an academic COAL Semester Project\*\*
\</p>

