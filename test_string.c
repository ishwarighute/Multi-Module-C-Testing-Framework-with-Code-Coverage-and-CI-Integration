#include <stdio.h>
#include "string_utils.h"

void test_length()
{
    printf("Testing String Length: ");

    if (string_length("Hello") == 5)
        printf("PASS\n");
    else
        printf("FAIL\n");
}

void test_vowels()
{
    printf("Testing Vowel Count: ");

    if (count_vowels("hello") == 2)
        printf("PASS\n");
    else
        printf("FAIL\n");
}

void test_palindrome()
{
    printf("Testing Palindrome: ");

    if (is_palindrome("madam") == 1)
        printf("PASS\n");
    else
        printf("FAIL\n");
}

int main()
{
    test_length();
    test_vowels();
    test_palindrome();

    return 0;
}