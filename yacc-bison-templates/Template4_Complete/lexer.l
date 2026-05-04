/*
 * ============================================================================
 * LEXER pour Template 4 - Complete
 * ============================================================================
 */

%{
#include "parser.tab.h"
%}

%%

[ \t]+          { /* Ignorer les espaces */ }

[0-9]+          { yylval.num = atoi(yytext); return NUMBER; }

"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return TIMES; }
"/"             { return DIVIDE; }

"("             { return LPAREN; }
")"             { return RPAREN; }

"\n"            { return EOL; }

.               { /* Ignorer */ }

%%

int yywrap(void) {
    return 1;
}
