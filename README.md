# fasm-elf64-int2str

Small 64-bit ELF program (FASM) that converts a 32-bit integer in the data section to an ASCII decimal string and writes it to stdout.

## Prerequisites

- fasm (Flat Assembler). On Linux you can install from your package manager or build from source. On Windows download `fasm.exe`.
- A Linux environment (native or WSL) to run the produced ELF64 binary.

## Build and run (Linux / WSL)

1. Assemble:

```bash
fasm entry.asm entry
```

2. Make executable (if needed) and run:

```bash
chmod +x entry
./entry
```

## Build and run (Windows with fasm.exe)

1. Assemble with `fasm.exe` (from Command Prompt or PowerShell):

```powershell
fasm.exe entry.asm entry
```

2. The produced `entry` is an ELF64 binary (Linux). To run it, use WSL or a Linux VM:

```powershell
wsl ./entry
```

## Modify the input value

The integer to convert is defined in `entry.asm` in the data section as:

```asm
number db 20
```

Edit that value (or change the data definition) before assembling to test other numbers.

## Notes

- The program expects a small positive integer (fits in 32 bits).
