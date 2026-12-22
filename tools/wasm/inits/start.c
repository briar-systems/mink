// an init function, and a function that reads what it wrote. with CALLS the
// function calls the link's own caller of the init functions first
volatile int written = 1;

__attribute__((constructor)) static void init(void) { written += 41; }

void __wasm_call_ctors(void);

__attribute__((export_name("read"))) int read(int more) {
#ifdef CALLS
    __wasm_call_ctors();
#endif
    return written + more;
}
