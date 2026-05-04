/*
 * ============================================================================
 * TEMPLATE 4: COMPLETE PARSER (All Features Combined)
 * ============================================================================
 * 
 * Ce template combine toutes les fonctionnalités:
 *   ✓ Vérification de grammaire (OUI/NON)
 *   ✓ Génération d'arbre syntaxique
 *   ✓ Lecture depuis fichier
 *   ✓ Modes single/ligne-par-ligne
 *   ✓ Sauvegarde de l'arbre dans un fichier
 * 
 * COMPILATION:
 *   bison -d parser.y
 *   flex lexer.l
 *   gcc -o parser parser.tab.c lex.yy.c -lfl
 * 
 * UTILISATION:
 *   ./parser                         Mode interactif
 *   ./parser input.txt               Fichier (mode single)
 *   ./parser input.txt --line        Fichier (ligne par ligne)
 *   ./parser input.txt --tree        Génère l'arbre syntaxique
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

/* ============================================================================
 * STRUCTURE DE L'ARBRE SYNTAXIQUE
 * ============================================================================ */

typedef struct Node {
    char *label;
    char *value;
    struct Node **children;
    int num_children;
} Node;

/* Prototypes pour l'arbre */
Node* create_node(const char *label, const char *value);
void add_child(Node *parent, Node *child);
void print_tree(Node *node, int depth, int is_last, char *prefix);
void print_tree_to_file(Node *node, int depth, int is_last, char *prefix, FILE *f);
void free_tree(Node *node);

/* Variables globales */
int line_number = 1;
int error_count = 0;
int valid_count = 0;
int line_by_line_mode = 0;
int tree_mode = 0;
Node *syntax_tree = NULL;
Node **all_trees = NULL;
int tree_count = 0;

extern FILE *yyin;
%}

%union {
    int num;
    char *str;
    struct Node *node;
}

%token <num> NUMBER
%token PLUS MINUS TIMES DIVIDE
%token LPAREN RPAREN
%token EOL

%type <node> Z Expr ExprP Terme TermeP Facteur

%start Input

%%

/* ============================================================================
 * RÈGLES DE GRAMMAIRE
 * ============================================================================ */

Input   : /* vide */
        | Input Line
        ;

Line    : Z EOL         { 
                            valid_count++;
                            if (line_by_line_mode) {
                                printf("Ligne %d: ✓ VALIDE", line_number);
                                if (tree_mode && $1 != NULL) {
                                    printf(" [AST généré]");
                                    /* Stocker l'arbre */
                                    tree_count++;
                                    all_trees = realloc(all_trees, tree_count * sizeof(Node*));
                                    all_trees[tree_count - 1] = $1;
                                }
                                printf("\n");
                            } else {
                                if ($1 != NULL) syntax_tree = $1;
                            }
                            line_number++;
                        }
        | Z             { 
                            valid_count++;
                            if ($1 != NULL) syntax_tree = $1;
                        }
        | EOL           { line_number++; }
        | error EOL     { 
                            error_count++;
                            if (line_by_line_mode) {
                                printf("Ligne %d: ✗ INVALIDE\n", line_number);
                            }
                            line_number++;
                            yyerrok;
                        }
        ;

Z       : Expr          {
                            $$ = create_node("Z", NULL);
                            add_child($$, $1);
                        }
        ;

Expr    : Terme ExprP   {
                            $$ = create_node("Expr", NULL);
                            add_child($$, $1);
                            if ($2 != NULL) add_child($$, $2);
                        }
        ;

ExprP   : PLUS Terme ExprP  {
                                $$ = create_node("ExprP", NULL);
                                add_child($$, create_node("+", NULL));
                                add_child($$, $2);
                                if ($3 != NULL) add_child($$, $3);
                            }
        | MINUS Terme ExprP {
                                $$ = create_node("ExprP", NULL);
                                add_child($$, create_node("-", NULL));
                                add_child($$, $2);
                                if ($3 != NULL) add_child($$, $3);
                            }
        | /* epsilon */     { $$ = NULL; }
        ;

Terme   : Facteur TermeP    {
                                $$ = create_node("Terme", NULL);
                                add_child($$, $1);
                                if ($2 != NULL) add_child($$, $2);
                            }
        ;

TermeP  : TIMES Facteur TermeP  {
                                    $$ = create_node("TermeP", NULL);
                                    add_child($$, create_node("*", NULL));
                                    add_child($$, $2);
                                    if ($3 != NULL) add_child($$, $3);
                                }
        | DIVIDE Facteur TermeP {
                                    $$ = create_node("TermeP", NULL);
                                    add_child($$, create_node("/", NULL));
                                    add_child($$, $2);
                                    if ($3 != NULL) add_child($$, $3);
                                }
        | /* epsilon */         { $$ = NULL; }
        ;

Facteur : NUMBER            {
                                char buf[32];
                                sprintf(buf, "%d", $1);
                                $$ = create_node("Facteur", NULL);
                                add_child($$, create_node("NUMBER", buf));
                            }
        | LPAREN Expr RPAREN {
                                $$ = create_node("Facteur", NULL);
                                add_child($$, create_node("(", NULL));
                                add_child($$, $2);
                                add_child($$, create_node(")", NULL));
                            }
        ;

%%

/* ============================================================================
 * FONCTIONS DE L'ARBRE
 * ============================================================================ */

Node* create_node(const char *label, const char *value) {
    Node *node = (Node*)malloc(sizeof(Node));
    node->label = strdup(label);
    node->value = value ? strdup(value) : NULL;
    node->children = NULL;
    node->num_children = 0;
    return node;
}

