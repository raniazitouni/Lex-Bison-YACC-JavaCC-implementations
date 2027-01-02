# Compiler Construction

**Authors:** Rania Zitouni, Sarah Hasnaoui

> Academic module | ESI Algiers — Compilation | 2CS SIQ1 | 2025–2026  
> Tools covered: **Lex/Flex · Bison/YACC · JavaCC**

---

## Overview

This repository covers the practical work done during the **Compilation module** at ESI Algiers, spanning the full compiler front-end pipeline:

```
Source Code
    │
    ▼
┌─────────────────┐
│  Lexical Analysis│  ← Lex/Flex  (tokenizer, pattern matching)
└────────┬────────┘
         │  token stream
         ▼
┌─────────────────┐
│ Syntax Analysis  │  ← Bison/YACC (bottom-up LR)
│  (Bottom-Up LR) │     JavaCC     (top-down LL)
└────────┬────────┘
         │  parse tree / AST
         ▼
┌─────────────────┐
│  Syntax Tree     │  ← JJTree (JavaCC) / Bison actions
└─────────────────┘
```

The repo is organized into **reusable templates** (main content) and **practical exercises** (supporting implementations).

---

## Repository Structure

```
Lex-Bison-YACC-JavaCC-implementations/
│
├── yacc-bison-templates/        # Reusable Bison/Flex parser templates
│   ├── Template1_SimpleGrammar/ # Basic YES/NO grammar checker
│   ├── Template2_SyntaxTree/    # Syntax tree generation
│   ├── Template3_FileInput/     # File input (.src) support
│   └── Template4_Complete/      # All features combined
│
├── javacc-templates/            # Reusable JavaCC parser templates
│   ├── Template1_SimpleGrammar/ # Basic LL(1) checker (.jj)
│   ├── Template2_SyntaxTree/    # AST with JJTree (.jjt)
│   ├── Template3_FileInput/     # File input (.exp), line by line
│   ├── Template3.2_FileInput_SingleMode/ # File input, whole file as one expression
│   └── Template4_Complete/      # All features combined (.jjt)
│
└── lex-flex/                    # Selected Lex/Flex implementations
    ├── crypto-encoder/     # Encoder + decoder using Lex rules
    ├── db-processor/       # Database file processing & field merging
    └── mini-language-lexer/# Complete lexer: keywords, identifiers, operators, constants, comment stripping
```

---

## Highlights

### Reusable Templates (YACC/Bison & JavaCC)

Four progressive templates for each tool, designed as clean starting points for building parsers. Each template adds one layer of complexity on top of the previous. Both sets implement the same LL(1) arithmetic grammar, making direct comparison between a bottom-up (Bison) and top-down (JavaCC) approach straightforward.

**Grammar used across all templates:**

```
Z       → Expr EOF
Expr    → Terme ExprP
ExprP   → '+' Terme ExprP | '-' Terme ExprP | ε
Terme   → Facteur TermeP
TermeP  → '*' Facteur TermeP | '/' Facteur TermeP | ε
Facteur → NUMBER | '(' Expr ')'
```

### Lex/Flex Implementations

**`crypto-encoder`** — A symmetric encoder/decoder pair built entirely with Lex rules:

- `at6lex.l` maps characters → binary codes (`a→0`, `b→01`, `c→11`)
- `decrypt.l` reverses the mapping (`0→a`, `01→b`, `11→c`)

**`db-processor`** — Processes a semicolon-delimited database file:

- Detects and merges Name + Firstname fields
- Replaces specialty codes (`2CSSIQ`, `2CSSID` → `1CS`)

**`mini-language-lexer`** — Complete lexical analyzer for a mini-language:

- Recognizes keywords, identifiers, constants, operators
- Outputs tokens as `(unit_type, value)` pairs
- Strips single-line (`//`) and multi-line (`/* */`) comments

---

## Tools & Requirements

| Tool         | Purpose                 | Install                                              |
| ------------ | ----------------------- | ---------------------------------------------------- |
| **Flex**     | Lexer generator (Lex)   | `sudo apt install flex`                              |
| **Bison**    | Parser generator (YACC) | `sudo apt install bison`                             |
| **GCC**      | C compiler              | `sudo apt install gcc`                               |
| **JavaCC**   | LL(1) parser generator  | [javacc.github.io](https://javacc.github.io/javacc/) |
| **Java JDK** | Required for JavaCC     | `sudo apt install default-jdk`                       |

---

## Quick Start

### Bison/Flex

```bash
# Generate parser and lexer
bison -d parser.y
flex lexer.l

# Compile
gcc -o parser parser.tab.c lex.yy.c

# Run
./parser              # interactive mode
./parser < input.txt  # from file
```

### JavaCC (.jj files)

```bash
javacc Grammar.jj
javac *.java
java Grammar
```

### JavaCC with JJTree (.jjt files — syntax tree)

```bash
jjtree Grammar.jjt
javacc Grammar.jj
javac *.java
java Grammar
```

### Lex only

```bash
flex program.l
gcc -o program lex.yy.c
./program < input.txt
```

---

## Concepts Covered

**Lexical Analysis**

- Regular expressions and finite automata (DFA/NFA)
- Thompson's construction method
- Lex states (`%x`) for context-sensitive tokenization
- Pattern priority and conflict resolution in Lex

**Syntax Analysis — Top-Down LL**

- FIRST and FOLLOW set computation
- LL(1) predictive parsing tables
- Recursive descent parser construction
- Left recursion elimination and left factoring
- JavaCC grammar implementation and JJTree AST generation

**Syntax Analysis — Bottom-Up LR**

- LR(0), SLR(1), LR(1), and LALR(1) item construction
- Parsing table construction (shift/reduce/goto)
- Bison grammar rules and semantic actions
- Ambiguity handling in Bison

---

_École Nationale Supérieure d'Informatique (ESI), Algiers — 2025/2026_  
_2CS SIQ1 — Compilation Module_
