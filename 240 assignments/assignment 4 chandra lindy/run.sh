#Author: Garret Feng
#Title: BASH compile for C++


rm *.o
rm *.lis
rm *.out

#echo "compile driver.cpp using the g++ compiler standard 2017"

nasm -f elf64 -l _start.lis -o _start.o _start.asm
nasm -f elf64 -l degtorad.lis -o degtorad.o degtorad.asm
nasm -f elf64 -l scan.lis -o scan.o scan.asm
nasm -f elf64 -l cos.lis -o cos.o cos.asm
nasm -f elf64 -l ltoa.lis -o ltoa.o ltoa.asm
nasm -f elf64 -o atof.o -l atof.lis atof.asm
nasm -f elf64 -l print.lis -o print.o print.asm
nasm -f elf64 -l ftoa.lis -o ftoa.o ftoa.asm

#echo "Link object files using the gcc Linker standard 2017"
ld -o final.out _start.o degtorad.o scan.o cos.o ltoa.o print.o ftoa.o atof.o #-g

#echo "Run the driver Program:" 
./final.out

#echo "Script file has terminated."

rm *.o
rm *.lis
rm *.out
echo "Have a nice day. Bye."