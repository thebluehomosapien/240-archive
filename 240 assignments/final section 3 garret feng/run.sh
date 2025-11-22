#Author: Garret Feng
#Title: BASH compile for C++


rm *.o
rm *.lis
rm *.out

#echo "compile driver.cpp using the g++ compiler standard 2017"
#g++ -c -m64 -Wall -fno-pie -no-pie -o driver.o driver.cpp -std=c++17

#echo "Assemble asm files"
nasm -f elf64 -l supervisor.lis -o supervisor.o supervisor.asm
nasm -f elf64 -l display_array.lis -o display_array.o display_array.asm
nasm -f elf64 -l random_fill_array.lis -o random_fill_array.o random_fill_array.asm
nasm -f elf64 -l sum.lis -o sum.o sum.asm



#echo "Link object files using the gcc Linker standard 2017"
g++ -m64 -fno-pie -no-pie -o final.out driver.o display_array.o random_fill_array.o sum.o supervisor.o -std=c++17

# #echo "Link object files using the gcc Linker standard 2017"
# g++ -m64 -fno-pie -no-pie -o final.out driver.o isfloat.o show_data.o manager.o get_data.o length.o -std=c++17

#echo "Run the driver Program:" 
./final.out

#echo "Script file has terminated."

rm *.o
rm *.lis
rm *.out
echo "Have a good winter break"