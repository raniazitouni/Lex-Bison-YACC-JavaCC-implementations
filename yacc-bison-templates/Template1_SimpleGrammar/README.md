# Template 1 : Vérificateur de Grammaire Simple (OUI/NON)

## 📋 Description

Ce template vérifie si une entrée appartient à la grammaire définie.
- Affiche **OUI** si l'entrée est syntaxiquement correcte
- Affiche **NON** si erreur syntaxique

## 📐 Grammaire LL(1)

```
Z       -> Expr EOF
Expr    -> Terme ExprP
ExprP   -> '+' Terme ExprP | '-' Terme ExprP | ε
Terme   -> Facteur TermeP
TermeP  -> '*' Facteur TermeP | '/' Facteur TermeP | ε
Facteur -> NUMBER | '(' Expr ')'
```

## 📁 Fichiers

| Fichier | Description |
|---------|-------------|
| `parser.y` | Grammaire Bison (règles syntaxiques) |
| `lexer.l` | Lexer Flex (définition des tokens) |

## 🔧 Compilation

```bash
# Générer le parser
bison -d parser.y
flex lexer.l
gcc -o parser parser.tab.c lex.yy.c -lfl
```

## 🚀 Utilisation

```bash
# Mode interactif
./parser
3 + 5 * 2
[Ctrl+D]

# Depuis stdin
echo "3+5*2" | ./parser

# Depuis fichier
./parser < input.txt
```

## 📝 Exemple

**Entrée valide:**
```
3 + 5 * 2
>>> OUI - L'entrée appartient à la grammaire!
```

**Entrée invalide:**
```
3 + + 5
>>> NON - Erreur syntaxique: syntax error
```
