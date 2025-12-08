%{
/*
 * Lex Program: Longest Word Finder
 * Finds the longest contiguous string of letters in input
 */

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

/* Global variables to track longest word */
char *longest_word = NULL;
int max_length = 0;
int word_count = 0;

/* Function to update longest word if current is longer */
void check_and_update(char *word) {
    int len = strlen(word);
    word_count++;
    
    if (len > max_length) {
        max_length = len;
        
        /* Free previous longest word if exists */
        if (longest_word != NULL) {
            free(longest_word);
        }
        
        /* Allocate and copy new longest word */
        longest_word = (char *)malloc(len + 1);
        if (longest_word != NULL) {
            strcpy(longest_word, word);
        }
    }
}
%}

/* Options for better compatibility */
%option noyywrap

%%

[a-zA-Z]+   { check_and_update(yytext); }  /* Match contiguous letters */
.           { /* Ignore non-letter characters */ }
\n          { /* Ignore newlines */ }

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
        printf("Analyzing file: '%s'\n", argv[1]);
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
    printf("\n--- Results ---\n");
    printf("Total words found: %d\n", word_count);
    
    if (longest_word != NULL) {
        printf("Longest word: \"%s\"\n", longest_word);
        printf("Length: %d characters\n", max_length);
        free(longest_word);
    } else {
        printf("No words found in input.\n");
    }
    
    return 0;
}