#include <stdio.h>
#include "math_utils.h"

void test_add()
{
    printf("Testing Addition: ");

    if (add(10, 5) == 15)
        printf("PASS\n");
    else
        printf("FAIL\n");
}

void test_subtract()
{
    printf("Testing Subtraction: ");

    if (subtract(10, 5) == 5)
        printf("PASS\n");
    else
        printf("FAIL\n");
}

void test_multiply()
{
    printf("Testing Multiplication: ");

    if (multiply(10, 5) == 50)
        printf("PASS\n");
    else
        printf("FAIL\n");
}

void test_divide()
{
    int result;

    printf("Testing Division: ");

    if (divide(10, 2, &result) && result == 5)
        printf("PASS\n");
    else
        printf("FAIL\n");
}

int main()
{
    test_add();
    test_subtract();
    test_multiply();
    test_divide();

    return 0;
}