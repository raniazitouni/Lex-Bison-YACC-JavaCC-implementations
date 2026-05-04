# YACC/Bison Templates

Ce dossier contient des templates réutilisables pour YACC/Bison.

## Structure

| Template                | Description                      |
| ----------------------- | -------------------------------- |
| Template1_SimpleGrammar | Vérificateur OUI/NON simple      |
| Template2_SyntaxTree    | Génération d'arbre syntaxique    |
| Template3_FileInput     | Lecture depuis fichiers source   |
| Template4_Complete      | Toutes fonctionnalités combinées |

## Outils Requis

- **Bison** : Générateur de parseurs (YACC)
- **Flex** : Générateur de lexers (LEX)
- **GCC** : Compilateur C

## Grammaire LL(1) Utilisée

```
Z       -> Expr EOF
Expr    -> Terme ExprP
ExprP   -> '+' Terme ExprP | '-' Terme ExprP | ε
Terme   -> Facteur TermeP
TermeP  -> '*' Facteur TermeP | '/' Facteur TermeP | ε
Facteur -> NUMBER | '(' Expr ')'
```

## Workflow de Compilation

```bash
# 1. Générer le parser avec Bison
bison -d parser.y

# 2. Générer le lexer avec Flex
flex lexer.l

# 3. Compiler avec GCC
gcc -o parser parser.tab.c lex.yy.c -lfl

# 4. Exécuter
./parser              # Mode interactif
./parser < input.txt  # Depuis fichier
```

## Conventions

- Point d'entrée : `Z` (non-terminal principal)
- Chaque non-terminal LL(1) a sa propre règle
- Les tokens sont définis dans le fichier `.l` (Flex)
