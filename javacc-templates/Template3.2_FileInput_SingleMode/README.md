# Template 3.2 : File Input Reader - Single Mode (ARCHIVED)

## 📌 Purpose

This is the **original version** of Template3 that treats the **entire file as ONE input stream**.

⚠️ **For line-by-line processing, use Template3 instead.**

## 🔧 Behavior

- Reads the entire file content
- Treats newlines as whitespace
- Expects ONE complete expression spanning multiple lines if needed
- Returns YES/NO for the entire file

## 📐 Grammar (LL(1))

```
Z       -> Expr EOF
Expr    -> Terme ExprP
ExprP   -> "+" Terme ExprP | "-" Terme ExprP | ε
Terme   -> Facteur TermeP
TermeP  -> "*" Facteur TermeP | "/" Facteur TermeP | ε
Facteur -> NUMBER | "(" Expr ")"
```

## 🔧 Compilation & Execution

```bash
javacc FileInputGrammar.jj
javac *.java

# Test with file
java FileInputGrammar example.exp

# Test with stdin
java FileInputGrammar
```

## 📝 Example

**Input file (example.exp):**
```
3 + 
5 * 
2
```

**Output:**
```
>>> [example.exp]: YES - Valid!
```

The entire file is treated as: `3 + 5 * 2`

## 🆚 Difference from Template3

| Feature | Template3 (NEW) | Template3.2 (OLD) |
|---------|-----------------|-------------------|
| Processing | Line-by-line | Whole file |
| Output | Result per line | Single YES/NO |
| Use Case | Multiple tests | Single expression |
