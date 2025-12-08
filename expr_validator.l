%{
#include "y.tab.h"
#include <stdlib.h>
%}

%%

[0-9]+          { yylval = atoi(yytext); return NUMBER; }
[ \t]           { /* ignore whitespace */ }
\n              { return NEWLINE; }
[-+*/()]        { return yytext[0]; }
.               { printf("Invalid character: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}