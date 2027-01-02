%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char resultat[1000] = "";

/* Ajoute s au résultat s'il reste de la place */
void ajouter(const char *s) {
    if (strlen(resultat) + strlen(s) < sizeof(resultat)) strcat(resultat, s);
}
%}

%option noyywrap

%%

a {
    ajouter("0");
}

b {
    ajouter("01");
}

c {
    ajouter("11");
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

