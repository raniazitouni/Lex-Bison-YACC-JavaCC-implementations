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

<<EOF>>         { /* Terminer la dernière ligne si elle n'a pas de retour à la ligne */
                  static int fin = 0;
                  if (!fin) { fin = 1; return EOL; }
                  yyterminate();
                }

.               { /* Ignorer les caractères non reconnus */ }

%%

int yywrap(void) {
    return 1;
}
