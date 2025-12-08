%{
#include "y.tab.h"
%}

%%

[a-z]           { printf("LETTER: %s\n", yytext); return LETTER; }
[0-9]           { printf("DIGIT: %s\n", yytext); return DIGIT; }
\n              { return NEWLINE; }
[ \t]           { }
.               { printf("Invalid character: %s\n", yytext); return yytext[0]; }

%%

int yywrap() {
    return 1;
}