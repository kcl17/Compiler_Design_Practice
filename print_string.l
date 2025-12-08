%{
/*
 * Lex Program: String Pattern Printer
 * Takes a string and prints it in descending pattern
 * Input: abcd
 * Output:
 *   abcd
 *   abc
 *   ab
 *   a
 */

#include <stdio.h>
#include <string.h>

/* Function to print string pattern */
void print_pattern(char *str) {
    int len = strlen(str);
    
    printf("\nOutput Pattern:\n");
    printf("---------------\n");
    
    /* Print string from full length down to 1 character */
    for (int i = len; i > 0; i--) {
        for (int j = 0; j < i; j++) {
            printf("%c", str[j]);
        }
        printf("\n");
    }
    
    printf("---------------\n");
}
%}

/* Options */
%option noyywrap

%%

[a-zA-Z]+   { print_pattern(yytext); }  /* Match any word and print pattern */
.           { /* Ignore other characters */ }
\n          { /* Ignore newlines */ }

%%

int main(int argc, char *argv[]) {
    
    if (argc > 1) {
        /* If command-line argument provided */
        printf("Input string: %s\n", argv[1]);
        print_pattern(argv[1]);
    } else {
        /* Interactive mode */
        printf("Enter a string (e.g., abcd): ");
        yylex();
    }
    
    return 0;
}