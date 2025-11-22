; // Garret Feng
; // gamerdynasty@csu.fullerton.edu
; // October 12, 2022
; // Section 3
;driver.cpp, manager.asm, run.sh, isfloat.cpp, get_data.asm, show_data.cpp, length.asm


extern printf
extern scanf
extern fgets
extern stdin
extern strchr
extern get_data
extern printArray
extern length

global manager


segment .bss

name resb 50
arrayinput resq 7 ;array input

segment .data

input_prompt_name db "Please enter your name: ", 10, 0 ; 10 is ASCII for newline, and 0 is null-terminator
prompt_instruct db "Please enter floating point numbers separated by ws to be stored in a array of size 6 cells.", 10, 0
prompt_finish db "After the last input press <enter> followed by <control+d>.", 10, 0
input_stored db "These numbers are stored in the array", 10, 0
output_length db "The length of the array is %lf", 10, 0
tragic db "Happy birthday Chris!", 10, 0

segment .text

manager:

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


mov rax, 0 
mov rdi, input_prompt_name
call printf


mov rax, 0 
mov rdi, name
mov rsi, 50
mov rdx, [stdin]
call fgets



mov rax, 0
mov rdi, name
mov rsi, 10
call strchr
mov byte [rax], 0

push qword 0
mov rax, 0
mov rdi, prompt_instruct
call printf
pop rax

push qword 0
mov rax, 0
mov rdi, prompt_finish
call printf
pop rax


; push qword 0
; mov rax, 0
; mov rdi, arrayinput
; mov rsi, 7
; call get_data
; mov r15, rax
; pop rax

push qword 0
mov rax, 0
mov rdi, prompt_finish
call printf
pop rax

push qword 0
mov rax, 0
mov rdi, tragic
call printf
pop rax


; mov rax, 0
; mov rdi, arrayinput
; mov rsi, r15
; call length
; movsd xmm15, xmm0


; mov rax, 1
; mov rdi, length
; movsd xmm0, xmm15
; call printf 


mov rax, name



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
