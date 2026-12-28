%{
#include <stdio.h>
int count = 0;
%}

%option noyywrap

%%
"int"|"return"|"if"|"else"|"float"|"char"|"void" ;
[a-zA-Z_][a-zA-Z0-9_]* { count++; }
[0-9]+ ;
[ \t\n]+ ;
. ;
%%

int main()
{
    yyin = fopen("input.c", "r");
    if (yyin == NULL) return 1;
    yylex();
    printf("Identifiers = %d\n", count);
    fclose(yyin);
    return 0;
}
