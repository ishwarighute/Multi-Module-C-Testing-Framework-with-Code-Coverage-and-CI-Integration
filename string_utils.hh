#include "string_utils.h"
#include <string.h>
#include <ctype.h>

int string_length(const char *str)
{
    return strlen(str);
}

int count_vowels(const char *str)
{
    int count = 0;

    while (*str)
    {
        char ch = tolower((unsigned char)*str);

        if (ch == 'a' || ch == 'e' || ch == 'i' ||
            ch == 'o' || ch == 'u')
        {
            count++;
        }

        str++;
    }

    return count;
}

int is_palindrome(const char *str)
{
    int left = 0;
    int right = strlen(str) - 1;

    while (left < right)
    {
        if (str[left] != str[right])
        {
            return 0;
        }

        left++;
        right--;
    }

    return 1;
}