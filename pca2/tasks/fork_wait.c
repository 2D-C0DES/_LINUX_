#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    pid_t pid;

    printf("Parent process started. PID = %d\n", getpid());

    pid = fork(); // Create a child process

    if (pid < 0) {
        perror("Fork failed");
        return 1;
    } 
    else if (pid == 0) {
        // Child process
        printf("Child process running. PID = %d, Parent PID = %d\n", getpid(), getppid());
        sleep(2); // Simulate work
        printf("Child process completed.\n");
    } 
    else {
        // Parent process
        printf("Parent waiting for child to finish...\n");
        wait(NULL); // Wait for child to finish
        printf("Parent process resumed after child completed.\n");

	printf("Parent PID is %d and the child PID is %d",getpid(),pid);

    }

    return 0;
}
