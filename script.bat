@echo off
flex lexer.l
gcc lex.yy.c -o analisador-lex.exe
analisador-lex.exe < teste_lexer_dart.txt
pause