
%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <limits.h>
int yylex(void);
void yyerror(const char *s);

int yywrap(void);

int invalid_expression = 0;
int degree_mode = 1;
double ans =0;
double calculate_factorial(double n)
{
    if (n < 0 || n != floor(n)) {
        yyerror("Factorial requires a non-negative integer");
        return 0;
    }

    double result = 1;

    for (int i = 1; i <= (int)n; i++) {
        result *= i;
    }

    return result;
}
%}

%union {
    double num;
}

%token <num> NUMBER
%token ANS
%token FACTORIAL
%token SIN COS TAN LOG SQRT
%token DEG RAD
%token PLUS MINUS MULTIPLY DIVIDE POWER MODULO
%token LPAREN RPAREN INVALID

%type <num> expression

%left PLUS MINUS
%left MULTIPLY DIVIDE MODULO
%right UMINUS
%right POWER
%left factorial

%%

input:
      /* empty */
    | input expression '\n' {
          if (!invalid_expression) 
         {
            printf("Result = %g\n", $2);
            ans = $2;
         }
          invalid_expression = 0;
      }
| input DEG '\n' {
      degree_mode = 1;
      printf("Mode changed to DEG\n");
  }
| input RAD '\n' {
      degree_mode = 0;
      printf("Mode changed to RAD\n");
  }
    | input error '\n' {
          printf("Invalid expression!\n");
          invalid_expression = 0;
          yyerrok;
      }
    ;

expression:
      NUMBER                  { $$ = $1; }
     | ANS {
      $$ = ans;
     }
    | expression PLUS expression
                                { $$ = $1 + $3; }
    | expression MINUS expression
                                { $$ = $1 - $3; }
    | expression FACTORIAL
              {
                   $$ = calculate_factorial($1);
              }
    | expression MULTIPLY expression
                                { $$ = $1 * $3; }
    | expression DIVIDE expression {
          if ($3 == 0) {
              yyerror("Division by zero");
              $$ = 0;
          } else {
              $$ = $1 / $3;
          }
      }
    | expression POWER expression
                                { $$ = pow($1, $3); }
    | expression MODULO expression {
          if ($3 == 0) {
              yyerror("Modulo by zero");
              $$ = 0;
          } else {
              $$ = fmod($1, $3);
          }
      }
    | MINUS expression %prec UMINUS
                                { $$ = -$2; }
    | LPAREN expression RPAREN { $$ = $2; }
    | SIN LPAREN expression RPAREN
    {
        $$ = degree_mode ? sin($3 * M_PI / 180.0) : sin($3);
    }
    | COS LPAREN expression RPAREN
    {
        $$ = degree_mode ? cos($3 * M_PI / 180.0) : cos($3);
    }
    | TAN LPAREN expression RPAREN
    {
        $$ = degree_mode ? tan($3 * M_PI / 180.0) : tan($3);
    }
    | LOG LPAREN expression RPAREN
                                {
                                    if ($3 <= 0) {
                                        yyerror("Invalid logarithm");
                                        $$ = 0;
                                    } else {
                                        $$ = log10($3);
                                    }
                                }
    | SQRT LPAREN expression RPAREN
                                {
                                    if ($3 < 0) {
                                        yyerror("Invalid square root");
                                        $$ = 0;
                                    } else {
                                        $$ = sqrt($3);
                                    }
                                }
    ;

%%

void yyerror(const char *s)
{
    printf("Error: %s\n", s);
    invalid_expression = 1;
}

int main(void)
{
    printf("Smart Scientific Calculator\n");
    printf("Enter expressions (Ctrl+D to exit)\n");

    yyparse();

    return 0;
}
