# This is a comment in Makefile
CC = gcc           # Compiler definition
CFLAGS = -Wall -g  -Ihello # Flags and headers
# The option -I<dir> tells the compiler to add <dir> to the list of directories
# it searches for header files during compilation.
# For example, -Ihello means: "When you see #include <file.h>, also look inside the 'hello/' directory."
# This allows us to keep #include "hello.h" in main.c without writing the full path.

all: main.exe   # Target file with application

# Link object files into executable
main.exe: main.o hello/hello.o
	$(CC) $(CFLAGS) -o main.exe main.o hello/hello.o

# Compilation of main.o depends on main.c and hello/hello.h
main.o: main.c hello/hello.h
	$(CC) $(CFLAGS) -c main.c

# Compilation of hello/hello.o depends on hello/hello.c and hello/hello.h
hello/hello.o: hello/hello.c hello/hello.h
	$(CC) $(CFLAGS) -c hello/hello.c -o hello/hello.o

# Clean the directory from object files and executable
clean:
	rm -f main.o hello/hello.o main.exe
