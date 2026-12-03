%macro exit 1 ; an exit macro, you should use macros :)
    mov rax, 60 ; sys_exit
    mov rdi, %1 ; gets first argument, uses it as exit code
    syscall     ; very argument driven code
%endmacro

%macro PRINT 1 ; a print macro
section .data  ; goes to section .data
    %%msg db %1 ; %% means its a local "variable..?"
    %%msglen equ $-%%msg ; gets len
section .text ; goes to .text for the code of the macro
    mov rax, 1
    mov rdi, 1
    mov rsi, %%msg 
    mov rdx, %%msglen
    syscall
%endmacro