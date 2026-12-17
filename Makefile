TARGET = RespectMenu.prx
CC = clang++
CFLAGS = -target x86_64-pc-freebsd12-elf -fPIC -funwind-tables -isysroot $(OO_PS4_TOOLCHAIN) -isystem $(OO_PS4_TOOLCHAIN)/include -O2
LDFLAGS = -m elf_x86_64 -pie --script $(OO_PS4_TOOLCHAIN)/link.x --eh-frame-hdr -L$(OO_PS4_TOOLCHAIN)/lib -lkernel -lc -lc++

all:
	$(CC) $(CFLAGS) -c main.cpp -o main.o
	ld.lld $(LDFLAGS) $(OO_PS4_TOOLCHAIN)/lib/crtlib.o main.o -o RespectMenu.oelf
	$(OO_PS4_TOOLCHAIN)/bin/linux/create-fself -in=RespectMenu.oelf --out=$(TARGET) --lib=$(TARGET) --paid 0x3800000000000011
