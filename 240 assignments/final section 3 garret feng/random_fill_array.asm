; Garret Feng
; CPSC 240-3
; Final Program Test
; gamerdynasty@csu.fullerton.edu

global random_fill_array

segment .data
    ; empty 

segment .bss
    ; empty

segment .text
random_fill_array:
    ; GPR backup
    push rbp
    mov rbp, rsp
    push rax
    push rbx
    push rcx
    push rdx
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    push r12
    push r13
    push r14
    push r15
    pushf

    ; Move arguments to safer place
    mov r14, rdi    ; Pointer to array to fill
    mov r15, rsi    ; Amount of random numbers desired

    mov r8, 0   ; Index counter
    appendInt:

        mov rax, 0  ; Clear rax for next instruction
        rdrand rax  ; Get a random number. It'll be in rax

        ; Check if this random number is a nan float. If so, try again!
        mov rbx, rax
        mov rcx, 0x7ff0000000000000     ; isolate 11 relevant bits
        add rbx, rcx
        shr rbx, 52                     ; now all isolated bits are at the right
        cmp rbx, 2047                   ; compare isolated bits to 0b111111111, if it's equal, this is a nan float
        je appendInt
    
        mov qword [r14 + 8 * r8], rax  ; Store random number in array
        inc r8                              ; Increment index counter
        cmp qword r8, qword r15             ; See if we're done
        jl appendInt

    ; GPR restoration besides rax
    popf    
    pop r15 
    pop r14 
    pop r13 
    pop r12 
    pop r11 
    pop r10 
    pop r9  
    pop r8  
    pop rdi 
    pop rsi 
    pop rdx 
    pop rcx 
    pop rbx 
    pop rax
    pop rbp 

    ret

; To check divisibility by 16: divide and check remainder
mov rax, r15    ; We will be dividing r15
mov r8, 16      ; 16 will be the divisor
idiv r8         ; After this, rdx holds remainder

; If remainder is 0, push r15 onto stack
mov r9, 0           ; For comparison
cmp rdx, r9
jne ifNotDivBy16    ; If r15 is not divisible by 16, just inc the counter
ifDivBy16:
    push r15
    jmp end
ifNotDivBy16:
    inc rcx
end:
