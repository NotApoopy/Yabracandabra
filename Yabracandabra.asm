; i reccomend you get a syntax highlighting extension or a extension and then the highlight extension,
; i have a great syntax highlighting setup thanks to the highlight extension and Universal assembly syntax highlighting
; tho you must configure it yourself :(
; and it would be unpractical to copy && paste in this file
; so its in a txt
; if your syntax highlighting is absolute ☭☭☭☭ this is for you


BITS 64
%include "./macros.asm"


section .data
    ext db "ybcr", 0 ; the extension needed
    err db "WRONG EXTENSION DINGLEBELL", 10 ; the error msg
    errlen equ $-err
    nwl db 0x0A ; newline character, might not required might be i havent written the full code at the time of this comment but seems cooler
    tab db 0x09 ; tab character, yknow itd
    


section .text
    global _start

_start:
    mov rax,    [rsp]              ; normally at the start rsp is equal to arg 
    mov r15,    [rsp + 16]         ; rsp + 8 is the name of the file you assemble this into, i am not sure but i believe this is the first argument
    cmp rax, 1                  ; checks if rax has ~2 args idk
    jg _out                     ; jump if greater them, for jump if greater then or equal use jge
    cmp rax, 1                  ; checks if no args
    je .help                    ; jump if equal


    exit 0                      ; calls the exit macro

.help:

    push rax        ; pushes rax to the stack so we can save its value
    PRINT {"usage: ↓", 0x0A} ; {} allow things like 0x0A in a print macro, cant say much else
    PRINT {"Yabracandabra", 0x20, 0x1b, "[32m", "[FILENAME]"}
    pop rax         ; idk if this matters it will exit anyway but we fetch rax again!!
    exit 0

_out:
    mov r8,     [rsp + 24] ; argv[3] this is in _out because when the program starts it has to expect argv[2] or it will show help msg, butt there is no message for argv[3] and that will collapse a tower so its in here, where the program knows there is argv[3]
    cmp word [r8], "-o"
    je .part2              ; part 2 of checking da stuff, idk how i get argv[4] tho
.err:
    PRINT {"EY YOU IDIOT YOU HAVE TO PUT IN THE FILENAME YA DINGLEBELL"}
    exit 0
.part2:
    mov r11,    [rsp + 32]
    cmp r11, 0
    je .err
    exit 0                 ; placeholder code
