; // Garret Feng
; // gamerdynasty@csu.fullerton.edu
; // October 12, 2022
; // Section 3
; driver.cpp, manager.asm, run.sh, isfloat.cpp, get_data.asm, show_data.cpp, length.asm


extern scanf
extern printf
extern isFloat			
extern atof				
extern printArray
global get_data

segment .data
output_integer_format db "%ld", 10, 0
output_integer_string db "%s", 0
array_overload db "You have reached the maximum elements in the array.", 10, 0
input_invalid db "One or more numbers were invalid and were omitted from the array.", 10, 0

segment .bss

segment .text


get_data:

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

mov r14, rdi
mov r13, rsi
mov r12, 0

startLoop:

push qword 0
mov rdi, output_integer_string
mov rsi, rsp
call scanf
pop rax

checkInvalid:

cdqe
cmp rax, -1
je ctrlD


mov rdi, rsp
call isFloat
cmp rax, 0
je floatInvalid

push qword 0
mov qword rax, 0
mov rdi, rsp
call atof
pop rax
movsd xmm15, xmm0
pop r8

movsd [r14 + r11 * 8], xmm15
inc r12

cmp r12, r13
je array_overload

jmp startLoop

floatInvalid:

push qword 0
mov rax, 0
mov rdi, output_integer_string
mov rsi, input_invalid
call printf
pop rax
jmp startLoop

overload:

	;Tells user they put too much elements in array
	mov rax, 0
	mov rdi, output_integer_string
	mov rsi, array_overload
	push qword -999
	call printf
	jmp terminateProgram

ctrlD:

	;Tells user that control + D is pressed
	; mov rax, 0
	; mov rdi, stringOutputFormat
	; mov rsi, controlDPressed
	; call printf
	jmp terminateProgram

terminateProgram:

	mov qword rax, r12			;Backing up r12 into rax to be returned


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
