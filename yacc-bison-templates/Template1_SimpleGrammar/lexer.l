/*
 * ============================================================================
 * LEXER pour Template 1 - Expressions Arithmétiques
 * ============================================================================
 * 
 * Définit les tokens pour le parser Bison.
 * 
 * TOKENS:
 *   NUMBER  - Nombres entiers (un ou plusieurs chiffres)
 *   PLUS    - Opérateur +
 *   MINUS   - Opérateur -
 *   TIMES   - Opérateur *
 *   DIVIDE  - Opérateur /
 *   LPAREN  - Parenthèse ouvrante (
 *   RPAREN  - Parenthèse fermante )
 *   EOL     - Fin de ligne
 * 
 * ============================================================================
*/

%{
#include "parser.tab.h"
%}

%%

[ \t]+          { /* Ignorer les espaces et tabulations */ }

[0-9]+          { return NUMBER; }

"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return TIMES; }
"/"             { return DIVIDE; }

"("             { return LPAREN; }
")"             { return RPAREN; }

"\n"            { return EOL; }

.               { fprintf(stderr, "Caractère non reconnu: %s\n", yytext); }

%%

int yywrap(void) {
    return 1;
}
