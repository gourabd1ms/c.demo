#include <assert.h>
#include <string.h>
#include "../src/greet.h"

int main(void) {
    assert(strcmp(greet(), "Hello from C demo!") == 0);
    return 0;
}
