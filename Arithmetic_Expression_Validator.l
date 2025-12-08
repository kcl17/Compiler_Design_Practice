%{
/*
 * Lex Program: Arithmetic Expression Validator
 * Recognizes valid arithmetic expressions with numbers, operators, and parentheses
 * Examples: 5+3, (2*3)+4, 10/2-3, etc.
 */

#include <stdio.h>
#include <stdlib.h>

/* Flags and counters for validation */
int valid = 1;
int open_paren = 0;
int close_paren = 0;
int last_was_operator = 1;  /* Start as 1 to handle leading operators */
int last_was_operand = 0;
int has_operand = 0;
int expression_started = 0;

/* Function prototypes */
void reset_state();
void validate_expression();
%}

/* Options */
%option noyywrap

/* Definitions */
DIGIT       [0-9]
INTEGER     {DIGIT}+
FLOAT       {DIGIT}+\.{DIGIT}+
NUMBER      {INTEGER}|{FLOAT}
OPERATOR    [+\-*/]
WHITESPACE  [ \t]+

%%

    /* Numbers (integers and floats) */
{NUMBER}        { 
    if (last_was_operand) {
        printf("ERROR: Two consecutive operands without operator\n");
        valid = 0;
    }
    printf("NUMBER: %s\n", yytext);
    last_was_operator = 0;
    last_was_operand = 1;
    has_operand = 1;
    expression_started = 1;
}

    /* Operators */
{OPERATOR}      { 
    if (last_was_operator && expression_started && yytext[0] != '+' && yytext[0] != '-') {
        printf("ERROR: Two consecutive operators: %s\n", yytext);
        valid = 0;
    }
    if (!expression_started && yytext[0] != '+' && yytext[0] != '-') {
        printf("ERROR: Expression cannot start with operator: %s\n", yytext);
        valid = 0;
    }
    printf("OPERATOR: %s\n", yytext);
    last_was_operator = 1;
    last_was_operand = 0;
    expression_started = 1;
}

    /* Opening parenthesis */
"("             { 
    if (last_was_operand) {
        printf("ERROR: Missing operator before '('\n");
        valid = 0;
    }
    printf("LEFT_PAREN: (\n");
    open_paren++;
    last_was_operator = 1;
    last_was_operand = 0;
    expression_started = 1;
}

    /* Closing parenthesis */
")"             { 
    if (last_was_operator) {
        printf("ERROR: Operator before ')'\n");
        valid = 0;
    }
    if (open_paren <= close_paren) {
        printf("ERROR: Unmatched closing parenthesis\n");
        valid = 0;
    }
    printf("RIGHT_PAREN: )\n");
    close_paren++;
    last_was_operator = 0;
    last_was_operand = 1;
}

    /* Whitespace - ignore */
{WHITESPACE}    { /* Skip whitespace */ }

    /* Newline - validate and reset */
\n              { 
    validate_expression();
    reset_state();
}

    /* Invalid characters */
.               { 
    printf("ERROR: Invalid character '%s'\n", yytext);
    valid = 0;
}

%%

/* Reset state for next expression */
void reset_state() {
    valid = 1;
    open_paren = 0;
    close_paren = 0;
    last_was_operator = 1;
    last_was_operand = 0;
    has_operand = 0;
    expression_started = 0;
}

/* Validate the complete expression */
void validate_expression() {
    if (!expression_started) {
        return;  /* Empty line */
    }
    
    /* Check for unmatched parentheses */
    if (open_paren != close_paren) {
        printf("ERROR: Unmatched parentheses (open: %d, close: %d)\n", 
               open_paren, close_paren);
        valid = 0;
    }
    
    /* Check if expression ends with operator */
    if (last_was_operator) {
        printf("ERROR: Expression cannot end with an operator\n");
        valid = 0;
    }
    
    /* Check if expression has at least one operand */
    if (!has_operand) {
        printf("ERROR: Expression must have at least one number\n");
        valid = 0;
    }
    
    /* Print validation result */
    printf("\n");
    if (valid) {
        printf("✓ VALID ARITHMETIC EXPRESSION\n");
    } else {
        printf("✗ INVALID ARITHMETIC EXPRESSION\n");
    }
    printf("================================\n\n");
}

int main(int argc, char *argv[]) {
    FILE *file;
    
    printf("\n==== Arithmetic Expression Validator ====\n");
    printf("Supported: +, -, *, /, (), integers, floats\n");
    printf("=========================================\n\n");
    
    if (argc > 1) {
        /* Read from file */
        file = fopen(argv[1], "r");
        if (!file) {
            fprintf(stderr, "Error: Cannot open file '%s'\n", argv[1]);
            return 1;
        }
        yyin = file;
        printf("Validating expressions from file: '%s'\n\n", argv[1]);
    } else {
        /* Interactive mode */
        printf("Enter arithmetic expressions (Ctrl+D to exit):\n");
        printf("Examples: 5+3, (2*3)+4, 10/2-3\n\n");
        yyin = stdin;
    }
    
    /* Process input */
    yylex();
    
    /* Validate last expression if no newline at end */
    if (expression_started) {
        validate_expression();
    }
    
    /* Close file if opened */
    if (argc > 1) {
        fclose(file);
    }
    
    return 0;
}