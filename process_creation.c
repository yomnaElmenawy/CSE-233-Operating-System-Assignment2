#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
    pid_t pid = fork();

    if (pid < 0) {
        /* fork() failed: print the reason (e.g. too many processes) */
        perror("fork failed");
        return EXIT_FAILURE;
    }

    if (pid == 0) {
        /* Child: fork() returned 0 */
        printf("Child process.  PID: %d, parent PID: %d\n", getpid(), getppid());
        return EXIT_SUCCESS;
    }

    /* Parent: fork() returned the child's PID */
    printf("Parent process. PID: %d, created child PID: %d\n", getpid(), pid);

    /* Wait for the child so it does not become a zombie and its output
       appears before the shell prompt returns. */
    int status;
    waitpid(pid, &status, 0);
    if (WIFEXITED(status)) {
        printf("Child %d finished with exit code %d\n", pid, WEXITSTATUS(status));
    }
    return EXIT_SUCCESS;
}
