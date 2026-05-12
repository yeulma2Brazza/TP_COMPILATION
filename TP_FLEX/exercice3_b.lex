%{
#include <stdio.h>

int max_longueur = 0; // Pour stocker la longueur maximale [cite: 18, 164]
%}

%%
[a-zA-Z0-9_]+ {
    /* yytext contient le mot, yyleng contient sa longueur  */
    if (yyleng > max_longueur) {
        max_longueur = yyleng;
    }
}

.|\n { /* Ignorer les chiffres, espaces et ponctuation [cite: 28] */ }

%%
int main() {
    yylex();
    printf("La longueur du mot le plus long est : %d\n", max_longueur);
    return 0;
}

int yywrap() { return 1; }