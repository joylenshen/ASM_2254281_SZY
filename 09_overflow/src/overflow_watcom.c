/* overflow_watcom.c - Open Watcom version of hw9 C part.
   Equivalent to Turbo C version: install INT 4 handler, trigger INTO, report. */
#include <stdio.h>
#include <dos.h>

static volatile int overflow_flag = 0;

void __interrupt new_int4(void)
{
    overflow_flag = 1;
}

#pragma aux do_overflow = \
    "mov ax, 7fffh" \
    "add ax, 1" \
    "into"

void do_overflow(void);

int main(void)
{
    void (__interrupt *old_int4)(void);
    old_int4 = _dos_getvect(4);
    _dos_setvect(4, new_int4);
    do_overflow();
    _dos_setvect(4, old_int4);
    if (overflow_flag)
        printf("Overflow detected!\n");
    else
        printf("No overflow.\n");
    return 0;
}
