format elf64 executable 3
entry _entry

segment readable executable
    _entry:
        ; Load the integer value to convert (assumes a 32-bit integer)
        mov eax, [number]

        ; Point EDI to the last byte of the buffer (buffer has 10 bytes)
        mov edi, buffer + 9

        ; Place a newline after the last digit (at address edi+1)
        mov byte [edi + 1], 10

    .convert:
        ; Clear EDX before DIV (EDX:EAX is used as dividend)
        xor edx, edx
        ; Divisor = 10 to extract decimal digits
        mov ecx, 10
        ; Divide: quotient -> EAX, remainder -> EDX
        div ecx
        ; Convert remainder to ASCII
        add dl, '0'
        ; Store digit in buffer (building string backwards)
        mov [edi], dl
        ; Move left to next position
        dec edi
        ; Continue if quotient != 0
        test eax, eax
        jnz .convert

        ; Adjust pointer to the first digit (we moved one too far)
        inc edi

        ; Set RDX to address just past the end of buffer and compute length
        mov rdx, buffer + 10
        sub rdx, rdi

        ; Syscall: write(fd=1, buf=RSI, count=RDX)
        mov rax, 1      ; sys_write
        mov rdi, 1      ; stdout
        mov rsi, rdi    ; RSI expected to point to buffer start (keeps original register usage)
        syscall

        ; Exit with status 0
        mov rax, 60
        xor rdi, rdi
        syscall

segment readable writable
    number db 20
    buffer rb 10
