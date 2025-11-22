; Garret Feng
; CPSC 240-3
; Final Program Test
; gamerdynasty@csu.fullerton.edu


extern printf
extern scanf
extern fgets
extern stdin
extern strchr
extern takeInput
extern printArray
extern doAddition

global supervisor

segment .bss

name resb 50
arrayinput resq 6

segment .data

dataprompt db "Please input the count of number of data items to be placed into the array with maximum 1 million: ", 10, 0
timeinput db "Please enter floating point numbers separated by ws to be stored in a array of size 6 cells.", 10, 0
fill_array_confirmation db "The array has been filled with non-deterministic random 64-bit float numbers.", 10, 0
value_output db "Here are the values in the array:", 10, 0
sum db "The arithmetic sum is ", 10, 0
mean db "The arithmetic mean is ", 10, 0
supervisor_output db "The supervisor will return the mean to the caller.", 10, 0

segment .text

supervisor:

push rbp                                          ;Backup rbp
mov  rbp,rsp                                      ;The base pointer now points to top of stack
push rdi                                          ;Backup rdi
push rsi                                          ;Backup rsi
push rdx                                          ;Backup rdx
push rcx                                          ;Backup rcx
push r8                                           ;Backup r8
push r9                                           ;Backup r9
push r10                                          ;Backup r10
push r11                                          ;Backup r11
push r12                                          ;Backup r12
push r13                                          ;Backup r13
push r14                                          ;Backup r14
push r15                                          ;Backup r15
push rbx                                          ;Backup rbx
pushf                                             ;Backup rflags

;print dataprompt
mov rax, 0
mov rdi, dataprompt
call printf

;print timeinput
mov rax, 0
mov rdi, timeinput
call printf

;print fill_array_confirmation
mov rax, 0
mov rdi, fill_array_confirmation
call printf

;call inputarray
mov rax, 0
mov rdi, arrayinput
mov rsi, 6
call takeInput

mov r15, rax

;print values in array
mov rax, 0
mov rdi, value_output
call printf

;display array
mov rax, 0
mov rdi, arrayinput
mov rsi, r15
call printArray

; ;Calculate length
; mov rax, 0
; mov rdi, arrayinput
; mov rsi, r15
; call doAddition
; movsd xmm15, xmm0

; ;print length
; mov rax, 1
; mov rdi, length
; movsd xmm0, xmm15
; call printf 


mov rax, name


popf                                    ;Restore rflags
pop rbx                                 ;Restore rbx
pop r15                                 ;Restore r15
pop r14                                 ;Restore r14
pop r13                                 ;Restore r13
pop r12                                 ;Restore r12
pop r11                                 ;Restore r11
pop r10                                 ;Restore r10
pop r9                                  ;Restore r9
pop r8                                  ;Restore r8
pop rcx                                 ;Restore rcx
pop rdx                                 ;Restore rdx
pop rsi                                 ;Restore rsi
pop rdi                                 ;Restore rdi
pop rbp                                 ;Restore rbp

ret
