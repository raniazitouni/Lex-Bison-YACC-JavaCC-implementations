# Template 2: Syntax Tree Generation with JJTree

## Description
JavaCC grammar integrated with JJTree to generate an abstract syntax tree (AST) for arithmetic expressions. The grammar checks if the input belongs to the defined LL(1) grammar and constructs the corresponding syntax tree.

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
jjtree SyntaxTree.jjt
javacc SyntaxTree.jj
javac *.java
java SyntaxTree
```

## text file result
The program will output the generated syntax tree in a text format, representing the hierarchical structure of the parsed arithmetic expression.


