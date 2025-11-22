# ; // Garret Feng
# ; // gamerdynasty@csu.fullerton.edu
# ; // October 12, 2022
# ; // Section 3
#driver.cpp, manager.asm, run.sh, isfloat.cpp, get_data.asm, show_data.cpp, length.asm
rm *.o
rm *.lis
rm *.out

#echo "compile driver.cpp using the g++ compiler standard 2017"
g++ -c -m64 -Wall -fno-pie -no-pie -o driver.o driver.cpp -std=c++17

g++ -c -m64 -Wall -fno-pie -no-pie -o isfloat.o isfloat.cpp -std=c++17

g++ -c -m64 -Wall -fno-pie -no-pie -o show_data.o show_data.cpp -std=c++17

#nasm -f elf64 -l isfloat.lis -o isfloat.o isfloat.asm

#echo "Assemble compare.asm"
nasm -f elf64 -l manager.lis -o manager.o manager.asm

nasm -f elf64 -l get_data.lis -o get_data.o get_data.asm

nasm -f elf64 -l length.lis -o length.o length.asm

#echo "Link object files using the gcc Linker standard 2017"
g++ -m64 -fno-pie -no-pie -o final.out driver.o isfloat.o show_data.o manager.o get_data.o length.o -std=c++17

#echo "Run the driver Program:"
./final.out

#echo "Script file has terminated."

rm *.o
rm *.lis
rm *.out
