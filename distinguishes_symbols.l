%{
/*
 * Lex Program: Lexical Analyzer
 * Distinguishes keywords, integers, floats, identifiers, operators, and comments
 * For C-like programming language
 */

#include <stdio.h>
#include <string.h>

/* Token counters */
int keyword_count = 0;
int identifier_count = 0;
int integer_count = 0;
int float_count = 0;
int operator_count = 0;
int comment_count = 0;
int line_number = 1;

/* Function to print token information */
void print_token(const char *type, const char *value) {
    printf("Line %3d: %-15s -> %s\n", line_number, type, value);
}
%}

/* Options */
%option noyywrap

/* Definition section for better readability */
DIGIT           [0-9]
LETTER          [a-zA-Z]
IDENTIFIER      {LETTER}({LETTER}|{DIGIT}|_)*
INTEGER         {DIGIT}+
FLOAT           {DIGIT}+\.{DIGIT}+
WHITESPACE      [ \t]+

%%

    /* Multi-line comments */
"/*"([^*]|\*+[^*/])*\*+"/"  { 
    comment_count++; 
    print_token("COMMENT", "/* ... */");
    /* Count newlines in comment */
    for(int i = 0; i < yyleng; i++) {
        if(yytext[i] == '\n') line_number++;
    }
}

    /* Single-line comments */
"//".*          { 
    comment_count++; 
    print_token("COMMENT", yytext); 
}

    /* Keywords - Common C-like keywords */
"auto"          { keyword_count++; print_token("KEYWORD", yytext); }
"break"         { keyword_count++; print_token("KEYWORD", yytext); }
"case"          { keyword_count++; print_token("KEYWORD", yytext); }
"char"          { keyword_count++; print_token("KEYWORD", yytext); }
"const"         { keyword_count++; print_token("KEYWORD", yytext); }
"continue"      { keyword_count++; print_token("KEYWORD", yytext); }
"default"       { keyword_count++; print_token("KEYWORD", yytext); }
"do"            { keyword_count++; print_token("KEYWORD", yytext); }
"double"        { keyword_count++; print_token("KEYWORD", yytext); }
"else"          { keyword_count++; print_token("KEYWORD", yytext); }
"enum"          { keyword_count++; print_token("KEYWORD", yytext); }
"extern"        { keyword_count++; print_token("KEYWORD", yytext); }
"float"         { keyword_count++; print_token("KEYWORD", yytext); }
"for"           { keyword_count++; print_token("KEYWORD", yytext); }
"goto"          { keyword_count++; print_token("KEYWORD", yytext); }
"if"            { keyword_count++; print_token("KEYWORD", yytext); }
"int"           { keyword_count++; print_token("KEYWORD", yytext); }
"long"          { keyword_count++; print_token("KEYWORD", yytext); }
"register"      { keyword_count++; print_token("KEYWORD", yytext); }
"return"        { keyword_count++; print_token("KEYWORD", yytext); }
"short"         { keyword_count++; print_token("KEYWORD", yytext); }
"signed"        { keyword_count++; print_token("KEYWORD", yytext); }
"sizeof"        { keyword_count++; print_token("KEYWORD", yytext); }
"static"        { keyword_count++; print_token("KEYWORD", yytext); }
"struct"        { keyword_count++; print_token("KEYWORD", yytext); }
"switch"        { keyword_count++; print_token("KEYWORD", yytext); }
"typedef"       { keyword_count++; print_token("KEYWORD", yytext); }
"union"         { keyword_count++; print_token("KEYWORD", yytext); }
"unsigned"      { keyword_count++; print_token("KEYWORD", yytext); }
"void"          { keyword_count++; print_token("KEYWORD", yytext); }
"volatile"      { keyword_count++; print_token("KEYWORD", yytext); }
"while"         { keyword_count++; print_token("KEYWORD", yytext); }

    /* Operators and Punctuation */
