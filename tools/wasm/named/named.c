// functions exported under names their symbols do not have, one under the
// name the link would write its call of the init functions as
volatile int written = 1;

__attribute__((constructor)) static void init(void) { written += 41; }

__attribute__((export_name("shown"))) int hidden_read(int more) { return written + more; }

__attribute__((export_name("_initialize"))) void begin(void) { written += 1; }
