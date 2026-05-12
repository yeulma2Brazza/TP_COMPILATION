%{
#include <stdio.h>
#include <string.h>
char comment_buffer[1024]; // Buffer pour stocker le commentaire multi-lignes
int comment_length = 0;
%}
%x COMMENT

%%
"//".*      { printf("Commentaire sur une ligne : %s\n", yytext); }

"/*"        { BEGIN(COMMENT); comment_length = 0; strcat(comment_buffer, yytext); }

<COMMENT>[^*\n]* { strcat(comment_buffer, yytext); }
<COMMENT>"*"[^/] { strcat(comment_buffer, yytext); }
<COMMENT>"*""/"  { BEGIN(INITIAL); strcat(comment_buffer, yytext); printf("Commentaire multi-lignes : %s\n", comment_buffer); }
<COMMENT>\n      { strcat(comment_buffer, yytext); }
<COMMENT>.       ; // Ignore tout autre caractère dans un commentaire

%%
int main() {
    yylex();
    return 0;
}