//Timothy Vu
//timothy.vu@csu.fullerton.edu
//October 12, 2022
//Section M/W 2:00 - 4:00pm

#include <iostream>
#include <stdio.h>
using namespace std;

extern "C" char* manager();
int main(int argc, char *argv[])
{
    cout << "Welcome to Euclid Length authored by Timothy Vu" << endl;
    char* myManager;
    myManager = manager();

    cout << "Thank you for using this software, " << myManager << "." << endl;
    cout << "Bye." << endl;
    cout << "A zero was returned to the operating system." << endl;

}
