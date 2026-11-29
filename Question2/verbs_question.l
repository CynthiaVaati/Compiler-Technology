
%{
#include<stdio.h>
%}

%%
"is"|"am"|"are"|"were"|"was"|"be"|"being"|"been"|"do"|"does"|"did"|"will"|"would"|"should"|"can"|"could"|"has"|"have"|"had"|"go"    { printf("Verb: %s\n", yytext); }
.|\n    { /* Ignore other characters */ }
%%

int main()
{
    printf("Enter a string:\n");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}
