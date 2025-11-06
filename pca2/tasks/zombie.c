#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("Fork failed");
        return 1;
    }
    else if (pid == 0) {
        // Child process exits immediately
        printf("Child process exiting. PID = %d\n", getpid());
        return 0;
    }
    else {
        // Parent doesn't call wait(), keeping child in zombie state
        printf("Parent process (PID = %d) created a child (PID = %d)\n", getpid(), pid);
        sleep(20); // Observe zombie process during this time
        wait(NULL); // Reap child later
        printf("Parent collected child. Zombie cleared.\n");
    }

    return 0;
}
