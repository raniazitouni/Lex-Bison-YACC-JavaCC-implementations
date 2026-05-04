# Template 1: Simple Grammar Checker

## Description
Basic JavaCC grammar that checks if input belongs to the defined LL(1) grammar.
Outputs YES or NO.

## LL(1) Grammar
```
Z       -> Expr EOF
Expr    -> Terme ExprP
ExprP   -> "+" Terme ExprP | "-" Terme ExprP | ε
Terme   -> Facteur TermeP
TermeP  -> "*" Facteur TermeP | "/" Facteur TermeP | ε
Facteur -> NUMBER | "(" Expr ")"
```

## Build & Run
```bash
javacc SimpleGrammar.jj
javac *.java
java SimpleGrammar
```

## Test Examples
|   Input  |   Result  |
|----------|-----------|
| `42`     | YES       |
| `3 + 5`  | YES       |
| `+ 5`    | NO        |
| `3 + + 5`| NO        |
| `(10 - 2) * 4` | YES |