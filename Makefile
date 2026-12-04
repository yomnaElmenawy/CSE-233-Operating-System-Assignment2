CC      = gcc
CFLAGS  = -Wall -Wextra -std=c99 -D_POSIX_C_SOURCE=200809L
PROGRAMS = process_creation linker_example loader_example

.PHONY: all run clean

all: $(PROGRAMS)

# Exercise 1: fork()
process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o $@

# Exercise 5: the linker combines two source files into one executable
linker_example: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o $@

# Exercise 6: the loader pulls in shared libraries at run time
loader_example: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o $@

run: all
	@echo "=== All Lab 5 examples ==="
	@echo "1. fork() example:"
	./process_creation
	@printf "\n2. Linker example:\n"
	./linker_example
	@printf "\n3. Loader example:\n"
	./loader_example
	ldd ./loader_example

clean:
	rm -f $(PROGRAMS) output_program simple_program
