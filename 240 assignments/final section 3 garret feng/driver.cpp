// Garret Feng
// CPSC 240-3
// Final Program Test
// gamerdynasty@csu.fullerton.edu

//****************************************************************************************************************************
//Program name: "240-3 Final".  This a library function contained in a single file.  The function receives a null-terminated       *
//array of char and either verifies that the array can be converted to a 64-bit float or denies that such a conversion is    *
//possible.                                                                        *
//                                                                                                                           *
//This program is free software: you can redistribute it and/or modify it under the terms of the GNU Lesser General Public   *
//License version 3 as published by the Free Software Foundation.  This program is distributed in the hope that it will be   *
//useful, but WITHOUT ANY WARRANTY// without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.*
//See the GNU Lesser General Public License for more details. A copy of the GNU General Public License v3 is available here: *
//<https://www.gnu.org/licenses/>.                            *
//****************************************************************************************************************************
//========1=========2=========3=========4=========5=========6=========7=========8=========9=========0=========1=========2=========3
//Author information
//  Author name: Garret Feng
//  Author email: gamerdynasty@csu.fullerton.edu
//
//Status
//  This software is not an application program, but rather it is a single function licensed for use by other applications.
//  This function can be embedded within both FOSS programs and in proprietary programs as permitted by the LGPL.
//
//Function information
//  Function name: driver.cpp
//  Programming language: X86 assembly in Intel syntax.
//  Date development began:  2022-Dec-12
//  Date version 1.0 finished: 2022-Dec-12
//  Files of this function: driver.cpp, run.sh, supervisor.asm, random_fill_array.asm, display_array.asm, output_array.asm, sum.asm
//  System requirements: an X86 platform with nasm installed o other compatible assembler.
//  Know issues: <now in testing phase>
//  Assembler used for testing: Nasm version 2.14.02
//
//
//================================================== Begin source code ===========================================================

#include <stdio.h>
#include <stdint.h>
#include <time.h>
#include <sys/time.h>
#include <stdlib.h>
#include <iostream>

extern "C" double supervisor();

int supervisor(int argc, char *argv[])
{
    printf("Welcome to Arithmetic Mean by Garret Feng\n"
           "This program will compute the arithmetic mean of your numbers.\n");
    double answer = supervisor();
    std::cout << "The main function received this number " << answer << "and will keep it for a while." << std::endl;
    std::cout << "Enjoy your winter break" << std::endl;
    return 0;
}
