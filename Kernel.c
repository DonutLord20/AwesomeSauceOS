 #include "Colour.h"
 #include <stdbool.h>
 unsigned char* VRAM = (volatile unsigned char*)0xA0000;


void kernel_main()
{
    
    Fill_Screen(VRAM,0x06);
  
    while (true) {}

}