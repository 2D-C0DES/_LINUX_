#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        return 1;
    }
    else if (pid == 0) {
        // Child process
        printf("Child process started. PID = %d, Parent PID = %d\n", getpid(), getppid());
        sleep(5); // Wait to let parent exit
        printf("Child process after sleep. New Parent PID = %d (adopted by init)\n", getppid());
    }
    else {
        // Parent process exits early
        printf("Parent process (PID = %d) exiting before child.\n", getpid());
    }

    return 0;
}
