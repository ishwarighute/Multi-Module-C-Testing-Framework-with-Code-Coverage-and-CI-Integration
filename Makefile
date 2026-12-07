# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -Wextra -Iinclude

# Coverage flags
COVERAGE_FLAGS = --coverage

# Directories
SRC_DIR = src
TEST_DIR = tests
BUILD_DIR = build
COVERAGE_DIR = coverage

# Source files
MATH_SRC = $(SRC_DIR)/math_utils.c
STRING_SRC = $(SRC_DIR)/string_utils.c

# Test files
MATH_TEST = $(TEST_DIR)/test_math.c
STRING_TEST = $(TEST_DIR)/test_string.c

# Test executables
MATH_EXEC = $(BUILD_DIR)/test_math
STRING_EXEC = $(BUILD_DIR)/test_string

# Default target
all: test

# Create build directory
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Build math test
$(MATH_EXEC): $(MATH_TEST) $(MATH_SRC) | $(BUILD_DIR)
	$(CC) $(CFLAGS) $(COVERAGE_FLAGS) $(MATH_TEST) $(MATH_SRC) -o $(MATH_EXEC)

# Build string test
$(STRING_EXEC): $(STRING_TEST) $(STRING_SRC) | $(BUILD_DIR)
	$(CC) $(CFLAGS) $(COVERAGE_FLAGS) $(STRING_TEST) $(STRING_SRC) -o $(STRING_EXEC)

# Build all tests
build: $(MATH_EXEC) $(STRING_EXEC)

# Run all tests
test: build
	./$(MATH_EXEC)
	./$(STRING_EXEC)

# Collect coverage data
coverage: test
	gcov -o $(BUILD_DIR) $(SRC_DIR)/math_utils.c
	gcov -o $(BUILD_DIR) $(SRC_DIR)/string_utils.c

# Generate HTML coverage report
report: coverage
	mkdir -p $(COVERAGE_DIR)
	gcovr -r . --filter 'src/' --html-details $(COVERAGE_DIR)/index.html

# Check coverage threshold
check-coverage: report
	gcovr -r . --filter 'src/' --fail-under-line 80

# Clean generated files
clean:
	rm -rf $(BUILD_DIR) $(COVERAGE_DIR) *.gcda *.gcno *.gcov

.PHONY: all build test coverage report check-coverage clean