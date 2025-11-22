#!/bin/bash

#Program: Compare Floats
#Author: Timothy Vu

#Purpose: script file to run the program files together.
#Clear any previously compiled outputs
rm *.o
rm *.lis
rm *.out

#echo "compile driver.cpp using the g++ compiler standard 2017"
g++ -c -m64 -Wall -fno-pie -no-pie -o driver.o driver.cpp -std=c++17

g++ -c -m64 -Wall -fno-pie -no-pie -o isFloat.o isFloat.cpp -std=c++17

g++ -c -m64 -Wall -fno-pie -no-pie -o display_array.o display_array.cpp -std=c++17

#nasm -f elf64 -l isfloat.lis -o isfloat.o isfloat.asm

#echo "Assemble compare.asm"
nasm -f elf64 -l manager.lis -o manager.o manager.asm

nasm -f elf64 -l input_array.lis -o input_array.o input_array.asm

nasm -f elf64 -l sum.lis -o sum.o sum.asm

#echo "Link object files using the gcc Linker standard 2017"
g++ -m64 -fno-pie -no-pie -o final.out driver.o isFloat.o display_array.o manager.o input_array.o sum.o -std=c++17

#echo "Run the driver Program:"
./final.out

#echo "Script file has terminated."

rm *.o
rm *.lis
rm *.out
