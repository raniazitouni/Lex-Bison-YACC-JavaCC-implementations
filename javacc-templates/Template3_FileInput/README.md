# Template 3: File Input Reader

## Description
Demonstrates reading input from .exp files instead of standard input.

## Build & Run
```bash
javacc FileInputGrammar.jj
javac *.java
java FileInputGrammar                     # stdin
java FileInputGrammar input.exp           # single file
java FileInputGrammar test1.exp test2.exp # multiple files
```
