APP_NAME = Molecule
BUILD_DIR = build
APP_DIR = $(BUILD_DIR)/$(APP_NAME).app
CONTENTS_DIR = $(APP_DIR)/Contents
MACOS_DIR = $(CONTENTS_DIR)/MacOS
SRC = src/main.m

.PHONY: all macos clean run

all: macos

macos: $(MACOS_DIR)/$(APP_NAME) $(CONTENTS_DIR)/Info.plist

$(MACOS_DIR)/$(APP_NAME): $(SRC)
	mkdir -p $(MACOS_DIR)
	clang -fobjc-exceptions -Wall -Wextra -Wno-deprecated-declarations -ObjC $(SRC) -framework Cocoa -o $@

$(CONTENTS_DIR)/Info.plist:
	mkdir -p $(CONTENTS_DIR)
	printf '%s\n' \
	'<?xml version="1.0" encoding="UTF-8"?>' \
	'<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">' \
	'<plist version="1.0">' \
	'<dict>' \
	'  <key>CFBundleExecutable</key>' \
	'  <string>$(APP_NAME)</string>' \
	'  <key>CFBundleIdentifier</key>' \
	'  <string>dev.local.$(APP_NAME)</string>' \
	'  <key>CFBundleName</key>' \
	'  <string>$(APP_NAME)</string>' \
	'  <key>CFBundlePackageType</key>' \
	'  <string>APPL</string>' \
	'  <key>CFBundleVersion</key>' \
	'  <string>1</string>' \
	'  <key>NSHighResolutionCapable</key>' \
	'  <true/>' \
	'</dict>' \
	'</plist>' > $@

run: macos
	open $(APP_DIR)

clean:
	rm -rf $(BUILD_DIR) obj
