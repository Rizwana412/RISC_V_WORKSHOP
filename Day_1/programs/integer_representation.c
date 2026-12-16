#include <stdio.h>
#include <stdint.h>

int main()
{
    int32_t positive = 45;
    int32_t negative = -45;

    printf("Positive decimal: %d\n", positive);
    printf("Positive hexadecimal: 0x%X\n", (uint32_t)positive);
    printf("Positive binary: ");

    for (int i = 31; i >= 0; i--)
        printf("%d", ((uint32_t)positive >> i) & 1);

    printf("\nNegative decimal: %d\n", negative);
    printf("Negative hexadecimal: 0x%X\n", (uint32_t)negative);
    printf("Negative binary: ");

    for (int i = 31; i >= 0; i--)
        printf("%d", ((uint32_t)negative >> i) & 1);

    printf("\n");
    return 0;
}