"+"             { operator_count++; print_token("OPERATOR", yytext); }
"-"             { operator_count++; print_token("OPERATOR", yytext); }
"*"             { operator_count++; print_token("OPERATOR", yytext); }
"/"             { operator_count++; print_token("OPERATOR", yytext); }
"%"             { operator_count++; print_token("OPERATOR", yytext); }
"="             { operator_count++; print_token("OPERATOR", yytext); }
"=="            { operator_count++; print_token("OPERATOR", yytext); }
"!="            { operator_count++; print_token("OPERATOR", yytext); }
"<"             { operator_count++; print_token("OPERATOR", yytext); }
">"             { operator_count++; print_token("OPERATOR", yytext); }
"<="            { operator_count++; print_token("OPERATOR", yytext); }
">="            { operator_count++; print_token("OPERATOR", yytext); }
"&&"            { operator_count++; print_token("OPERATOR", yytext); }
"||"            { operator_count++; print_token("OPERATOR", yytext); }
"!"             { operator_count++; print_token("OPERATOR", yytext); }
"&"             { operator_count++; print_token("OPERATOR", yytext); }
"|"             { operator_count++; print_token("OPERATOR", yytext); }
"^"             { operator_count++; print_token("OPERATOR", yytext); }
"~"             { operator_count++; print_token("OPERATOR", yytext); }
"<<"            { operator_count++; print_token("OPERATOR", yytext); }
">>"            { operator_count++; print_token("OPERATOR", yytext); }
"++"            { operator_count++; print_token("OPERATOR", yytext); }
"--"            { operator_count++; print_token("OPERATOR", yytext); }
"+="            { operator_count++; print_token("OPERATOR", yytext); }
"-="            { operator_count++; print_token("OPERATOR", yytext); }
"*="            { operator_count++; print_token("OPERATOR", yytext); }
"/="            { operator_count++; print_token("OPERATOR", yytext); }
"%="            { operator_count++; print_token("OPERATOR", yytext); }
"("             { operator_count++; print_token("PUNCTUATION", yytext); }
")"             { operator_count++; print_token("PUNCTUATION", yytext); }
"{"             { operator_count++; print_token("PUNCTUATION", yytext); }
"}"             { operator_count++; print_token("PUNCTUATION", yytext); }
"["             { operator_count++; print_token("PUNCTUATION", yytext); }
"]"             { operator_count++; print_token("PUNCTUATION", yytext); }
";"             { operator_count++; print_token("PUNCTUATION", yytext); }
","             { operator_count++; print_token("PUNCTUATION", yytext); }
"."             { operator_count++; print_token("PUNCTUATION", yytext); }
"->"            { operator_count++; print_token("OPERATOR", yytext); }

    /* Floating-point numbers (must come before integers) */
{FLOAT}         { float_count++; print_token("FLOAT", yytext); }

    /* Integer numbers */
{INTEGER}       { integer_count++; print_token("INTEGER", yytext); }

    /* Identifiers (must come after keywords) */
{IDENTIFIER}    { identifier_count++; print_token("IDENTIFIER", yytext); }

    /* Whitespace - ignore but don't print */
{WHITESPACE}    { /* Skip whitespace */ }

    /* Newline - increment line counter */
\n              { line_number++; }

    /* Unrecognized characters */
.               { printf("Line %3d: %-15s -> %s\n", line_number, "UNKNOWN", yytext); }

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
        printf("\n==== Lexical Analysis of '%s' ====\n\n", argv[1]);
    } else {
        printf("Enter code (Press Ctrl+D to end):\n");
        yyin = stdin;
    }
    
    /* Process the input */
    yylex();
    
    /* Close file if it was opened */
    if (argc > 1) {
        fclose(file);
    }
    
    /* Display statistics */
    printf("\n==== Token Statistics ====\n");
    printf("Keywords:    %d\n", keyword_count);
    printf("Identifiers: %d\n", identifier_count);
    printf("Integers:    %d\n", integer_count);
    printf("Floats:      %d\n", float_count);
    printf("Operators:   %d\n", operator_count);
    printf("Comments:    %d\n", comment_count);
    printf("Total Lines: %d\n", line_number - 1);
    printf("==========================\n");
    
    return 0;
}
