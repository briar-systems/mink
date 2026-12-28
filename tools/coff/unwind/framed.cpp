// a function every object defines a copy of, with a frame and so an unwind record

void use(int *);

template <class T> T framed(T x) {
	T held[40];
	held[0] = x;
	use(held);
	return held[1];
}

template int framed<int>(int);

// the frame section gas gives such a function, which clang writes none of
asm(".section .debug_frame$_Z6framedIiET_S0_,\"dr\"\n"
    ".linkonce discard\n"
    ".Lcie: .long 12, -1, 0x7801, 0x10\n"
    ".long 20\n"
    ".secrel32 .Lcie\n"
    ".quad _Z6framedIiET_S0_, 1\n");
