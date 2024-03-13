all: hello
hello: 
	gcc -o hello hello.c
run: hello
	./hello
clean:
	rm -f hello
	
