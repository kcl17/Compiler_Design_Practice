# Compiler_Design_Practice
This repo contains some basic programs for compiler design

## For lex files

```
# Compile
flex validator.l
gcc lex.yy.c -o validator

# Interactive mode
./validator

# Validate from file
./validator expressions.txt
```

## For YACC files 

```
# Compile
yacc -d expr_validator.y
lex expr_validator.l
gcc y.tab.c lex.yy.c -o expr_validator -ll

# Run
./expr_validator
```