#include <stdio.h>
#include <stdlib.h>

// 声明外部函数
int yyparse(void);
void yyerror(const char *s);

extern FILE *yyin;

int main(int argc, char **argv) {
    printf("Simple Calculator (type '.help' for help)\n");
    printf("> "); 
    
    // 如果提供了文件名参数，从文件读取，否则从标准输入读取
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            fprintf(stderr, "Error: cannot open file %s\n", argv[1]);
            return 1;
        }
    }
    
    return yyparse();
}
