# Template 2 : Générateur d'Arbre Syntaxique

## 📋 Description

Ce template construit et affiche un **arbre syntaxique** pour l'expression entrée.
L'arbre est également sauvegardé dans un fichier `syntax_tree.txt`.

## 📐 Structure de l'Arbre

Chaque noeud contient:
- `label` : Nom du non-terminal ou token
- `value` : Valeur (pour les feuilles comme NUMBER)
- `children` : Liste des noeuds enfants

## 🔧 Compilation

```bash
bison -d parser.y
flex lexer.l
gcc -o parser parser.tab.c lex.yy.c -lfl
```

## 🚀 Utilisation

```bash
./parser
3 + 5 * 2
[Ctrl+D]
```

## 📝 Exemple de Sortie

Pour l'expression `3 + 5 * 2`:

```
=== ARBRE SYNTAXIQUE ===
Z
└── Expr
    ├── Terme
    │   └── Facteur
    │       └── NUMBER: 3
    └── ExprP
        ├── +
        ├── Terme
        │   ├── Facteur
        │   │   └── NUMBER: 5
        │   └── TermeP
        │       ├── *
        │       └── Facteur
        │           └── NUMBER: 2
```

## 📁 Fichiers Générés

- `syntax_tree.txt` : Arbre syntaxique sauvegardé
