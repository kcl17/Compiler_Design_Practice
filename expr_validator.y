/* ========================================
   Program 1: Arithmetic Expression Validator
   File: expr_validator.y
   ======================================== */

%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

/* Token declarations */
%token NUMBER
%token NEWLINE

/* Operator precedence and associativity */
%left '+' '-'
%left '*' '/'

%%

/* Grammar rules */
program:
    /* empty */
    | program line
    ;

line:
    NEWLINE
    | expression NEWLINE    { printf("\n✓ VALID EXPRESSION\n\n"); }
    | error NEWLINE         { printf("\n✗ INVALID EXPRESSION\n\n"); yyerrok; }
    ;

expression:
    NUMBER                          { printf("NUMBER "); }
    | expression '+' expression     { printf("+ "); }
    | expression '-' expression     { printf("- "); }
    | expression '*' expression     { printf("* "); }
    | expression '/' expression     { printf("/ "); }
    | '(' expression ')'            { printf("() "); }
    ;

%%

/* Error handling function */
void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

/* Main function */
int main() {
    printf("\n==== Arithmetic Expression Validator ====\n");
    printf("Operators: +, -, *, /\n");
    printf("Enter expressions (Ctrl+D to exit):\n");
    printf("Examples: 5+3, (2*3)+4, 10/2-3\n\n");
    
    yyparse();
    
    return 0;
}
