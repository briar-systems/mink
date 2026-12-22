static __attribute__((noinline)) int g(int x) { return x*3+7; }
int f(int);
__attribute__((export_name("run"))) int run(int x) { return g(x) * 100 + f(x); }
