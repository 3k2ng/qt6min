PREFIX ?= $(HOME)/.local
BUILD_TYPE ?= Debug

all: build/CMakeCache.txt
	cmake --build build

build/CMakeCache.txt:
	cmake -S . -B build -DCMAKE_BUILD_TYPE=$(BUILD_TYPE)

run: all
	./build/qt6min

install: all
	cmake --install build --prefix $(PREFIX)

uninstall:
	@test -f build/install_manifest.txt || { echo "nothing installed from this build"; exit 1; }
	xargs rm -f < build/install_manifest.txt
	rm -f build/install_manifest.txt

clean:
	rm -rf build

.PHONY: all run install uninstall clean
