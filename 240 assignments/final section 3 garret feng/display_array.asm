; Garret Feng
; CPSC 240-3
; Final Program Test
; gamerdynasty@csu.fullerton.edu

global display_array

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