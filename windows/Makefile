LIBPATH ?= /usr/x86_64-w64-mingw32/sys-root/mingw/lib

all: hello.exe

%.exe: %.o
	lld-link /subsystem:console /out:$@ /libpath:$(LIBPATH) /nodefaultlib $< libuser32.a libkernel32.a

%.o: %.s
	llvm-mc -filetype=obj -triple=x86_64-pc-windows-msvc -o $@ -g $<

clean:
	rm hello.exe
