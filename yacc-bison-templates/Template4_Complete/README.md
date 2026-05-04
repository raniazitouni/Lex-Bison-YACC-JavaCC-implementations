# Template 4 : Parser Complet (Toutes Fonctionnalités)

## 📋 Description

Ce template combine **toutes les fonctionnalités** des templates précédents:

| Fonctionnalité | Description |
|----------------|-------------|
| ✓ Vérification | Affiche OUI/NON selon validité |
| ✓ Arbre syntaxique | Génère et affiche l'AST |
| ✓ Lecture fichier | Depuis fichier ou stdin |
| ✓ Mode ligne | Chaque ligne indépendante |
| ✓ Sauvegarde | Exporte l'arbre en fichier |

## 🔧 Compilation

```bash
bison -d parser.y
flex lexer.l
gcc -o parser parser.tab.c lex.yy.c -lfl
```

## 🚀 Utilisation

```bash
# Mode interactif
./parser

# Fichier simple
./parser input.txt

# Ligne par ligne
./parser input.txt --line

# Avec arbre syntaxique
./parser input.txt --tree

# Combiné
./parser input.txt --line --tree
```

## 📝 Options

| Option | Description |
|--------|-------------|
| `--line` | Traiter chaque ligne indépendamment |
| `--single` | Tout le fichier comme une entrée |
| `--tree` | Générer l'arbre syntaxique |
| `--help` | Afficher l'aide |

## 📝 Exemple

```bash
$ ./parser example.txt --line --tree
============================================================
    TEMPLATE 4: PARSER COMPLET (Toutes Fonctionnalités)
============================================================
Source: example.txt
Traitement: Ligne par ligne
Arbre: Activé
------------------------------------------------------------
Ligne 1: ✓ VALIDE [AST généré]
Ligne 2: ✓ VALIDE [AST généré]
------------------------------------------------------------
Résumé: 2 valides, 0 invalides

=== ARBRES SYNTAXIQUES ===

--- Arbre 1 ---
Z
└── Expr
    └── Terme
        └── Facteur
            └── NUMBER: 3
...
>>> Arbres sauvegardés dans 'syntax_trees.txt'
```

## 📁 Fichiers Générés

- `syntax_trees.txt` : Tous les arbres syntaxiques
