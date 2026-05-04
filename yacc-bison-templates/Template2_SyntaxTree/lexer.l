/*
 * ============================================================================
 * LEXER pour Template 2 - Arbre Syntaxique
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

[ \t]+          { /* ignore */ }

.               { fprintf(stderr, "Caractère non reconnu: %s\n", yytext); }

%%

int yywrap(void) {
    return 1;
}
