; // Garret Feng
; // gamerdynasty@csu.fullerton.edu
; // October 12, 2022
; // Section 3
; driver.cpp, manager.asm, run.sh, isfloat.cpp, get_data.asm, show_data.cpp, length.asm
global length

section .data
    array_length db 0.0,0

segment .bss

segment .text

length:

;Prolog ===== Insurance for any caller of this assembly module ========================================================
;Any future program calling this module that the data in the caller's GPRs will not be modified.
push rbp
mov  rbp,rsp
push rdi                                                    ;Backup rdi
push rsi                                                    ;Backup rsi
push rdx                                                    ;Backup rdx
push rcx                                                    ;Backup rcx
push r8                                                     ;Backup r8
push r9                                                     ;Backup r9
push r10                                                    ;Backup r10
push r11                                                    ;Backup r11
push r12                                                    ;Backup r12
push r13                                                    ;Backup r13
push r14                                                    ;Backup r14
push r15                                                    ;Backup r15
push rbx                                                    ;Backup rbx
pushf   


mov r15, rsi
mov r14, rdi
mov r13, 0
movsd xmm13, [length]

startLoop:
  cmp r13, r15  ;comparing increment with 6 (the size of array)
  jg endLoop
  movsd xmm14, [r13 + r14 * 8]
  mulsd xmm14, xmm13
  addsd xmm13, xmm14

  inc r13
  jmp startLoop


endLoop:
    sqrtsd xmm12, xmm13
    movsd xmm0, xmm12 ; returning sum to caller

;===== Restore original values to integer registers ===================================================================
popf                                                        ;Restore rflags
pop rbx                                                     ;Restore rbx
pop r15                                                     ;Restore r15
pop r14                                                     ;Restore r14
pop r13                                                     ;Restore r13
pop r12                                                     ;Restore r12
pop r11                                                     ;Restore r11
pop r10                                                     ;Restore r10
pop r9                                                      ;Restore r9
pop r8                                                      ;Restore r8
pop rcx                                                     ;Restore rcx
pop rdx                                                     ;Restore rdx
pop rsi                                                     ;Restore rsi
pop rdi                                                     ;Restore rdi
pop rbp                                                     ;Restore rbp

ret
