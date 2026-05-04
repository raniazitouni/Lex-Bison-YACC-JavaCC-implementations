/*
 * ============================================================================
 * TEMPLATE 3: FILE INPUT READER
 * ============================================================================
 * 
 * Ce template peut lire les entrées depuis un fichier source.
 * Deux modes de lecture disponibles:
 *   1. SINGLE_MODE  : Tout le fichier comme une seule entrée
 *   2. LINE_BY_LINE : Chaque ligne est testée indépendamment
 * 
 * COMPILATION:
 *   bison -d parser.y
 *   flex lexer.l
 *   gcc -o parser parser.tab.c lex.yy.c -lfl
 * 
 * UTILISATION:
 *   ./parser                         (mode interactif)
 *   ./parser input.txt               (fichier - mode single)
 *   ./parser input.txt --line        (fichier - ligne par ligne)
 * 
 * ============================================================================
 */

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Déclarations */
int yylex(void);
void yyerror(const char *s);

/* Variables globales */
int line_number = 1;
int error_count = 0;
int valid_count = 0;
int line_by_line_mode = 0;
char current_line[1024] = "";

/* Déclarations externes */
extern FILE *yyin;
extern int yylineno;
%}

%token NUMBER
%token PLUS MINUS TIMES DIVIDE
%token LPAREN RPAREN
%token EOL

%start Input

%%

/* ============================================================================
 * RÈGLES DE GRAMMAIRE
 * ============================================================================ */

Input   : /* vide */
        | Input Line
        ;

Line    : Expr EOL      { 
                            valid_count++;
                            if (line_by_line_mode) {
                                printf("Ligne %d: ✓ VALIDE\n", line_number);
                            }
                            line_number++;
                        }
        | Expr          { 
                            valid_count++;
                            if (line_by_line_mode) {
                                printf("Ligne %d: ✓ VALIDE\n", line_number);
                            }
                        }
        | EOL           { line_number++; }  /* Lignes vides */
        | error EOL     { 
                            error_count++;
                            if (line_by_line_mode) {
                                printf("Ligne %d: ✗ INVALIDE\n", line_number);
                            }
                            line_number++;
                            yyerrok;        /* Continuer après erreur */
                        }
        ;

Expr    : Terme ExprP
        ;

ExprP   : PLUS Terme ExprP
        | MINUS Terme ExprP
        | /* epsilon */
        ;

Terme   : Facteur TermeP
        ;

TermeP  : TIMES Facteur TermeP
        | DIVIDE Facteur TermeP
        | /* epsilon */
        ;

Facteur : NUMBER
        | LPAREN Expr RPAREN
        ;

%%

/* ============================================================================
 * FONCTIONS C
 * ============================================================================ */

void yyerror(const char *s) {
    if (!line_by_line_mode) {
        fprintf(stderr, "Erreur ligne %d: %s\n", line_number, s);
    }
}

void print_usage(const char *prog) {
    printf("Usage: %s [fichier] [options]\n", prog);
    printf("\nOptions:\n");
    printf("  --line    Traiter chaque ligne indépendamment\n");
    printf("  --single  Traiter tout le fichier comme une entrée (défaut)\n");
    printf("\nExemples:\n");
    printf("  %s                    Mode interactif\n", prog);
    printf("  %s input.txt          Fichier (mode single)\n", prog);
    printf("  %s input.txt --line   Fichier (ligne par ligne)\n", prog);
}

int main(int argc, char **argv) {
    char *filename = NULL;
    
    printf("============================================================\n");
    printf("    TEMPLATE 3: LECTURE DEPUIS FICHIER\n");
    printf("============================================================\n");
    
    /* Parser les arguments */
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--line") == 0) {
            line_by_line_mode = 1;
        } else if (strcmp(argv[i], "--single") == 0) {
            line_by_line_mode = 0;
        } else if (strcmp(argv[i], "--help") == 0 || strcmp(argv[i], "-h") == 0) {
            print_usage(argv[0]);
            return 0;
        } else if (argv[i][0] != '-') {
            filename = argv[i];
        }
    }
    
    /* Ouvrir le fichier si spécifié */
    if (filename != NULL) {
        FILE *file = fopen(filename, "r");
        if (file == NULL) {
            fprintf(stderr, "Erreur: Impossible d'ouvrir '%s'\n", filename);
            return 1;
        }
        yyin = file;
        printf("Source: %s\n", filename);
        printf("Mode: %s\n", line_by_line_mode ? "Ligne par ligne" : "Fichier entier");
        printf("------------------------------------------------------------\n");
    } else {
        printf("Mode: Interactif (Ctrl+D pour terminer)\n");
        printf("------------------------------------------------------------\n");
    }
    
    /* Parser */
    yyparse();
    
    /* Résumé */
    printf("------------------------------------------------------------\n");
    if (line_by_line_mode) {
        printf("Résumé: %d valides, %d invalides\n", valid_count, error_count);
    } else {
        if (error_count == 0) {
            printf(">>> OUI - L'entrée appartient à la grammaire!\n");
        } else {
            printf(">>> NON - %d erreur(s) syntaxique(s) détectée(s)\n", error_count);
        }
    }
    
    /* Fermer le fichier */
    if (filename != NULL && yyin != stdin) {
        fclose(yyin);
    }
    
    return error_count > 0 ? 1 : 0;
}
