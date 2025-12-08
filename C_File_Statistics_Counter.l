%{
/*
 * Lex Program: C File Statistics Counter
 * Counts words, characters, blank spaces, and lines in C files
 */

#include <stdio.h>

/* Global counters */
int word_count = 0;
int char_count = 0;
int space_count = 0;
int line_count = 0;
int comment_lines = 0;
int code_lines = 0;
int blank_lines = 0;

/* Flag to track if current line has code */
int has_code_on_line = 0;
%}

/* Options */
%option noyywrap

/* Definitions */
WORD            [a-zA-Z_][a-zA-Z0-9_]*
WHITESPACE      [ \t]
NEWLINE         \n

%%

    /* Multi-line comments - count lines inside */
"/*"([^*]|\*+[^*/])*\*+"/"  { 
    char_count += yyleng;
    for(int i = 0; i < yyleng; i++) {
        if(yytext[i] == '\n') {
            line_count++;
            comment_lines++;
        }
    }
}

    /* Single-line comments */
"//".*          { 
    char_count += yyleng;
}

    /* String literals - count as single token */
\"([^\"\\]|\\.)*\"  { 
    word_count++; 
    char_count += yyleng; 
    has_code_on_line = 1;
}

    /* Character literals */
\'([^\'\\]|\\.)*\'  { 
    word_count++; 
    char_count += yyleng; 
    has_code_on_line = 1;
}

    /* Words (identifiers, keywords) */
{WORD}          { 
    word_count++; 
    char_count += yyleng; 
    has_code_on_line = 1;
}

    /* Numbers */
[0-9]+\.?[0-9]*  { 
    word_count++; 
    char_count += yyleng; 
    has_code_on_line = 1;
}

    /* Blank spaces (space and tab) */
{WHITESPACE}    { 
    space_count++; 
    char_count++; 
}

    /* Newline */
{NEWLINE}       { 
    line_count++; 
    char_count++;
    if (has_code_on_line) {
        code_lines++;
        has_code_on_line = 0;
    } else {
        blank_lines++;
    }
}

    /* Operators and special characters */
.               { 
    char_count++; 
    has_code_on_line = 1;
}

%%

int main(int argc, char *argv[]) {
    FILE *file;
    
    /* Check if filename is provided */
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <filename.c>\n", argv[0]);
        fprintf(stderr, "Example: %s program.c\n", argv[0]);
        return 1;
    }
    
    /* Open the file */
    file = fopen(argv[1], "r");
    if (!file) {
        fprintf(stderr, "Error: Cannot open file '%s'\n", argv[1]);
        return 1;
    }
    
    yyin = file;
    printf("\nAnalyzing C file: '%s'\n", argv[1]);
    printf("================================\n\n");
    
    /* Process the input */
    yylex();
    
    /* Handle last line if it doesn't end with newline */
    if (has_code_on_line) {
        code_lines++;
        line_count++;
    }
    
    /* Close file */
    fclose(file);
    
    /* Display results */
    printf("=== Statistics ===\n");
    printf("Total Lines:       %d\n", line_count);
    printf("  Code Lines:      %d\n", code_lines);
    printf("  Comment Lines:   %d\n", comment_lines);
    printf("  Blank Lines:     %d\n", blank_lines);
    printf("Total Words:       %d\n", word_count);
    printf("Total Characters:  %d\n", char_count);
    printf("Blank Spaces:      %d\n", space_count);
    printf("==================\n");
    
    return 0;
}