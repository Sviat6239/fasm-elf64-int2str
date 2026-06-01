format elf64 executable 3
entry _entry

segment readable executable
    _entry:

        mov eax, [number]
        mov edi, buffer + 9
        mov byte [edi + 1], 10
    .convert:
        xor edx, edx
        mov ecx, 10
        div ecx
        add dl, '0'
        mov [edi], dl
        dec edi
        test eax, eax
        jnz .convert

        inc edi
        moc rdx, buffer + 10
        sub rdx, rdi

        mov rax, 1
        mov rdi, 1
        mov rsi, rdi
        syscall

        mov rax, 60
        xor rdi, rdi
        syscall

segment readable writable
    number db 20
    buffer rb 10
