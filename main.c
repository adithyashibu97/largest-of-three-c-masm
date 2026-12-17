#include <stdio.h>

/* Comparison is done entirely in largest.asm (MASM, 32-bit, cdecl) */
extern int largest3(int a, int b, int c);

int main(void)
{
    int a, b, c, result;

    /* Input is taken in C */
    printf("Enter three numbers: ");
    if (scanf("%d %d %d", &a, &b, &c) != 3) {
        printf("Invalid input.\n");
        return 1;
    }

    /* Values are passed to MASM, which checks them and returns the largest */
    result = largest3(a, b, c);

    /* Output is printed in C */
    printf("Largest number (found in MASM) = %d\n", result);
    return 0;
}
