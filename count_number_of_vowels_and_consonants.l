%{
/*
 * Lex Program: Vowel and Consonant Counter
 * Counts vowels and consonants in input string
 */

#include <stdio.h>

/* Global counters */
int vowel_count = 0;
int consonant_count = 0;
%}

/* Options for better compatibility */
%option noyywrap

%%

[aeiouAEIOU]        { vowel_count++; }      /* Match vowels (case-insensitive) */
[a-zA-Z]            { consonant_count++; }  /* Match consonants */
[ \t\n]             { /* Ignore whitespace */ }
.                   { /* Ignore other characters */ }

%%

int main(int argc, char *argv[]) {
    FILE *file;
    
    /* Check if filename is provided */
    if (argc > 1) {
        file = fopen(argv[1], "r");
        if (!file) {
            fprintf(stderr, "Error: Cannot open file '%s'\n", argv[1]);
            return 1;
        }
        yyin = file;
    } else {
        printf("Enter text (Press Ctrl+D on Linux/Mac or Ctrl+Z on Windows to end):\n");
        yyin = stdin;
    }
    
    /* Process the input */
    yylex();
    
    /* Close file if it was opened */
    if (argc > 1) {
        fclose(file);
    }
    
    /* Display results */
    printf("\n--- Statistics ---\n");
    printf("Total Vowels: %d\n", vowel_count);
    printf("Total Consonants: %d\n", consonant_count);
    printf("Total Alphabets: %d\n", vowel_count + consonant_count);
    
    return 0;
}