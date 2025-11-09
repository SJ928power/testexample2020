#!/bin/bash

# Setup script for Dictionary project on Linux
# This script sets up the project structure and renames files appropriately

set -e  # Exit on error

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$PROJECT_DIR}"

echo "Setting up Dictionary project in: $TARGET_DIR"
cd "$TARGET_DIR"

# Rename CMakeLists files
if [ -f "CMakeLists_Dictionary.txt" ]; then
    echo "Renaming CMakeLists_Dictionary.txt to CMakeLists.txt"
    mv CMakeLists_Dictionary.txt CMakeLists.txt
fi

if [ -f "test/CMakeLists_Dictionary.txt" ]; then
    echo "Renaming test/CMakeLists_Dictionary.txt to test/CMakeLists.txt"
    mv test/CMakeLists_Dictionary.txt test/CMakeLists.txt
fi

if [ -f "standalone/CMakeLists_Dictionary.txt" ]; then
    echo "Renaming standalone/CMakeLists_Dictionary.txt to standalone/CMakeLists.txt"
    mv standalone/CMakeLists_Dictionary.txt standalone/CMakeLists.txt
fi

if [ -f "all/CMakeLists_Dictionary.txt" ]; then
    echo "Renaming all/CMakeLists_Dictionary.txt to all/CMakeLists.txt"
    mv all/CMakeLists_Dictionary.txt all/CMakeLists.txt
fi

# Rename main source file
if [ -f "standalone/source/main_dictionary.cpp" ]; then
    echo "Renaming standalone/source/main_dictionary.cpp to standalone/source/main.cpp"
    mv standalone/source/main_dictionary.cpp standalone/source/main.cpp
fi

# Rename README
if [ -f "README_Dictionary.md" ]; then
    echo "Renaming README_Dictionary.md to README.md"
    mv README_Dictionary.md README.md
fi

# Ensure cmake directory exists and has necessary files
if [ ! -d "cmake" ]; then
    echo "Creating cmake directory"
    mkdir -p cmake
fi

# Check for CPM.cmake
if [ ! -f "cmake/CPM.cmake" ]; then
    echo "Warning: cmake/CPM.cmake not found. It will be downloaded by CMake."
    echo "You can manually download it from: https://github.com/cpm-cmake/CPM.cmake"
fi

# Check for tools.cmake
if [ ! -f "cmake/tools.cmake" ]; then
    echo "Warning: cmake/tools.cmake not found."
    echo "This file is needed for build tools. Please copy it from ModernCppStarter project."
fi

echo ""
echo "Project setup completed!"
echo ""
echo "Next steps:"
echo "1. Ensure cmake/CPM.cmake and cmake/tools.cmake are present"
echo "2. Run: cmake -S . -B build"
echo "3. Run: cmake --build build"
echo ""
echo "To build and run tests:"
echo "  cmake -S test -B build/test"
echo "  cmake --build build/test"
echo "  ./build/test/DictionaryTests"
echo ""
echo "To build and run standalone:"
echo "  cmake -S standalone -B build/standalone"
echo "  cmake --build build/standalone"
echo "  ./build/standalone/Dictionary --help"

