%{
#include <stdio.h>
%}

%%
[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,3} {
    printf("Email valide : %s\n", yytext);
}
[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+ {
    printf("Email invalide (extension manquante ou incorrecte) : %s\n", yytext);
}
.|\n    ; /* Ignore les autres caractères et sauts de ligne */
%%
