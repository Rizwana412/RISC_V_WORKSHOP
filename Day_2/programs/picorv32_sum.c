#define RESULT_ADDR (*(volatile unsigned int *)0x10000000)

int main(void)
{
    unsigned int sum = 0;

    for (unsigned int i = 1; i <= 9; i++)
    {
        sum += i;
    }

    RESULT_ADDR = sum;

    while (1)
    {
    }

    return 0;
}
