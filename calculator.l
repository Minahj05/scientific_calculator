


nano calculator.lnano calculator.l
%{
#include "calculator.tab.h"
#include <stdlib.h>
%}

%%

[0-9]+(\.[0-9]+)?  {
                       yylval.num = atof(yytext);
                       return NUMBER;
                   }

"sin"              { return SIN; }
"cos"              { return COS; }
"tan"              { return TAN; }
"Ans"              { return ANS; }
"DEG"              { return DEG; }
"RAD"              { return RAD; }

"log"              { return LOG; }
"sqrt"             { return SQRT; }

"+"                { return PLUS; }
"-"                { return MINUS; }
"!"                { return FACTORIAL; }
"*"                { return MULTIPLY; }
"/"                { return DIVIDE; }
"^"                { return POWER; }
"%"                { return MODULO; }

"("                { return LPAREN; }
")"                { return RPAREN; }

[ \t]+             { /* Ignore spaces and tabs */ }
\n                 { return '\n'; }

.                  { return INVALID; }

%%

int yywrap(void)
{
    return 1;
}

