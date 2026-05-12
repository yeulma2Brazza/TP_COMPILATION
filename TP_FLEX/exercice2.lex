%{
#include <stdio.h>
%}

%%
[aeiouyAEIOUY]   ; /* Ignore les voyelles */
.                          { putchar(yytext[0]); } /* Affiche les autres caractères */
%%
