# Dictionary 项目文件清单

## 项目文件列表

此文档列出了 Dictionary 项目的所有文件，方便检查和部署。

### 核心库文件

- [x] `include/dictionary/dictionary.h` - 字典类头文件
- [x] `source/dictionary.cpp` - 字典类实现文件
- [x] `CMakeLists_Dictionary.txt` - 主项目 CMake 配置（需重命名为 CMakeLists.txt）

### 测试文件

- [x] `test/source/dictionary.cpp` - 单元测试文件
- [x] `test/CMakeLists_Dictionary.txt` - 测试项目 CMake 配置（需重命名为 CMakeLists.txt）

### 示例程序

- [x] `standalone/source/main_dictionary.cpp` - 示例程序（需重命名为 main.cpp）
- [x] `standalone/CMakeLists_Dictionary.txt` - 示例程序 CMake 配置（需重命名为 CMakeLists.txt）

### 构建配置

- [x] `all/CMakeLists_Dictionary.txt` - 构建所有子项目的配置（需重命名为 CMakeLists.txt）
- [x] `cmake/CPM.cmake` - CPM 包管理器（需要从原始项目复制或下载）
- [x] `cmake/tools.cmake` - 构建工具配置（需要从原始项目复制）

### 文档文件

- [x] `README_Dictionary.md` - 项目文档（可重命名为 README.md）
- [x] `SETUP_DICTIONARY.md` - 设置指南
- [x] `DICTIONARY_PROJECT_FILES.md` - 本文件

### 脚本文件

- [x] `setup_dictionary_project.sh` - 项目设置脚本
- [x] `deploy_to_linux.sh` - Linux 部署脚本

## 部署到 Linux 系统的步骤

### 步骤 1: 准备文件

确保所有文件都在项目目录中。

### 步骤 2: 传输到 Linux 系统

使用以下方法之一将文件传输到 Linux 系统：

**方法 A: 使用 SCP**
```bash
scp -r dictionary/ user@linux-server:/root/shared-nvme/users/sde2025/s076/github/cpp/
```

**方法 B: 使用 Git**
```bash
# 在 Linux 系统上
cd /root/shared-nvme/users/sde2025/s076/github/cpp/
git clone <repository-url> dictionary
```

**方法 C: 使用 rsync**
```bash
rsync -avz dictionary/ user@linux-server:/root/shared-nvme/users/sde2025/s076/github/cpp/dictionary/
```

### 步骤 3: 在 Linux 系统上设置项目

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
chmod +x setup_dictionary_project.sh
./setup_dictionary_project.sh
```

或者手动重命名文件：

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary

# 重命名 CMakeLists 文件
mv CMakeLists_Dictionary.txt CMakeLists.txt
mv test/CMakeLists_Dictionary.txt test/CMakeLists.txt
mv standalone/CMakeLists_Dictionary.txt standalone/CMakeLists.txt
mv all/CMakeLists_Dictionary.txt all/CMakeLists.txt

# 重命名源文件
mv standalone/source/main_dictionary.cpp standalone/source/main.cpp

# 重命名 README（可选）
mv README_Dictionary.md README.md
```

### 步骤 4: 确保依赖文件存在

```bash
# 检查 CPM.cmake（如果不存在，CMake 会自动下载）
ls -la cmake/CPM.cmake

# 检查 tools.cmake（需要从原始项目复制）
ls -la cmake/tools.cmake
```

如果 `tools.cmake` 不存在，可以从 ModernCppStarter 项目复制，或者创建简化版本。

### 步骤 5: 构建项目

```bash
# 构建库
cmake -S . -B build
cmake --build build

# 构建和运行测试
cmake -S test -B build/test
cmake --build build/test
./build/test/DictionaryTests

# 构建和运行示例
cmake -S standalone -B build/standalone
cmake --build build/standalone
./build/standalone/Dictionary --help
```

## 文件检查清单

在部署前，使用以下命令检查文件：

```bash
# 检查核心文件
ls -la include/dictionary/dictionary.h
ls -la source/dictionary.cpp
ls -la CMakeLists_Dictionary.txt

# 检查测试文件
ls -la test/source/dictionary.cpp
ls -la test/CMakeLists_Dictionary.txt

# 检查示例文件
ls -la standalone/source/main_dictionary.cpp
ls -la standalone/CMakeLists_Dictionary.txt

# 检查构建配置
ls -la all/CMakeLists_Dictionary.txt
ls -la cmake/CPM.cmake
ls -la cmake/tools.cmake
```

## 项目结构验证

运行以下命令验证项目结构：

```bash
tree -L 3 dictionary/
```

应该看到类似以下的结构：

```
dictionary/
├── CMakeLists_Dictionary.txt
├── README_Dictionary.md
├── SETUP_DICTIONARY.md
├── DICTIONARY_PROJECT_FILES.md
├── setup_dictionary_project.sh
├── deploy_to_linux.sh
├── include/
│   └── dictionary/
│       └── dictionary.h
├── source/
│   └── dictionary.cpp
├── test/
│   ├── CMakeLists_Dictionary.txt
│   └── source/
│       └── dictionary.cpp
├── standalone/
│   ├── CMakeLists_Dictionary.txt
│   └── source/
│       └── main_dictionary.cpp
├── all/
│   └── CMakeLists_Dictionary.txt
└── cmake/
    ├── CPM.cmake
    └── tools.cmake
```

## 注意事项

1. **文件重命名**: 所有 `*_Dictionary.txt` 和 `*_dictionary.cpp` 文件需要在 Linux 系统上重命名
2. **依赖文件**: `cmake/tools.cmake` 需要从原始 ModernCppStarter 项目复制
3. **权限**: 确保脚本文件有执行权限 (`chmod +x *.sh`)
4. **CMake 版本**: 需要 CMake 3.14 或更高版本
5. **编译器**: 需要支持 C++17 的编译器（GCC 7+, Clang 5+, MSVC 2017+）

## 快速部署命令

一键部署脚本（在 Linux 系统上运行）：

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/
# 假设文件已经传输到当前目录
mv dictionary/CMakeLists_Dictionary.txt dictionary/CMakeLists.txt
mv dictionary/test/CMakeLists_Dictionary.txt dictionary/test/CMakeLists.txt
mv dictionary/standalone/CMakeLists_Dictionary.txt dictionary/standalone/CMakeLists.txt
mv dictionary/all/CMakeLists_Dictionary.txt dictionary/all/CMakeLists.txt
mv dictionary/standalone/source/main_dictionary.cpp dictionary/standalone/source/main.cpp
cd dictionary
chmod +x setup_dictionary_project.sh
./setup_dictionary_project.sh
cmake -S . -B build
cmake --build build
```

## 支持

如有问题，请参考 `SETUP_DICTIONARY.md` 或 `README_Dictionary.md`。

