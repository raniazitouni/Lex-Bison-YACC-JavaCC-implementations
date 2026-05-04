# Template 3 : Lecture depuis Fichier

## 📋 Description

Ce template permet de lire les entrées depuis un fichier source avec deux modes:

| Mode | Description |
|------|-------------|
| `--single` | Tout le fichier comme une seule entrée (défaut) |
| `--line` | Chaque ligne testée indépendamment |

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

# Fichier - mode single (défaut)
./parser input.txt

# Fichier - ligne par ligne
./parser input.txt --line

# Aide
./parser --help
```

## 📝 Exemple

**Fichier `input.txt`:**
```
3 + 5
10 * 2
42 42
(1 + 2) * 3
```

**Mode ligne par ligne:**
```bash
$ ./parser input.txt --line
Source: input.txt
Mode: Ligne par ligne
------------------------------------------------------------
Ligne 1: ✓ VALIDE
Ligne 2: ✓ VALIDE
Ligne 3: ✗ INVALIDE
Ligne 4: ✓ VALIDE
------------------------------------------------------------
Résumé: 3 valides, 1 invalides
```

**Mode single:**
```bash
$ ./parser input.txt
Source: input.txt
Mode: Fichier entier
------------------------------------------------------------
Erreur ligne 3: syntax error
------------------------------------------------------------
>>> NON - 1 erreur(s) syntaxique(s) détectée(s)
```

## 📁 Fichiers de Test

- `example.txt` - Expressions valides
- `mixed.txt` - Mix valides/invalides
