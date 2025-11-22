//****************************************************************************************************************************
//Program name: "TO DO".  This a library function contained in a single file.  The function receives a null-terminated       *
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
//  Author name: Angel Villa
//  Author email: avillaaav@csu.fullerton
//
//Status
//  This software is not an application program, but rather it is a single function licensed for use by other applications.
//  This function can be embedded within both FOSS programs and in proprietary programs as permitted by the LGPL.
//
//Function information
//  Function name: TO DO
//  Programming language: X86 assembly in Intel syntax.
//  Date development began:  2022-Aug-28
//  Date version 1.0 finished: TO DO
//  Files of this function: TO DO
//  System requirements: an X86 platform with nasm installed o other compatible assembler.
//  Know issues: <now in testing phase>
//  Assembler used for testing: Nasm version 2.14.02
//
//
//Software design document:
// TO DO
//  An Execution flow chart accompanies this function.  That document will provide a better understanding of the
//  algorithm used in the isfloat function than a direct reading of the source code of the function.
//
//================================================== Begin source code ===========================================================

#include <stdio.h>
#include <stdint.h>
#include <time.h>
#include <sys/time.h>
#include <stdlib.h>
#include <iostream>

extern "C" double compare();

int main(int argc, char *argv[])
{
    printf("Welcome to Floating Points Numbers programmed by Leslie Silverman.\n"
           "Ms Silverman has been working for the Longstreet Software Company for the last two years.\n");
    double answer = compare();
    std::cout << "Answer that was returned to driver " << answer << std::endl;
    return 0;
}
