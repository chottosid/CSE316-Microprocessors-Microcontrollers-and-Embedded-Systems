# Microprocessor

Coursework and practice code for microprocessor and embedded-systems tasks. The folder is mostly 8086 assembly written for DOS interrupt based I/O, with one AVR/PlatformIO project used for sensor and LCD work.

## Contents

- `Offline 1/` contains basic 8086 programs for character classification and comparison.
- `Offline 2/` contains number-handling routines, including decimal input parsing, repeated arithmetic, and digit-sum calculation.
- `Online/`, `Test/`, and `LABQUIZPRAC/` keep quiz and lab-practice assembly solutions.
- `Proteus/atmegatest/` is a PlatformIO AVR project. It reads an MPU-6050 over I2C, uses UART for debugging/communication, and drives an LCD through the configured AVR ports.
- `ASM test/` contains an experimental assembler for a small custom instruction set. It maps registers/opcodes, resolves labels in two passes, and writes binary and hexadecimal machine-code output.

## How to Run

For the 8086 assembly files, use an emulator/toolchain that supports MASM/TASM style syntax and DOS `INT 21H` services.

For the AVR project:

```bash
cd "Proteus/atmegatest"
pio run
```

For the custom assembler experiment:

```bash
cd "ASM test"
g++ assembler.cpp -o assembler
./assembler
```

The assembler reads `assembly_code.txt` and generates `machine_code.bin` and `machine_code.hex`.

## Notes

Generated executables, machine-code outputs, crash logs, and local simulator/workspace files are ignored. Source files and input examples are kept.
