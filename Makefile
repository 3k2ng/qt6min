PREFIX ?= $(HOME)/.local
BUILD_TYPE ?= Debug
BUILD_DIR = build/$(BUILD_TYPE)

install uninstall: BUILD_TYPE = Release

all:
	@test -f $(BUILD_DIR)/CMakeCache.txt || cmake -S . -B $(BUILD_DIR) -DCMAKE_BUILD_TYPE=$(BUILD_TYPE)
	cmake --build $(BUILD_DIR)

run: all
	./$(BUILD_DIR)/qt6min

install: all
	cmake --install $(BUILD_DIR) --prefix $(PREFIX)

uninstall:
	@test -f $(BUILD_DIR)/install_manifest.txt || { echo "nothing installed from $(BUILD_DIR)"; exit 1; }
	xargs rm -f < $(BUILD_DIR)/install_manifest.txt
	rm -f $(BUILD_DIR)/install_manifest.txt

clean:
	rm -rf build

.PHONY: all run install uninstall clean
