%{
/*
 * Lex Program: Caesar Cipher (Shift 3)
 * Encrypts text by shifting each letter 3 positions forward
 * a->d, b->e, ..., x->a, y->b, z->c
 */

#include <stdio.h>

/* Function to shift character by 3 positions */
char shift_char(char c) {
    if (c >= 'a' && c <= 'z') {
        /* Lowercase: shift by 3 with wrap-around */
        return 'a' + (c - 'a' + 3) % 26;
    } else if (c >= 'A' && c <= 'Z') {
        /* Uppercase: shift by 3 with wrap-around */
        return 'A' + (c - 'A' + 3) % 26;
    }
    return c; /* Return unchanged if not a letter */
}
%}

/* Options for better compatibility */
%option noyywrap

%%

[a-zA-Z]    { printf("%c", shift_char(yytext[0])); }  /* Encrypt letters */
.           { printf("%c", yytext[0]); }              /* Keep other chars unchanged */
\n          { printf("\n"); }                         /* Preserve newlines */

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
        printf("Encrypted text from '%s':\n", argv[1]);
        printf("----------------------------\n");
    } else {
        printf("Enter text to encrypt (Ctrl+D to end):\n");
        yyin = stdin;
    }
    
    /* Process and encrypt the input */
    yylex();
    
    /* Close file if it was opened */
    if (argc > 1) {
        fclose(file);
        printf("----------------------------\n");
    }
    
    return 0;
}