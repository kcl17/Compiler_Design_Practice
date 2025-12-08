%{
/*
 * Lex Program: Line and Character Counter
 * Counts the total number of lines and characters in input
 */

#include <stdio.h>

/* Global counters */
int line_count = 0;
int char_count = 0;
%}

/* Options for better compatibility */
%option noyywrap

%%

\n      { line_count++; char_count++; }  /* Count newline as both line and char */
.       { char_count++; }                 /* Count any other character */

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
        printf("Reading from standard input (Press Ctrl+D to end):\n");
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
    printf("Total Lines: %d\n", line_count);
    printf("Total Characters: %d\n", char_count);
    
    return 0;
}