%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

/* Token declarations */
%token LETTER DIGIT
%token NEWLINE

%%

/* Grammar rules */
program:
    /* empty */
    | program line
    ;

line:
    NEWLINE
    | variable NEWLINE      { printf("✓ VALID VARIABLE\n\n"); }
    | error NEWLINE         { printf("✗ INVALID VARIABLE\n\n"); yyerrok; }
    ;

variable:
    LETTER DIGIT            { printf("Pattern matched: letter + digit\n"); }
    ;

%%

/* Error handling function */
void yyerror(const char *s) {
    fprintf(stderr, "Error: Invalid variable format\n");
}

/* Main function */
int main() {
    printf("\n==== Variable Name Validator ====\n");
    printf("Valid format: lowercase letter followed by ONE digit\n");
    printf("Valid examples: a1, b2, z9\n");
    printf("Invalid examples: A1, ab, a, 1a, a12\n");
    printf("Enter variables (Ctrl+D to exit):\n\n");
    
    yyparse();
    
    return 0;
}