#Author: Garret Feng
#Title: BASH compile for C++


rm *.o
rm *.lis
rm *.out

#echo "compile driver.cpp using the g++ compiler standard 2017"

nasm -f elf64 -l _start.lis -o _start.o _start.asm
nasm -f elf64 -l strlen.lis -o strlen.o strlen.asm
nasm -f elf64 -l cosine.lis -o cosine.o cosine.asm
nasm -f elf64 -l itoa.lis -o itoa.o itoa.asm
nasm -f elf64 -o atof.o -l atof.lis atof.asm
nasm -f elf64 -l math.lis -o math.o math.asm
nasm -f elf64 -l ftoa.lis -o ftoa.o ftoa.asm

#echo "Link object files using the gcc Linker standard 2017"
ld -o final.out _start.o strlen.o cosine.o itoa.o math.o ftoa.o atof.o #-g

#echo "Run the driver Program:" 
./final.out

#echo "Script file has terminated."

rm *.o
rm *.lis
rm *.out
echo "Have a nice day. Bye."