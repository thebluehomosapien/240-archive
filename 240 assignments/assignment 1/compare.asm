;****************************************************************************************************************************
;Program name: "TO DO".  This a library function contained in a single file.  The function receives a null-terminated       *
;array of char and either verifies that the array can be converted to a 64-bit float or denies that such a conversion is    *
;possible.                                                                        *
;                                                                                                                           *
;This program is free software: you can redistribute it and/or modify it under the terms of the GNU Lesser General Public   *
;License version 3 as published by the Free Software Foundation.  This program is distributed in the hope that it will be   *
;useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.*
;See the GNU Lesser General Public License for more details. A copy of the GNU General Public License v3 is available here: *
;<https:;www.gnu.org/licenses/>.                            *
;****************************************************************************************************************************
;========1=========2=========3=========4=========5=========6=========7=========8=========9=========0=========1=========2=========3
;Author information
;  Author name: Angel Villa
;  Author email: avillaaav@csu.fullerton
;
;Status
;  This software is not an application program, but rather it is a single function licensed for use by other applications.
;  This function can be embedded within both FOSS programs and in proprietary programs as permitted by the LGPL.

;Function information
;  Function name: TO DO
;  Programming language: X86 assembly in Intel syntax.
;  Date development began:  2022-Aug-28
;  Date version 1.0 finished: TO DO
;  Files of this function: TO DO
;  System requirements: an X86 platform with nasm installed o other compatible assembler.
;  Know issues: <now in testing phase>
;  Assembler used for testing: Nasm version 2.14.02
;
;
;Software design document:
; TO DO
;  An Execution flow chart accompanies this function.  That document will provide a better understanding of the
;  algorithm used in the isfloat function than a direct reading of the source code of the function.
;
;================================================== Begin source code ===========================================================

;****************************************************************************************************************************
;Program name: "Rectangle".  This program takes in the user input of height and width in float and calculates perimeter and average side length. Copyright (C) 2021 Johnson Tong.                                                                           *
;                                                                                                                           *
;This file is part of the software program "Rectangle".                                                                   *
;Rectangle is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License   *
;version 3 as published by the Free Software Foundation.                                                                    *
;Rectangle is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied          *
;warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more details.     *
;A copy of the GNU General Public License v3 is available here:  <https:;www.gnu.org/licenses/>.                            *
;****************************************************************************************************************************

extern printf
extern scanf
extern isFloat
extern atof

global compare

segment .data
input_prompt db "Please enter two float numbers separated by white space. Press enter after the second input.", 10, 0 ; 10 is ASCII for newline, and 0 is null-terminator

two_string_format db "%s%s, 0"
segment .bss

segment .text


compare:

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
pushf                                                       ;Backup rflags


mov rax, 0                  ; how many xmm registers we are using for a function call
mov rdi, input_prompt
call printf

; scanf
sub rsp, 2048               ; 2048 because the user is entering 2 floats, and each one is 1024,
                            ; subtracting is growing the stack so the large number is moving towards zero (ex. stack is 100000)
mov rax, 0
mov rdi, two_string_format  ; poppin two_string_format to rdi
mov rsi, rsp                ; popping top of stack to rsp

mov rdx, rsp                ; rdx we can store inputs, so second rdx and storing it in 1024 location
add rdx, 1024               ; then adding 1024 to the rdx to store in a diff location
call scanf                  ;
add rsp, 2048

mov rax, 0
mov rdi, rsp
call isFloat                ; this goes to rax, if it's a float, convert to a float
cmp rax, 0
je BadMessage

                            ; after we compare to rax, 0, if it makes it here then it is a float, convert to float

mov rdi, rsp
call atof
movsd xmm15, xmm0           ; floats when they return they go to xmm0

jmp end

; do we want to print the badmessage if it IS a float, currently it will bc it's right below this code, we need a jump statement

BadMessage:
;print "bad" we have a print statement above so i just integrate this into a print

end:

; TO DO AFTER SI, HANDLE THE SECOND FLOAT AND COMPARE XMM REGISTERS BC WE NEED TO GET THE LARGER NUMBER.
; we will use ucomisd instead of cmp for the xmm registers, and that will give us the answer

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
