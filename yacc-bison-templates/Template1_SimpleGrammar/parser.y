/*
 * ============================================================================
 * TEMPLATE 1: SIMPLE GRAMMAR CHECKER (YES/NO)
 * ============================================================================
 * 
 * Ce template vérifie si l'entrée appartient à la grammaire.
 * Affiche "OUI" si valide, "NON" si erreur syntaxique.
 * 
 * GRAMMAIRE LL(1) - Expressions Arithmétiques:
 *   Z       -> Expr EOF
 *   Expr    -> Terme ExprP
 *   ExprP   -> '+' Terme ExprP | '-' Terme ExprP | ε
 *   Terme   -> Facteur TermeP
 *   TermeP  -> '*' Facteur TermeP | '/' Facteur TermeP | ε
 *   Facteur -> NUMBER | '(' Expr ')'
 * 
 * COMPILATION:
 *   bison -d parser.y
 *   flex lexer.l
 *   gcc -o parser parser.tab.c lex.yy.c -lfl
 * 
 * UTILISATION:
 *   ./parser           (mode interactif, Ctrl+D pour terminer)
 *   echo "3+5*2" | ./parser
 * 
 * ============================================================================
 */

%{
#include <stdio.h>
#include <stdlib.h>

/* Déclarations */
int yylex(void);
void yyerror(const char *s);

/* Variable globale pour le résultat */
int parse_success = 1;
%}

/* Tokens déclarés (définis dans lexer.l) */
%token NUMBER
%token PLUS MINUS TIMES DIVIDE
%token LPAREN RPAREN
%token EOL

/* Point d'entrée */
%start Z

%%

/* ============================================================================
 * RÈGLES DE GRAMMAIRE - LL(1)
 * ============================================================================ */

/* Z -> Expr EOL */
Z       : Expr EOL      { printf("\n>>> OUI - L'entrée appartient à la grammaire!\n"); }
        ;

/* Expr -> Terme ExprP */
Expr    : Terme ExprP
        ;

/* ExprP -> '+' Terme ExprP | '-' Terme ExprP | ε */
ExprP   : PLUS Terme ExprP
        | MINUS Terme ExprP
        | /* epsilon */
        ;

/* Terme -> Facteur TermeP */
Terme   : Facteur TermeP
        ;

/* TermeP -> '*' Facteur TermeP | '/' Facteur TermeP | ε */
TermeP  : TIMES Facteur TermeP
        | DIVIDE Facteur TermeP
        | /* epsilon */
        ;

/* Facteur -> NUMBER | '(' Expr ')' */
Facteur : NUMBER
        | LPAREN Expr RPAREN
        ;

%%

/* ============================================================================
 * FONCTIONS C
 * ============================================================================ */

/**
 * Gestion des erreurs syntaxiques
 */
void yyerror(const char *s) {
    parse_success = 0;
    fprintf(stderr, "\n>>> NON - Erreur syntaxique: %s\n", s);
}

/**
 * Programme principal
 */
int main(int argc, char **argv) {
    printf("============================================================\n");
    printf("    TEMPLATE 1: VÉRIFICATEUR DE GRAMMAIRE (OUI/NON)\n");
    printf("    Grammaire: Expressions arithmétiques\n");
    printf("============================================================\n");
    
    yyparse();
    
    return parse_success ? 0 : 1;
}
