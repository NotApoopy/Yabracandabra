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
    mov rax,    [rsp]                ; normally at the start rsp is equal to arg 
    mov r15,    [rsp + 16]           ; rsp + 8 is the name of the file you assemble this into, i am not sure but i believe this is the first argument
    cmp rax, 2                       ; checks if rax has ~2 args idk
    jg _options                      ; jump if greater them, for jump if greater then or equal use jge
    cmp rax, 1                       ; checks if no args
    je .help                         ; jump if equal


    exit 0                      ; calls the exit macro

.help:

    push rax        ; pushes rax to the stack so we can save its value
    PRINT {"usage: ↓", 0x09, 0x0A} ; {} allow things like 0x0A in a print macro, cant say much else
    PRINT {"Yabracandabra", 0x20, 0x1b, "[32m", "[FILENAME]", 27, "[0m", 0x0A}
    PRINT {"Yabracandabra", 0x20, 0x1b, "[32m", "[FILENAME]", 27, "[0m",  " -o:", 0x20, 0x1b, "[32m", "[FILENAME]", 0x09}
    PRINT {27, "[0m", "outputs a compiled file", 0x0A}
    pop rax         ; idk if this matters it will exit anyway but we fetch rax again!!
    exit 0

_options:

    ; check for -o
    mov r8,     [rsp + 24] ; argv[3] this is in _out because when the program starts it has to expect argv[2] or it will show help msg, butt there is no message for argv[3] and that will collapse a tower so its in here, where the program knows there is argv[3]
    cmp word [r8], "-o"
    je .output_check

    ; check for --segfault

    mov rax, "--segfau"         ; the reason its --segfau and not --segfault is because rax can only handle 8 bytes
    cmp [r8], rax               ; cmp is very picky which is why --segfau is in rax
    jne .err                    ; if not valid say it aint valid

    cmp word [r8 + 8], "lt"     ; it has to be operated as a word btw, anyways you may be wondering "why is there a second cmp? why is there a is + 8" well its because cmp is picky as i said, AND + 8 means read 8 bytes ahead, so it only checks for lt and doesnt check for --segfault entirely, u can adapt this to other stuff in your own code
    jne .err

    cmp byte [r8 + 10], 0       ; what i said before on lt but now it just checks for null terminator, since its only argv[3] it wont effect argv[4] which is [rsp + 32]
    jne .err
    je .segfault


.err:
    PRINT {27, "[31m", "Yabracandabra: No such command", 27, "[0m"}
    exit 2


.output_check:
    cmp byte [r8 + 2], 0
    je .output             ; part 2 of checking da stuff, idk how i get argv[4] tho

; |>>>>>> CHECK FOR --SEGFAULT (required) <<<<<<|
.segfault_check:
    exit 128               ; placeholder code

; handle segfault
.segfault:
    jmp .causeg

; below is error handler for -o
.errout:
    PRINT {"Yabracandabra: EY YOU IDIOT YOU HAVE TO PUT IN THE FILENAME YA DINGLEBELL", 0x0A}
    exit 2
; above is error handler for -o



.output:
    mov r11,    [rsp + 32]
    cmp r11, 0
    je .errout
    cmp byte [r8 + 2], 0
    exit 0                 ; placeholder code

.causeg:
    nop