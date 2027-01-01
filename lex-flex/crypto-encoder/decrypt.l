%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char resultat[1000] = "";

/* Ajoute s au résultat s'il reste de la place */
void ajouter(const char *s) {
    if (strlen(resultat) + strlen(s) < sizeof(resultat)) strcat(resultat, s);
}

void ajouter_c(int n) {
    while (n-- > 0) ajouter("c");
}
%}

%option noyywrap
%%

 /* "011" peut être lu "01" + "1" ou "0" + "11" : on regarde le nombre
    de 1 après le 0 pour choisir (pair -> a, impair -> b) */
(11)+ {
    ajouter_c(yyleng / 2);
}

0(11)* {
    ajouter("a");
    ajouter_c((yyleng - 1) / 2);
}

01(11)* {
    ajouter("b");
    ajouter_c((yyleng - 2) / 2);
}

\n {
    printf("Result: %s\n", resultat);  
    resultat[0] = '\0';  
}

. ; 

%%

int main(){
    yylex();
    return 0 ; 
}

