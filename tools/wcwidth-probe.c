#include <stdio.h>
int mk_wcwidth(unsigned int);
int main(){unsigned int c[]={0x41,0xE9,0x6F22,0x30C6,0x1F600,0x1F44D,0x1F680,0x1F9D1,0x2615,0x231A};const char*n[]={"A","e-acute","CJK 漢","Katakana テ","U+1F600 😀","U+1F44D 👍","U+1F680 🚀","U+1F9D1 🧑","U+2615 ☕","U+231A ⌚"};
for(int i=0;i<10;i++)printf("%-14s U+%05X mk_wcwidth=%d\n",n[i],c[i],mk_wcwidth(c[i]));}
