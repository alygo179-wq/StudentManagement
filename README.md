<h1 align="center">📚 Student Records Manager</h1>

<p align="center">
  A console-based application built entirely in <b>x86 Assembly</b> to track and manage student grades.<br>
  Demonstrating low-level memory management, arithmetic operations, and binary file handling<br>
  through a clean command-line interface.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Language-x86%20Assembly-blue?style=for-the-badge&logo=assemblyscript&logoColor=white" alt="Assembly">
  <img src="https://img.shields.io/badge/Assembler-MASM-red?style=for-the-badge" alt="MASM">
  <img src="https://img.shields.io/badge/Library-Irvine32-green?style=for-the-badge" alt="Irvine32">
  <img src="https://img.shields.io/badge/Mode-32--bit%20Protected-orange?style=for-the-badge" alt="32-bit">
</p>

---

## ✨ Key Features

| | Feature | Description |
|:--:|---|---|
| 🖥️ | **Interactive Dashboard** | Navigate a text-based menu to add new students, view all records, or calculate the class average. |
| 💾 | **Persistent Storage** | Automatically loads previous data on startup and saves new entries to `class_record.dat` before closing. |
| ⚡ | **Efficient Processing** | Uses parallel arrays and bitwise shifting to rapidly store and retrieve up to **50** student IDs and grades. |
| 🛡️ | **Built-in Safeguards** | Error handling prevents memory overflows and alerts you when the database is full or empty. |

---

## 🛠️ Built With

- **Language** — x86 Assembly (MASM)
- **Library** — Irvine32
- **Architecture** — 32-bit Protected Mode

---

## 🚀 Getting Started

```bash
# Assemble
ml /c /coff /Zi StudentRecords.asm

# Link
link /SUBSYSTEM:CONSOLE /DEBUG StudentRecords.obj irvine32.lib kernel32.lib user32.lib

# Run
StudentRecords.exe
```

> **Note:** Make sure the Irvine32 library is installed and its `Include` and `Lib` paths are set in your environment.

---

## 📂 Project Structure

```
.
├── StudentRecords.asm    # Main source file
├── class_record.dat      # Binary data store (auto-generated)
└── README.md
```
