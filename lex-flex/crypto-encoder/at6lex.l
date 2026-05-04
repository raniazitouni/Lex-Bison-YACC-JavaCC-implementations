%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char crypt[100] = ""; 
%}

%option noyywrap

%%

a {
    strcat(crypt, "0");
}

b {
    strcat(crypt, "01");
}

c {
    strcat(crypt, "11");
}

\n {
    printf("Result: %s\n", crypt);  
    crypt[0] = '\0';  
}

. ; 

%%

int main(){
    yylex();
    return 0 ; 
}

