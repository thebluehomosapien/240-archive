;Timothy Vu
;timothy.vu@csu.fullerton.edu
;October 12, 2022
;Section M/W 2:00 - 4:00pm

extern printf
extern scanf
extern fgets
extern stdin
extern strchr
extern takeInput
extern printArray
extern doAddition

global manager

segment .bss

name resb 50
arrayinput resq 6

segment .data

nameprompt db "Please enter your name: ", 10, 0
inputprompt db "Please enter floating point numbers separated by ws to be stored in a array of size 6 cells.", 10, 0
lastinputprompt db "After the last input press <enter> followed by <control+d>.", 10, 0
stored db "These numbers are stored in the array", 10, 0
length db "The length of the array is %lf", 10, 0

segment .text

manager:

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

;print nameprompt
mov rax, 0
mov rdi, nameprompt
call printf

;fgets name
mov rax, 0
mov rdi, name
mov rsi, 50
mov rdx, [stdin]
call fgets

;remove enter key
mov rax, 0
mov rdi, name
mov rsi, 10
call strchr
mov byte [rax], 0

;print inputprompt
mov rax, 0
mov rdi, inputprompt
call printf

;print lastinputprompt
mov rax, 0
mov rdi, lastinputprompt
call printf

;call inputarray
mov rax, 0
mov rdi, arrayinput
mov rsi, 6
call takeInput

mov r15, rax

;print stored array
mov rax, 0
mov rdi, stored
call printf

;display array
mov rax, 0
mov rdi, arrayinput
mov rsi, r15
call printArray

;Calculate length
mov rax, 0
mov rdi, arrayinput
mov rsi, r15
call doAddition
movsd xmm15, xmm0

;print length
mov rax, 1
mov rdi, length
movsd xmm0, xmm15
call printf 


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
