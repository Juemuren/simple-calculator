%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// 函数声明
void yyerror(const char *s);
int yylex(void);

// 符号表
struct symbol {
    char *name;
    double value;
};

#define MAX_SYMBOLS 100
struct symbol symtab[MAX_SYMBOLS];
int symcount = 0;

// 查找或创建符号
struct symbol *lookup(char *name) {
    for (int i = 0; i < symcount; i++) {
        if (strcmp(symtab[i].name, name) == 0) {
            return &symtab[i];
        }
    }
    // 创建新符号
    struct symbol *sp = &symtab[symcount++];
    sp->name = strdup(name);
    sp->value = 0;
    return sp;
}

// 帮助信息
void print_help() {
    printf("\n");
    printf(".help  - Show this help message\n");
    printf(".exit  - Exit the calculator\n");
    printf("\nOperators:\n");
    printf("  +     - Addition\n");
    printf("  -     - Subtraction\n");
    printf("  *     - Multiplication\n");
    printf("  /     - Division\n");
    printf("  ( )   - Parentheses for grouping\n");
    printf("\nVariables:\n");
    printf("  x = 10        - Assign value 10 to variable x\n");
    printf("  y = x + 5     - Use variables in expressions\n");
    printf("\n");
}

%}



%union {
    double dval;
    char *sval;
}

/* 定义词法分析器返回的token类型 */
%token <dval> NUMBER
%token <sval> VARIABLE
%token NEWLINE

%token ADD SUB MUL DIV
%token LPAREN RPAREN
%token ASSIGN

%token HELP EXIT

/* 定义非终结符的类型 */
%type <dval> expression term factor
%type <dval> statement

/* 运算符优先级和结合性 */
%left ADD SUB
%left MUL DIV
%left UMINUS  /* 单目负号 */

%%

/* 语法规则 */
input:
    | input line
    ;

line:
    NEWLINE             { printf("> "); }
    | statement NEWLINE { printf("= %g\n", $1); printf("> "); }
    | error NEWLINE     { yyerrok; printf("> "); }
    | HELP NEWLINE { print_help(); printf("> "); }
    | EXIT { exit(0); }
    ;

statement:
    expression          { $$ = $1; }
    | VARIABLE ASSIGN expression { 
        struct symbol *sp = lookup($1);
        sp->value = $3;
        $$ = $3;
        free($1);
    }
    ;

expression:
    term                { $$ = $1; }
    | expression ADD term { $$ = $1 + $3; }
    | expression SUB term { $$ = $1 - $3; }
    ;

term:
    factor              { $$ = $1; }
    | term MUL factor   { $$ = $1 * $3; }
    | term DIV factor   { 
        if ($3 == 0.0) {
            yyerror("division by zero");
            YYERROR;
        } else {
            $$ = $1 / $3;
        }
    }
    ;

factor:
    NUMBER              { $$ = $1; }
    | VARIABLE          { 
        struct symbol *sp = lookup($1);
        $$ = sp->value;
        free($1);
    }
    | LPAREN expression RPAREN { $$ = $2; }
    | SUB factor %prec UMINUS { $$ = -$2; }
    ;

%%

/* 错误处理函数 */
void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

/* 主函数 */
int main() {
    printf("Simple Calculator (type '.help' for help)\n");
    printf("> "); 
    return yyparse();
}