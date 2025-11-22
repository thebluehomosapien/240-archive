 // Garret Feng
 // gamerdynasty@csu.fullerton.edu
 // October 12, 2022
 // Section 3
 // driver.cpp, manager.asm, run.sh, isfloat.cpp, get_data.asm, show_data.cpp, length.asm

 
#include<stdio.h>
using namespace std;

extern "C" void printArray(double array[], long amount);

void printArray(double array[], long amount){
	for (int i = 0; i < amount; ++i){
		printf("%1.10lf ", array[i]);
	}
	printf("\n\n");
}