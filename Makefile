TARGET = RespectMenu.prx
all:
	clang++ -target x86_64-scei-ps4 -fPIC -O2 -shared main.cpp -o $(TARGET)
