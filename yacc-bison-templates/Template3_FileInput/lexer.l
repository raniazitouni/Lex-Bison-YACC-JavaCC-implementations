/*
 * ============================================================================
 * LEXER pour Template 3 - File Input
 * ============================================================================
 */

%{
#include "parser.tab.h"
%}

%%

[ \t]+          { /* Ignorer les espaces */ }

[0-9]+          { return NUMBER; }

"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return TIMES; }
"/"             { return DIVIDE; }

"("             { return LPAREN; }
")"             { return RPAREN; }

"\n"            { return EOL; }

.               { /* Ignorer les caractères non reconnus */ }

%%

int yywrap(void) {
    return 1;
}
