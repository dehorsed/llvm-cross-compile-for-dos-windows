all: hello.com

%.com: %.o
	ld.lld -Tcom.ld -o $@ $<

%.o: %.s
	llvm-mc -filetype=obj -triple=i386-pc-msdos -o $@ -g $<

clean:
	rm hello.com
