/* definitions a loader takes one of for every image: a weak variable and a
 * weak function defined here, a weak function a library offers, and a strong
 * one defined here that the library offers weakly. */
__attribute__((weak)) int shared = 1;
int *pointer = &shared;

extern int offered(void);

int replaced(void) {
    return 3;
}

__attribute__((weak)) int called(void) {
    return shared;
}

int use(void) {
    return called() + offered() + *pointer;
}
