CFLAGS ?= -Wall -Wextra -O0 -g
CC ?= gcc
AR ?= ar

LIB_STATIC = libcircle.a
LIB_SHARED = libcircle.so

OBJS = distance.o area.o circle_area.o
PIC_OBJS = distance.pic.o area.pic.o circle_area.pic.o

.PHONY: all clean run

all: main_static main_dynamic

distance.o: distance.c circle.h
	$(CC) $(CFLAGS) -c -o $@ $<

area.o: area.c circle.h
	$(CC) $(CFLAGS) -c -o $@ $<

circle_area.o: circle_area.c circle.h
	$(CC) $(CFLAGS) -c -o $@ $<

main.o: main.c circle.h
	$(CC) $(CFLAGS) -c -o $@ $<

distance.pic.o: distance.c circle.h
	$(CC) $(CFLAGS) -fPIC -c -o $@ $<

area.pic.o: area.c circle.h
	$(CC) $(CFLAGS) -fPIC -c -o $@ $<

circle_area.pic.o: circle_area.c circle.h
	$(CC) $(CFLAGS) -fPIC -c -o $@ $<

$(LIB_STATIC): $(OBJS)
	$(AR) rcs $@ $^

$(LIB_SHARED): $(PIC_OBJS)
	$(CC) -shared -o $@ $^ -lm

main_static: main.o $(LIB_STATIC)
	$(CC) -o $@ main.o ./$(LIB_STATIC) -lm

main_dynamic: main.o $(LIB_SHARED)
	$(CC) -o $@ main.o -L. -lcircle -Wl,-rpath,'$$ORIGIN' -lm

run: main_dynamic
	./main_dynamic 0 0 3 4

clean:
	rm -f *.o *.a *.so main_static main_dynamic

