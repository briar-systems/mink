// a function every object defines a copy of, with a frame and so an unwind record

void use(int *);

template <class T> T framed(T x) {
	T held[40];
	held[0] = x;
	use(held);
	return held[1];
}

template int framed<int>(int);
