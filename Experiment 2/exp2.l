%{
#include <stdio.h>
%}

%option noyywrap

%%
"int"|"if"|"return"|"else"|"while"|"for"|"float"|"char"|"void" {
    printf("%s\n", yytext);
}
[a-zA-Z_][a-zA-Z0-9_]* ;
[ \t\n]+ ;
. ;
%%

int main()
{
    yyin = fopen("input2.c", "r");
    if (yyin == NULL) return 1;
    yylex();
    fclose(yyin);
    return 0;
}
