// Garret Feng
// gamerdynasty@csu.fullerton.edu
// October 12, 2022
// Section 3
// driver.cpp, manager.asm, run.sh, isfloat.cpp, get_data.asm, show_data.cpp, length.asm

#include <iostream>

extern "C" bool isFloat(char [ ]);

bool isFloat(char w[ ])
{   bool result = true;
    bool onepoint = false;
    int start = 0;
    if (w[0] == '-' || w[0] == '+') start = 1;
    unsigned long int k = start;
    while (!(w[k] == '\0') && result )
    {    if (w[k] == '.' && !onepoint)
               onepoint = true;
         else
               result = result && isdigit(w[k]) ;
         k++;
     }
     return result && onepoint;
}