CC      = gcc
CFLAGS  = 
LEX     = flex
YACC    = bison

OBJS    = calc.tab.o lex.yy.o main.o

calc: $(OBJS)
	$(CC) $(CFLAGS) -o calc $(OBJS) -lm

calc.tab.c: calc.y
	$(YACC) -d calc.y

lex.yy.c: calc.l
	$(LEX) calc.l

%.o: %.c
	$(CC) $(CFLAGS) -c $<

.PHONY: clean test
clean: 
	rm -f *.tab.h *.tab.c lex.yy.c *.exe

test: calc
	./calc