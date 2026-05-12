%{
#include <stdio.h>
#include <stdlib.h>
int max = 0;
%}

%%
[0-9]+    {
    int val = atoi(yytext);
    if (val > max) max = val;
}
.        ; /* Ignore les autres caractères */
%%
int main() {
    yylex();
    printf("Plus grande valeur : %d\n", max);
    return 0;
}
