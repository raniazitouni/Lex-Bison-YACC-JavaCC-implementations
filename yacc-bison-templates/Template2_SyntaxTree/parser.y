/*
 * ============================================================================
 * TEMPLATE 2: SYNTAX TREE GENERATOR
 * ============================================================================
 * 
 * Ce template génère et affiche un arbre syntaxique pour l'entrée.
 * L'arbre est construit pendant le parsing et affiché à la fin.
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
 *   gcc -o parser parser.tab.c lex.yy.c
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
    char *label;              /* Nom du noeud */
    char *value;              /* Valeur (pour les feuilles) */
    struct Node **children;   /* Tableau d'enfants */
    int num_children;         /* Nombre d'enfants */
} Node;

/* Prototypes */
Node* create_node(const char *label, const char *value);
void add_child(Node *parent, Node *child);
void print_tree(Node *node, int depth, int is_last, char *prefix);
void free_tree(Node *node);
void save_tree_to_file(Node *node, const char *filename);

/* Arbre global */
Node *syntax_tree = NULL;

%}

/* Union pour les valeurs sémantiques */
%union {
    int num;
    char *str;
    struct Node *node;
}

/* Tokens */
%token <num> NUMBER
%token PLUS MINUS TIMES DIVIDE
%token LPAREN RPAREN
%token EOL

/* Types des non-terminaux */
%type <node> Z Expr ExprP Terme TermeP Facteur

/* Point d'entrée */
%start Z

%%

/* ============================================================================
 * RÈGLES DE GRAMMAIRE AVEC CONSTRUCTION DE L'ARBRE
 * ============================================================================ */

Z       : Expr EOL      { 
                            $$ = create_node("Z", NULL);
                            add_child($$, $1);
                            syntax_tree = $$;
                            printf("\n>>> OUI - Parsing réussi!\n\n");
                            printf("=== ARBRE SYNTAXIQUE ===\n");
                            print_tree(syntax_tree, 0, 1, "");
                            
                            /* Sauvegarder dans un fichier */
                            save_tree_to_file(syntax_tree, "syntax_tree.txt");
                            printf("\n>>> Arbre sauvegardé dans 'syntax_tree.txt'\n");
                            
                            free_tree(syntax_tree);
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
 * FONCTIONS DE L'ARBRE SYNTAXIQUE
 * ============================================================================ */

/**
 * Créer un nouveau noeud
 */
Node* create_node(const char *label, const char *value) {
    Node *node = (Node*)malloc(sizeof(Node));
    node->label = strdup(label);
    node->value = value ? strdup(value) : NULL;
    node->children = NULL;
    node->num_children = 0;
    return node;
}

/**
 * Ajouter un enfant à un noeud
 */
void add_child(Node *parent, Node *child) {
    if (child == NULL) return;
    parent->num_children++;
    parent->children = (Node**)realloc(parent->children, 
                                       parent->num_children * sizeof(Node*));
    parent->children[parent->num_children - 1] = child;
}

/**
 * Afficher l'arbre avec indentation
 */
void print_tree(Node *node, int depth, int is_last, char *prefix) {
    if (node == NULL) return;
    
    char *new_prefix = malloc(strlen(prefix) + 8);
    
    /* Afficher le préfixe et le connecteur */
    printf("%s", prefix);
    if (depth > 0) {
        printf("%s", is_last ? "└── " : "├── ");
    }
    
    /* Afficher le noeud */
    if (node->value) {
        printf("%s: %s\n", node->label, node->value);
    } else {
        printf("%s\n", node->label);
    }
    
    /* Construire le préfixe pour les enfants */
    if (depth > 0) {
        sprintf(new_prefix, "%s%s", prefix, is_last ? "    " : "│   ");
    } else {
        strcpy(new_prefix, "");
    }
    
    /* Afficher les enfants */
    for (int i = 0; i < node->num_children; i++) {
        print_tree(node->children[i], depth + 1, 
                   i == node->num_children - 1, new_prefix);
    }
    free(new_prefix);
}

/**
 * Libérer la mémoire de l'arbre
 */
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

/* Variable globale pour le fichier de sortie */
FILE *tree_file = NULL;

/**
 * Afficher l'arbre dans un fichier
 */
void print_tree_to_file(Node *node, int depth, int is_last, char *prefix) {
    if (node == NULL || tree_file == NULL) return;
    
    char *new_prefix = malloc(strlen(prefix) + 8);
    
    fprintf(tree_file, "%s", prefix);
    if (depth > 0) {
        fprintf(tree_file, "%s", is_last ? "└── " : "├── ");
    }
    
    if (node->value) {
        fprintf(tree_file, "%s: %s\n", node->label, node->value);
    } else {
        fprintf(tree_file, "%s\n", node->label);
    }
    
    if (depth > 0) {
        sprintf(new_prefix, "%s%s", prefix, is_last ? "    " : "│   ");
    } else {
        strcpy(new_prefix, "");
    }
    
    for (int i = 0; i < node->num_children; i++) {
        print_tree_to_file(node->children[i], depth + 1, 
                          i == node->num_children - 1, new_prefix);
    }
    free(new_prefix);
}

/**
 * Sauvegarder l'arbre dans un fichier
 */
void save_tree_to_file(Node *node, const char *filename) {
    tree_file = fopen(filename, "w");
    if (tree_file == NULL) {
        fprintf(stderr, "Erreur: Impossible d'ouvrir %s\n", filename);
        return;
    }
    print_tree_to_file(node, 0, 1, "");
    fclose(tree_file);
    tree_file = NULL;
}

/**
 * Gestion des erreurs
 */
void yyerror(const char *s) {
    fprintf(stderr, "\n>>> NON - Erreur syntaxique: %s\n", s);
}

/**
 * Programme principal
 */
int main(int argc, char **argv) {
    printf("============================================================\n");
    printf("    TEMPLATE 2: GÉNÉRATEUR D'ARBRE SYNTAXIQUE\n");
    printf("    Grammaire: Expressions arithmétiques\n");
    printf("============================================================\n");
    printf("Entrez une expression (Ctrl+D pour terminer):\n");
    
    return yyparse();
}
