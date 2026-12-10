__declspec(dllimport) int vendor_add(int a, int b);

void *__delayLoadHelper2(const void *descriptor, void **slot) {
    return *slot;
}

int start(void) {
    return vendor_add(1, 2);
}
