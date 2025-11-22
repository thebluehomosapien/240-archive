// Garret Feng
// gamerdynasty@csu.fullerton.edu
// October 12, 2022
// Section 3
// driver.cpp, manager.asm, run.sh, isfloat.cpp, get_data.asm, show_data.cpp, length.asm



#include <stdio.h>
#include <iostream>
using namespace std;

extern "C" char* manager();

int main(int argc, char *argv[])
{
    printf("Welcome to Euclid Length authored by Garret Feng.\n");
    char* answer = manager();
    cout << "Thank you for using this software, " << answer << endl;
    cout << "Bye. " << endl;
    cout << "A zero was returned to the operating system." << endl;
    return 0;
}
