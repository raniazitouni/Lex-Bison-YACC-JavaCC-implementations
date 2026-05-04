%{
#include <stdio.h>
#include <string.h>
int champ = 0;
%}

%option noyywrap
/*when u find urself using cond of champ this mean u have to use states */
%%

^[A-Z][A-Z ]+ {
    /* Premier champ: NOM */
    champ = 1;
    fprintf(yyout, "%s", yytext);
}

[A-Z][A-Z]+; {
    /* PRENOM après le point-virgule */
    if (champ == 1) {
        /* Remplacer ; par espace entre NOM et PRENOM */
        fprintf(yyout, " %s", yytext + 1);
        champ = 2;
    } else {
        fprintf(yyout, "%s", yytext);
    }
}

;[0-9]+\/[0-9]+ {
    /* MATRICULE (commence par ; ex: ;11/1954) */
    if (champ == 2) {
        /* Après le PRENOM, garder le ; */
        fprintf(yyout, "%s", yytext);
        champ = 3;
    } else {
        fprintf(yyout, "%s", yytext);
    }
}

;2CS(SIQ|SID|SIT|SIL) {
    /* Remplacer les spécialités par 1CS */
    fprintf(yyout, ";1CS");
    champ = 4;
}

;[^;\n]+ {
    /* Ignorer tout le reste après la spécialité (modules et notes) */
    if (champ >= 4) {
       /* rien */
    } else {
        fprintf(yyout, "%s", yytext);
    }
}

\n {
    fprintf(yyout, "\n");
    champ = 0;
}

. {
    /* Autres caractères */
    if (champ < 4) {
        fprintf(yyout, "%s", yytext);
    }
}

%%

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <fichier_entree> [fichier_sortie]\n", argv[0]);
        return 1;
    }
    
    /* Ouvrir le fichier d'entrée */
    yyin = fopen(argv[1], "r");
    if (!yyin) {
        printf("Erreur: impossible d'ouvrir %s\n", argv[1]);
        return 1;
    }
    
    /* Ouvrir le fichier de sortie */
    if (argc >= 3) {
        yyout = fopen(argv[2], "w");
    } else {
        yyout = fopen("sortie.bd", "w");
    }
    
    if (!yyout) {
        printf("Erreur: impossible de créer le fichier de sortie\n");
        fclose(yyin);
        return 1;
    }
    
    yylex();
    
    fclose(yyin);
    fclose(yyout);
    printf("Traitement termine! Fichier sortie cree.\n");
    
    return 0;
}

/* UTILISATION:
   
   1. Compilation:
      flex analyseur.l
      gcc lex.yy.c -o analyseur -lfl
   
   2. Un seul fichier:
      ./analyseur entree.bd sortie.bd
      ou
      ./analyseur entree.bd
   
   3. Plusieurs fichiers sans boucle:
      ./analyseur entree.bd sortie1.bd && ./analyseur entree2.bd sortie2.bd && ./analyseur entree3.bd sortie3.bd
      
   Exemple d'entrée:
   TALIB ILAM;TILMID;11/1954;2CSSIQ;Algorithmique;15.5;Structures de données;14.0
   
   Sortie attendue:
   TALIB ILAM TILMID;11/1954;1CS
*/