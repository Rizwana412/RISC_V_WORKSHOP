#include <stdio.h>

int main()
{
    int i;
    int sum = 0;

    for (i = 1; i <= 9; i++)
    {
        sum = sum + i;
    }

    printf("Sum of numbers from 1 to 9 = %d\n", sum);

    return 0;
}
