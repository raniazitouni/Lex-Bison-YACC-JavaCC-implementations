# Template 4: Complete Parser

## Description
Combines all features: Grammar checking, AST generation, File input, Save to file.

## Build & Run
```bash
jjtree CompleteParser.jjt
javacc CompleteParser.jj
javac *.java
java CompleteParser                 # interactive
java CompleteParser program.exp     # file input
```
