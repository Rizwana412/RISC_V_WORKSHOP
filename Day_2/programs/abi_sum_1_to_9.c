#include <stdio.h>

int sum_numbers(int n)
{
    int sum = 0;

    for (int i = 1; i <= n; i++)
    {
        sum += i;
    }

    return sum;
}

int main()
{
    int result = sum_numbers(9);

    printf("RISC-V ABI Demonstration\n");
    printf("Sum of numbers from 1 to 9 = %d\n", result);

    return 0;
}
