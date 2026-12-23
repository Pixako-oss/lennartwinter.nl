ASMONLY ?= asmonly
LIBRARY := $(ASMONLY)/build/libasmonly.a
SOURCES := $(wildcard src/*.asm src/*/*.asm)
HEADERS := $(wildcard src/*.inc src/*/*.inc assets/*/* $(ASMONLY)/include/*.inc)
OBJECTS := $(SOURCES:src/%.asm=build/%.o)
PORT ?= 8080
checksum = $(shell cat $(sort $(1)) | cksum | cut -d ' ' -f 1)
VERSIONS := -DASSET_VERSION=$(call checksum,$(wildcard assets/*/*)) -DSTYLE_VERSION=$(call checksum,src/style.asm $(wildcard assets/*/*))

all: build/website

build/website: $(OBJECTS) $(LIBRARY)
	ld -z noexecstack -o $@ $(OBJECTS) $(LIBRARY)

$(LIBRARY): FORCE | $(ASMONLY)/Makefile
	$(MAKE) -C $(ASMONLY)

build/%.o: src/%.asm $(HEADERS) Makefile | $(ASMONLY)/Makefile
	@mkdir -p $(@D)
	nasm -f elf64 -I $(ASMONLY)/include/ -I src/ $(VERSIONS) -o $@ $<

asmonly/Makefile:
	git submodule update --init asmonly

run: all
	./build/website $(PORT)

clean:
	rm -rf build
	$(MAKE) -C $(ASMONLY) clean

FORCE:

.PHONY: all run clean FORCE
