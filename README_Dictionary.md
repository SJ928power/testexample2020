# Dictionary - C++ Dictionary Class Library

A modern C++ dictionary class template library implemented following ModernCppStarter project structure and coding style.

## Features

- Template-based dictionary class supporting any key-value types
- Efficient operations: insert, get, remove, contains
- Iterator support for range-based for loops
- Type aliases for commonly used dictionary types
- Comprehensive test coverage
- Modern C++17 features
- CMake-based build system

## Project Structure

```
.
├── CMakeLists.txt          # Main CMake configuration
├── include/
│   └── dictionary/
│       └── dictionary.h    # Dictionary class header
├── source/
│   └── dictionary.cpp      # Dictionary class implementation
├── test/
│   ├── CMakeLists.txt      # Test configuration
│   └── source/
│       └── dictionary.cpp  # Unit tests
├── standalone/
│   ├── CMakeLists.txt      # Standalone executable configuration
│   └── source/
│       └── main.cpp        # Example program
└── cmake/
    ├── CPM.cmake           # Dependency management
    └── tools.cmake         # Build tools
```

## Usage

### Basic Usage

```cpp
#include <dictionary/dictionary.h>
#include <iostream>

int main() {
    dictionary::Dictionary<std::string, std::string> dict;
    
    // Insert key-value pairs
    dict.insert("hello", "world");
    dict.insert("foo", "bar");
    
    // Get values
    auto value = dict.get("hello");
    if (value.has_value()) {
        std::cout << value.value() << std::endl;  // Output: world
    }
    
    // Check if key exists
    if (dict.contains("foo")) {
        std::cout << "Key exists!" << std::endl;
    }
    
    // Remove a key
    dict.remove("foo");
    
    // Iterate over dictionary
    for (const auto& pair : dict) {
        std::cout << pair.first << " -> " << pair.second << std::endl;
    }
    
    return 0;
}
```

### Type Aliases

```cpp
using namespace dictionary;

// String to string dictionary
StringDictionary string_dict;
string_dict.insert("key", "value");

// String to int dictionary
IntDictionary int_dict;
int_dict.insert("count", 42);
```

## Building

### Prerequisites

- CMake 3.14 or higher
- C++17 compatible compiler (GCC 7+, Clang 5+, MSVC 2017+)

### Build the Library

```bash
cmake -S . -B build
cmake --build build
```

### Build and Run Tests

```bash
cmake -S test -B build/test
cmake --build build/test
CTEST_OUTPUT_ON_FAILURE=1 cmake --build build/test --target test

# Or run directly
./build/test/DictionaryTests
```

### Build and Run Standalone Example

```bash
cmake -S standalone -B build/standalone
cmake --build build/standalone
./build/standalone/Dictionary --help
```

### Build Everything

```bash
cmake -S all -B build
cmake --build build

# Run tests
./build/test/DictionaryTests

# Run standalone
./build/standalone/Dictionary --command list
```

## API Reference

### Dictionary<Key, Value>

#### Constructors

- `Dictionary()` - Default constructor
- `Dictionary(const std::unordered_map<Key, Value>& initial_data)` - Constructor with initial data

#### Methods

- `void insert(const Key& key, const Value& value)` - Insert or update a key-value pair
- `std::optional<Value> get(const Key& key) const` - Get value for a key
- `bool contains(const Key& key) const` - Check if key exists
- `bool remove(const Key& key)` - Remove a key-value pair
- `size_t size() const` - Get number of entries
- `bool empty() const` - Check if dictionary is empty
- `void clear()` - Clear all entries
- `std::vector<Key> keys() const` - Get all keys
- `std::vector<Value> values() const` - Get all values

#### Iterators

- `iterator begin()` - Get iterator to the beginning
- `iterator end()` - Get iterator to the end
- `const_iterator begin() const` - Get const iterator to the beginning
- `const_iterator end() const` - Get const iterator to the end
- `const_iterator cbegin() const` - Get const iterator to the beginning
- `const_iterator cend() const` - Get const iterator to the end

### Type Aliases

- `StringDictionary` - `Dictionary<std::string, std::string>`
- `IntDictionary` - `Dictionary<std::string, int>`

## Installation

### Install to System

```bash
cmake -S . -B build -DCMAKE_INSTALL_PREFIX=/usr/local
cmake --build build
cmake --install build
```

### Use in Your Project

```cmake
find_package(Dictionary REQUIRED)
target_link_libraries(your_target Dictionary::Dictionary)
```

## Development

### Code Formatting

```bash
cmake -S test -B build/test
cmake --build build/test --target format      # View changes
cmake --build build/test --target fix-format  # Apply changes
```

### Code Coverage

```bash
cmake -S test -B build/test -DENABLE_TEST_COVERAGE=1
cmake --build build/test
CTEST_OUTPUT_ON_FAILURE=1 cmake --build build/test --target test
```

## License

See LICENSE file for details.

## Deployment to Linux System

To deploy this project to `/root/shared-nvme/users/sde2025/s076/github/cpp/`:

```bash
# On Linux system
mkdir -p /root/shared-nvme/users/sde2025/s076/github/cpp/
cd /root/shared-nvme/users/sde2025/s076/github/cpp/
git clone <repository-url> dictionary
cd dictionary
cmake -S . -B build
cmake --build build
```

Or copy the project files manually and build:

```bash
scp -r dictionary/ user@linux-server:/root/shared-nvme/users/sde2025/s076/github/cpp/
ssh user@linux-server
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
cmake -S . -B build
cmake --build build
```

