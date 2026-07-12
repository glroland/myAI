APP_NAME := myAI
BUNDLE_ID := com.leeroland.myAI
BUILD_DIR := target
SCRATCH := --scratch-path $(BUILD_DIR)
DIST_DIR := $(BUILD_DIR)/dist
APP_BUNDLE := $(DIST_DIR)/$(APP_NAME).app

# When only Command Line Tools are installed (no full Xcode.app), `swift test`
# can't locate the Testing framework or its runtime deps on its own: they live
# under the CLT tree instead of the SDK's usual search paths. Point the
# compiler/linker/runtime loader at them explicitly in that case only — a
# machine with full Xcode resolves this natively and needs none of this.
CLT_FRAMEWORKS := /Library/Developer/CommandLineTools/Library/Developer/Frameworks
CLT_LIB := /Library/Developer/CommandLineTools/Library/Developer/usr/lib
NEEDS_CLT_TESTING_FLAGS := $(shell if [ -d "$(CLT_FRAMEWORKS)/Testing.framework" ] && ! xcode-select -p 2>/dev/null | grep -q "Xcode.app"; then echo yes; fi)
ifeq ($(NEEDS_CLT_TESTING_FLAGS),yes)
TEST_FLAGS := -Xswiftc -F -Xswiftc $(CLT_FRAMEWORKS) \
	-Xlinker -F -Xlinker $(CLT_FRAMEWORKS) \
	-Xlinker -rpath -Xlinker $(CLT_FRAMEWORKS) \
	-Xlinker -rpath -Xlinker $(CLT_LIB)
endif

.PHONY: help build release run test clean format package

help:
	@echo "Available targets:"
	@echo "  build    - Build the debug binary (swift build)"
	@echo "  release  - Build the optimized release binary"
	@echo "  run      - Build and run the app (swift run)"
	@echo "  test     - Run the test suite (swift test)"
	@echo "  format   - Format sources with swift format (if installed)"
	@echo "  package  - Assemble a release .app bundle in $(DIST_DIR)/"
	@echo "  clean    - Remove all build artifacts ($(BUILD_DIR)/)"
	@echo ""
	@echo "All compilation and packaging output is written under $(BUILD_DIR)/."

build:
	swift build $(SCRATCH)

release:
	swift build -c release $(SCRATCH)

run:
	swift run $(SCRATCH)

test:
	swift test $(SCRATCH) $(TEST_FLAGS)

format:
	@if swift format --version >/dev/null 2>&1; then \
		swift format --in-place --recursive Sources Tests; \
	else \
		echo "swift format not installed, skipping"; \
	fi

package: release
	@echo "Packaging $(APP_BUNDLE)..."
	rm -rf "$(APP_BUNDLE)"
	mkdir -p "$(APP_BUNDLE)/Contents/MacOS"
	mkdir -p "$(APP_BUNDLE)/Contents/Resources"
	cp "$$(swift build -c release $(SCRATCH) --show-bin-path)/$(APP_NAME)" "$(APP_BUNDLE)/Contents/MacOS/$(APP_NAME)"
	cp Sources/$(APP_NAME)/Info.plist "$(APP_BUNDLE)/Contents/Info.plist"
	printf "APPL????" > "$(APP_BUNDLE)/Contents/PkgInfo"
	@echo "Built $(APP_BUNDLE)"

clean:
	swift package clean $(SCRATCH)
	rm -rf "$(BUILD_DIR)"
