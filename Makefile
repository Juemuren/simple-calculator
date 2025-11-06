CC       = gcc
CFLAGS   = 
LEX      = flex
YACC     = bison


calc: calc.tab.c lex.yy.c
	$(CC) $(CFLAGS) -o calc calc.tab.c lex.yy.c -lm

calc.tab.c: calc.y
	$(YACC) -d calc.y

lex.yy.c: calc.l
	$(LEX) calc.l

.PHONY: clean test
clean: 
	rm -f *.tab.h *.tab.c lex.yy.c *.exe

test: calc
	./calc