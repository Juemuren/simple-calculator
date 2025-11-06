%{
#include "calc.tab.h"
#include <stdlib.h>
#include <string.h>

%}

%option noyywrap

DIGIT   [0-9]
ID      [a-zA-Z_][a-zA-Z0-9_]*

%%

{DIGIT}+ {
    yylval.dval = atof(yytext);
    return NUMBER;
}

{DIGIT}+"."{DIGIT}* {
    yylval.dval = atof(yytext);
    return NUMBER;
}

".help" return HELP;
".exit" return EXIT;

{ID} {
    yylval.sval = strdup(yytext);
    return VARIABLE;
}

"+"     return ADD;
"-"     return SUB;
"*"     return MUL;
"/"     return DIV;
"("     return LPAREN;
")"     return RPAREN;
"="     return ASSIGN;

[ \t]   ;

\n      return NEWLINE;

. { 
    fprintf(stderr, "Invalid character: %s\n", yytext);
    return yytext[0];
}

%%