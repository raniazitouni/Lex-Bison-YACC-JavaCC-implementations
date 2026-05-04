%{
#include<stdio.h>
%}

%option noyywrap

%% 

"//".*  ;

"/*"([^*]|\*+[^/])*\*+"/" ;

"main"|"if"|"else"|"while"|"do"|"switch"|"while"|"break" {
    fprintf(yyout , "(mot cle , %s)\n",yytext);
}
 
[A-Za-z]([0-9]|[A-Za-z])* {
    fprintf(yyout , "(identificateur , %s)\n" , yytext);
}

[0-9][0-9]* {
    fprintf(yyout , "(constante, %s)\n" , yytext);
}

"<"|"<"|"="|"="|"<"|">"|">"|">"|"="|"+"|"-" {
    fprintf(yyout , "(operator, %s)\n" , yytext);
}

[ \t\n]+      ; 

. ;

%%
int main(int argc, char *argv[]){
    if (argc < 2 ){
        printf("u have to put ficher entree");
        return 1;
    }

    yyin = fopen(argv[1],"r");
    if(!yyin){
        printf("can't open file entree");
        return 1; 
    }

    if(argc >= 3 ){
        yyout=fopen(argv[2],"w");     
    }else {
        yyout = fopen("ul","w");
    }

    if(!yyout){
            printf("can't open file sortie ");
            fclose(yyin);
            return 1; 
    }



    
    yylex();

    fclose(yyin);
    fclose(yyout);

    printf("Traitement termine!");
    return 0 ; 
}
