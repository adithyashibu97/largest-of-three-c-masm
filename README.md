# Largest of Three Numbers - C Input + MASM Check

- `main.c`      - reads three integers in C, passes them to MASM, prints the returned result
- `largest.asm` - MASM routine `largest3` that compares the three values (32-bit, cdecl, result in EAX)

## Build (Visual Studio, x86)
Open **x86 Native Tools Command Prompt for VS** in this folder:

```
ml /c /coff largest.asm
cl main.c largest.obj
main.exe
```

## Sample run
```
Enter three numbers: 5 9 3
Largest number (found in MASM) = 9
```

## Notes
- Must be built as 32-bit (use the x86 prompt, not x64).
- `jge` is for signed numbers; use `jae` for unsigned.
