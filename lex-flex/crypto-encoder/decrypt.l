%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char crypt[100] = ""; 
%}

%option noyywrap
/* order is important */
%%

11 {
    strcat(crypt, "c");
}
01 {
    strcat(crypt, "b");
}

0 {
    strcat(crypt, "a");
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

