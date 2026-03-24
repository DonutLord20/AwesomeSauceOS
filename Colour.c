#include "Colour.h"


void Fill_Screen(unsigned char* buffer, char col)
{
    for (int Y =  0; Y < 200; Y++)
    {
        for (int X = 0; X < 320; X++)
        {
           buffer[(Y * 320) + X] = col;
        }
    }
}