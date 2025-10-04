%option noyywrap
%{
    #include <stdio.h>
%}

/* start condition para comentário multilinha */
%x COMMENT

/* DEFINICOES */
LETRA   [A-Za-z]
DIGITO  [0-9]

/* lista de palavras reservadas */
KEYWORD (abstract|as|assert|async|await|base|break|case|catch|class|const|continue|covariant|default|deferred|do|dynamic|else|enum|export|extends|extension|external|factory|false|final|finally|for|Function|get|hide|if|implements|import|in|interface|is|late|library|mixin|new|null|of|on|operator|part|required|rethrow|return|sealed|set|show|static|super|switch|sync|this|throw|true|try|type|typedef|var|void|when|with|while|yield|int|double|num|BigInt|String|bool|List|Set|Map|Iterable|Runes|Symbol|Record|Object|Never|Null|print|stdin\.readLineSync)

/* identificador: começa com letra ou underscore, continua com letra/dígito/underscore */
VARIAVEL ({LETRA}|_)(({LETRA}|{DIGITO}|_)*) 

%%
[ \t\r\n ]+                  { /* ignora espaços e quebras de linha */ }
"//".*                       { printf("comentario de uma linha: %s\n", yytext); }
\/\/.*                       { printf("comentario de uma linha: %s\n", yytext); }
"/*"                         { BEGIN(COMMENT); /* não imprimimos ainda */ }
<COMMENT>"*/"                { BEGIN(INITIAL); printf("comentario de multiplas linhas\n"); }
<COMMENT>[^*]+               { /* dentro do comentário: consome texto */ }
<COMMENT>"*"+[^*/]*          { /* consome sequências de '*' seguidas */ }

{DIGITO}+"."{DIGITO}+        { printf("Decimal: %s\n", yytext); }
{DIGITO}+                    { printf("Inteiro: %s\n", yytext); }

{KEYWORD}                    { printf("Palavra reservada: %s\n", yytext); }
{VARIAVEL}                   { printf("Variavel: %s\n", yytext); }

"++"                         { printf("operador de incremento: %s\n", yytext); }
"--"                         { printf("operador de decremento: %s\n", yytext); }
"~/"                         { printf("operador de divisao inteira: %s\n", yytext); }
"!="                         { printf("operador de diferenca: %s\n", yytext); }
"=="                         { printf("operador de igualdade: %s\n", yytext); }
"<="                         { printf("operador de menor ou igual que: %s\n", yytext); }
">="                         { printf("operador de maior ou igual que: %s\n", yytext); }
"&&"                         { printf("operador logico AND: %s\n", yytext); }
"||"                         { printf("operador logico OR: %s\n", yytext); }
"<<"                         { printf("operador de deslocamento para a esquerda: %s\n", yytext); }
">>"                         { printf("operador de deslocamento para a direita: %s\n", yytext); }
">>>"                        { printf("operador de deslocamento para a direita sem sinal: %s\n", yytext); }

"+"                          { printf("operador de soma: %s\n", yytext); }
"-"                          { printf("operador de subtracao: %s\n", yytext); }
"*"                          { printf("operador de multiplicacao: %s\n", yytext); }
"/"                          { printf("operador de divisao: %s\n", yytext); }
"%"                          { printf("operador de modulo: %s\n", yytext); }
"="                          { printf("operador de atribuicao: %s\n", yytext); }
"<"                          { printf("operador de menor que: %s\n", yytext); }
">"                          { printf("operador de maior que: %s\n", yytext); }
"!"                          { printf("operador de negacao: %s\n", yytext); }

"("                          { printf("abre parenteses: %s\n", yytext); }
")"                          { printf("fecha parenteses: %s\n", yytext); }
"{"                          { printf("abre chaves: %s\n", yytext); }
"}"                          { printf("fecha chaves: %s\n", yytext); }
"["                          { printf("abre colchetes: %s\n", yytext); }
"]"                          { printf("fecha colchetes: %s\n", yytext); }

"&"                          { printf("operador de bitwise AND: %s\n", yytext); }
"|"                          { printf("operador de bitwise OR: %s\n", yytext); }
"^"                          { printf("operador de bitwise XOR: %s\n", yytext); }

";"                          { printf("ponto e virgula: %s\n", yytext); }
","                          { printf("virgula: %s\n", yytext); }

.                            { printf("Outro: %s\n", yytext); }

%%

int main(void){
    yylex();
    return 0;
}
