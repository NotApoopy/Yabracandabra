; i reccomend you get a syntax highlighting extension or a extension and then the highlight extension,
; i have a great syntax highlighting setup thanks to the highlight extension and Universal assembly syntax highlighting
; tho you must configure it yourself :(
; and it would be unpractical to copy && paste in this file
; so its in a txt
; if your syntax highlighting is absolute ☭☭☭☭ this is for you


BITS 64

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

section .data
    ext db "ybcr", 0 ; the extension needed
    err db 0x1b, "[2J]", "WRONG EXTENSION DINGLEBELL", 0 ; the error msg
    errlen equ $-err
    nwl db 0x0A ; newline character, might not required might be i havent written the full code at the time of this comment but seems cooler
    tab db 0x09 ; tab character, yknow it
    


section .text
    global _start

_start:
    mov rax, [rsp]              ; normally at the start rsp is equal to arg 
    mov r15, [rsp + 16]         ; rsp + 8 is the name of the file you assemble this into, i am not sure but i believe this is the first argument

    cmp rax, 1                  ; checks if rax has ~2 args idk
    jg .what                    ; jump if greater them, for jump if greater then or equal use jge
    cmp rax, 1                  ; checks if no args
    je .help                    ; jump if equal


    exit 0                      ; calls the exit macro

.help:

    push rax        ; pushes rax to the stack so we can save its value
    PRINT {"usage: ↓", 0x0A} ; {} allow things like 0x0A in a print macro, cant say much else
    PRINT {"Yabracandabra", 0x20, 0x1b, "[32m", "[FILENAME]"}
    pop rax         ; idk if this matters it will exit anyway but we fetch rax again!!
    exit 0

.what:
    push rax        ; pushes rax to the stack so we can save its value
    PRINT "SIR TOO MANY ARGUMENTS PLEASE SLOW DOWN wow the regex.."
    pop rax         ; idk if this matters it will exit anyway but we fetch rax again!!
    exit 0
    