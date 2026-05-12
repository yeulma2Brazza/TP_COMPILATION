%{
#include <stdio.h>
#include <string.h>

void remplacer_ville(char *p, const char *remplacement) {
    while (*p) {
        if (strncmp(p, "ville", 5) == 0) {
            printf("%s", remplacement);
            p += 5;
        } else {
            putchar(*p);
            p++;
        }
    }
}
%}

%%
^a.*ville.* { remplacer_ville(yytext, "rimouski"); }
^b.*ville.* { remplacer_ville(yytext, "levis"); }
^c.*ville.* { remplacer_ville(yytext, "quebec"); }
.|\n         { ECHO; }
%%

int main() {
    yylex();
    return 0;
}

int yywrap() { return 1; }
