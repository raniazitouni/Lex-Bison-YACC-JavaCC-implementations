# JavaCC Templates

This folder contains 4 template examples demonstrating different JavaCC capabilities.

## Important Rules (from documentation)

1. **All non-terminals of LL(1) grammar must have their own function** - No shortcuts allowed!
2. **First non-terminal is called `Z()`** - Not `Start()`
3. Each production rule becomes a separate method

## Templates

| Template                                              | Description                  | File Type |
| ----------------------------------------------------- | ---------------------------- | --------- |
| [Template1_SimpleGrammar](./Template1_SimpleGrammar/) | Basic YES/NO grammar checker | `.jj`     |
| [Template2_SyntaxTree](./Template2_SyntaxTree/)       | AST generation with JJTree   | `.jjt`    |
| [Template3_FileInput](./Template3_FileInput/)         | File input (.exp) support    | `.jj`     |
| [Template4_Complete](./Template4_Complete/)           | All features combined        | `.jjt`    |

## Build Commands

### For `.jj` files:

```bash
javacc Grammar.jj
javac *.java
java Grammar
```

### For `.jjt` files:

```bash
jjtree Grammar.jjt
javacc Grammar.jj
javac *.java
java Grammar
```

## LL(1) Grammar Example

All templates use this LL(1) grammar structure:

```
Z       -> Expr EOF
Expr    -> Terme ExprP
ExprP   -> "+" Terme ExprP | "-" Terme ExprP | ε
Terme   -> Facteur TermeP
TermeP  -> "*" Facteur TermeP | "/" Facteur TermeP | ε
Facteur -> NUMBER | "(" Expr ")"
```
