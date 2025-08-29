# comment
.PHONY: all clean install test
.DEFAULT_GOAL := all
.SUFFIXES:

CC      := gcc
CFLAGS  ?= -Wall -Wextra -O2
LDFLAGS += -lm
PREFIX   = /usr/local
MAX_COUNT = 10
SOURCES := $(wildcard src/*.c)
OBJECTS := $(SOURCES:src/%.c=build/%.o)
TARGET  := build/app
VERSION != git describe --tags --always

ifeq ($(OS),Windows_NT)
    EXT := .exe
else ifdef DEBUG
    CFLAGS += -g -DDEBUG
else
    EXT :=
endif

ifneq ($(strip $(MAX_COUNT)),)
    CFLAGS += -DMAX_COUNT=$(MAX_COUNT)
endif

include config.mk
-include $(OBJECTS:.o=.d)

all: $(TARGET)$(EXT)

$(TARGET)$(EXT): $(OBJECTS) | build
	@echo "Linking $@ version $(VERSION)"
	$(CC) $(OBJECTS) -o $@ $(LDFLAGS)

build/%.o: src/%.c
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

build:
	mkdir -p $@

%.txt: %.in
	sed -e 's/@NAME@/$(NAME)/g' \
	    -e "s|@PREFIX@|$(PREFIX)|" $< > $@

define GREETING
echo "Hello, $(1)!"
endef

greet:
	$(call GREETING,World)
	@for file in $(SOURCES); do \
		echo "Processing $$file"; \
	done

test: all
	./$(TARGET) --test || (echo "failed" && exit 1)

install: all
	install -D -m 755 $(TARGET) $(DESTDIR)$(PREFIX)/bin/app

clean:
	-rm -rf build *.o