void add_child(Node *parent, Node *child) {
    if (child == NULL) return;
    parent->num_children++;
    parent->children = (Node**)realloc(parent->children, 
                                       parent->num_children * sizeof(Node*));
    parent->children[parent->num_children - 1] = child;
}

void print_tree(Node *node, int depth, int is_last, char *prefix) {
    if (node == NULL) return;
    
    char new_prefix[256];
    
    printf("%s", prefix);
    if (depth > 0) {
        printf("%s", is_last ? "└── " : "├── ");
    }
    
    if (node->value) {
        printf("%s: %s\n", node->label, node->value);
    } else {
        printf("%s\n", node->label);
    }
    
    if (depth > 0) {
        sprintf(new_prefix, "%s%s", prefix, is_last ? "    " : "│   ");
    } else {
        strcpy(new_prefix, "");
    }
    
    for (int i = 0; i < node->num_children; i++) {
        print_tree(node->children[i], depth + 1, 
                   i == node->num_children - 1, new_prefix);
    }
}

void print_tree_to_file(Node *node, int depth, int is_last, char *prefix, FILE *f) {
    if (node == NULL || f == NULL) return;
    
    char new_prefix[256];
    
    fprintf(f, "%s", prefix);
    if (depth > 0) {
        fprintf(f, "%s", is_last ? "└── " : "├── ");
    }
    
    if (node->value) {
        fprintf(f, "%s: %s\n", node->label, node->value);
    } else {
        fprintf(f, "%s\n", node->label);
    }
    
    if (depth > 0) {
        sprintf(new_prefix, "%s%s", prefix, is_last ? "    " : "│   ");
    } else {
        strcpy(new_prefix, "");
    }
    
    for (int i = 0; i < node->num_children; i++) {
        print_tree_to_file(node->children[i], depth + 1, 
                          i == node->num_children - 1, new_prefix, f);
    }
}

void free_tree(Node *node) {
    if (node == NULL) return;
    for (int i = 0; i < node->num_children; i++) {
        free_tree(node->children[i]);
    }
    free(node->label);
    if (node->value) free(node->value);
    free(node->children);
    free(node);
}

void yyerror(const char *s) {
    if (!line_by_line_mode) {
        fprintf(stderr, "Erreur ligne %d: %s\n", line_number, s);
    }
}

void print_usage(const char *prog) {
    printf("Usage: %s [fichier] [options]\n\n", prog);
    printf("Options:\n");
    printf("  --line    Traiter chaque ligne indépendamment\n");
    printf("  --single  Traiter tout comme une entrée (défaut)\n");
    printf("  --tree    Générer l'arbre syntaxique\n");
    printf("  --help    Afficher cette aide\n");
}

int main(int argc, char **argv) {
    char *filename = NULL;
    
    printf("============================================================\n");
    printf("    TEMPLATE 4: PARSER COMPLET (Toutes Fonctionnalités)\n");
    printf("============================================================\n");
    
    /* Parser les arguments */
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--line") == 0) {
            line_by_line_mode = 1;
        } else if (strcmp(argv[i], "--single") == 0) {
            line_by_line_mode = 0;
        } else if (strcmp(argv[i], "--tree") == 0) {
            tree_mode = 1;
        } else if (strcmp(argv[i], "--help") == 0 || strcmp(argv[i], "-h") == 0) {
            print_usage(argv[0]);
            return 0;
        } else if (argv[i][0] != '-') {
            filename = argv[i];
        }
    }
    
    /* Afficher la configuration */
    if (filename != NULL) {
        FILE *file = fopen(filename, "r");
        if (file == NULL) {
            fprintf(stderr, "Erreur: Impossible d'ouvrir '%s'\n", filename);
            return 1;
        }
        yyin = file;
        printf("Source: %s\n", filename);
    } else {
        printf("Mode: Interactif (Ctrl+D pour terminer)\n");
    }
    printf("Traitement: %s\n", line_by_line_mode ? "Ligne par ligne" : "Entrée unique");
    printf("Arbre: %s\n", tree_mode ? "Activé" : "Désactivé");
    printf("------------------------------------------------------------\n");
    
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
            printf(">>> NON - %d erreur(s) syntaxique(s)\n", error_count);
        }
    }
    
    /* Afficher/sauvegarder l'arbre */
    if (tree_mode) {
        FILE *tree_file = fopen("syntax_trees.txt", "w");
        
        if (line_by_line_mode && tree_count > 0) {
            printf("\n=== ARBRES SYNTAXIQUES ===\n");
            for (int i = 0; i < tree_count; i++) {
                printf("\n--- Arbre %d ---\n", i + 1);
                print_tree(all_trees[i], 0, 1, "");
                
                if (tree_file) {
                    fprintf(tree_file, "=== Arbre %d ===\n", i + 1);
                    print_tree_to_file(all_trees[i], 0, 1, "", tree_file);
                    fprintf(tree_file, "\n");
                }
                
                free_tree(all_trees[i]);
            }
            free(all_trees);
        } else if (syntax_tree != NULL) {
            printf("\n=== ARBRE SYNTAXIQUE ===\n");
            print_tree(syntax_tree, 0, 1, "");
            
            if (tree_file) {
                print_tree_to_file(syntax_tree, 0, 1, "", tree_file);
            }
            
            free_tree(syntax_tree);
        }
        
        if (tree_file) {
            fclose(tree_file);
            printf("\n>>> Arbres sauvegardés dans 'syntax_trees.txt'\n");
        }
    }
    
    if (filename != NULL && yyin != stdin) {
        fclose(yyin);
    }
    
    return error_count > 0 ? 1 : 0;
}
