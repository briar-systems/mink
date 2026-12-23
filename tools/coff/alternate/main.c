#pragma comment(linker, "/alternatename:hook=default_hook")
int hook(void);
int start(void) { return hook(); }
