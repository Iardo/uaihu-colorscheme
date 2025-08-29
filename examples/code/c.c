// comment
/* block comment */
#include <stdio.h>
#include <stdlib.h>
#include "local.h"

#define MAX_SIZE 100
#define SQUARE(x) ((x) * (x))

typedef struct {
    int id;
    char name[32];
    float score;
} User;

enum Color { RED, GREEN = 5, BLUE };

static const char *GREETING = "Hello, \"world\"\n";

static int sum(const int *values, size_t length) {
    int total = 0;
    for (size_t i = 0; i < length; i++) {
        total += values[i];
    }
    return total;
}

int main(int argc, char **argv) {
    User *user = malloc(sizeof(User));
    char letter = 'A';
    unsigned long big = 0xDEADBEEFUL;
    double ratio = 3.14e-2;

    if (user == NULL || argc > MAX_SIZE) {
        return EXIT_FAILURE;
    } else if (letter == '\n') {
        goto cleanup;
    }

    switch (user->id) {
        case 0: printf("%s %d\n", GREETING, SQUARE(5)); break;
        default: break;
    }

    while (big--) { if (big < 10) break; }
cleanup:
    free(user);
    return 0;
}
