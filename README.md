# Multi-Module C Testing Framework with Code Coverage and CI Integration

## 1. Project Description

This project is a multi-module C testing framework designed to automate the compilation and execution of test programs.

It uses GCC for compilation, GNU Make for build automation, gcov for code coverage analysis, and gcovr for generating HTML coverage reports.

## 2. Objectives

- Organize source code and test files into separate directories.
- Create a Makefile to automate compilation and testing.
- Integrate gcov to collect code coverage data.
- Generate HTML coverage reports.
- Integrate Continuous Integration (CI) using GitHub Actions.
- Ensure minimum 80% code coverage.

## 3. Technologies Used

- C Programming Language
- GCC Compiler
- GNU Make
- gcov
- gcovr
- HTML
- GitHub Actions
- Visual Studio Code

## 4. Project Modules

1. Math Utilities
2. String Utilities
3. Math Test Module
4. String Test Module

## 5. Project Structure

```text
C_TESTING/
├── include/
├── src/
├── tests/
├── coverage/
├── .github/
│   └── workflows/
├── Makefile
├── README.md
└── .gitignore
```

## 6. Execution Commands

Build the project:

    make build

Run tests:

    make test

Collect coverage:

    make coverage

Generate HTML report:

    make report

Check 80% coverage:

    make check-coverage

Clean generated files:

    make clean

## 7. Expected Output

The framework executes multiple test modules and generates code coverage reports.

The CI workflow checks whether the project achieves the minimum required 80% code coverage.

## 8. Conclusion

This project provides an automated testing framework for C programs with multiple test modules, code coverage analysis, HTML reporting, and Continuous Integration.