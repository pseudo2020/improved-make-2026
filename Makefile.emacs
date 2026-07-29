# Compiler
CC ?= cc
ETAGS ?= etags

# Target executable
TARGET := myprogram

# Build directories
BUILD := .build

# Build mode
DEBUG ?= 1

# Warning flags
WARNINGS := \
	-Wall \
	-Wextra \
	-Wpedantic \
	-Wshadow \
	-Wconversion \
	-Wstrict-prototypes

# Compiler flags
CFLAGS := $(WARNINGS) -std=c11 -MMD -MP

ifeq ($(DEBUG),1)
	CFLAGS += -g -O0
else
	CFLAGS += -O2
endif

LDFLAGS :=

# Source files
SRCS := $(wildcard *.c)
HDRS := $(wildcard *.h)

# Generated files
OBJS := $(SRCS:%.c=$(BUILD)/%.o)
DEPS := $(OBJS:.o=.d)

# Default target
all: $(TARGET)

# Link executable
$(TARGET): $(OBJS)
	$(CC) $^ -o $@ $(LDFLAGS)

# Compile source files
$(BUILD)/%.o: %.c | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@

# Create build directory
$(BUILD):
	mkdir -p $(BUILD)

# Run the program
run: $(TARGET)
	./$(TARGET)

# Launch GDB
debug: $(TARGET)
	gdb ./$(TARGET)

# Generate Emacs TAGS
tags: TAGS

TAGS: $(SRCS) $(HDRS)
	$(ETAGS) $(SRCS) $(HDRS)

# Clean build artifacts
clean:
	$(RM) -r $(BUILD) $(TARGET) TAGS

# Include generated dependency files
-include $(DEPS)

.PHONY: all run debug clean tags
