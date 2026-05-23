APP_NAME = Molecule
BUILD_DIR = build
APP_DIR = $(BUILD_DIR)/$(APP_NAME).app
CONTENTS_DIR = $(APP_DIR)/Contents
MACOS_DIR = $(CONTENTS_DIR)/MacOS
RESOURCES_DIR = $(CONTENTS_DIR)/Resources
SRC = src/main.m
ICON_TOOL = $(BUILD_DIR)/make_icon
ICONSET_DIR = $(BUILD_DIR)/$(APP_NAME).iconset
APP_ICON = $(BUILD_DIR)/$(APP_NAME).icns

.PHONY: all macos clean run

all: macos

macos: $(MACOS_DIR)/$(APP_NAME) $(CONTENTS_DIR)/Info.plist $(RESOURCES_DIR)/$(APP_NAME).icns

$(MACOS_DIR)/$(APP_NAME): $(SRC)
	mkdir -p $(MACOS_DIR)
	clang -fobjc-exceptions -Wall -Wextra -Wno-deprecated-declarations -ObjC $(SRC) -framework Cocoa -o $@

$(ICON_TOOL): tools/make_icon.m
	mkdir -p $(BUILD_DIR)
	clang -fobjc-exceptions -Wall -Wextra -Wno-deprecated-declarations -ObjC $< -framework Cocoa -o $@

$(APP_ICON): $(ICON_TOOL) tools/pngs_to_icns.py
	rm -rf $(ICONSET_DIR)
	$(ICON_TOOL) $(ICONSET_DIR)
	python3 tools/pngs_to_icns.py $(ICONSET_DIR) $@

$(RESOURCES_DIR)/$(APP_NAME).icns: $(APP_ICON)
	mkdir -p $(RESOURCES_DIR)
	cp $(APP_ICON) $@

$(CONTENTS_DIR)/Info.plist: Makefile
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
	'  <key>CFBundleIconFile</key>' \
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
