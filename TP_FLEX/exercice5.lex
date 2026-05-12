%{
#include <stdio.h>
#include <ctype.h>
int num_ligne = 1;
%}

%%
[0-9]      ; /* Ignore les chiffres */
[a-z]      { printf("%c", toupper(yytext[0])); } /* Minuscule → majuscule */
[A-Z]      { printf("%c", tolower(yytext[0])); } /* Majuscule → minuscule */
.          { printf("%c", yytext[0]); } /* Affiche les autres caractères */
%%
