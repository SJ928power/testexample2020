# Dictionary 项目设置指南

## 项目概述

这是一个基于 ModernCppStarter 风格的 C++ 字典类库项目，实现了模板化的字典数据结构。

## 项目文件说明

### 核心文件

1. **CMakeLists_Dictionary.txt** - 主项目的 CMake 配置文件
   - 重命名为 `CMakeLists.txt` 后使用

2. **include/dictionary/dictionary.h** - 字典类头文件
   - 定义了 `Dictionary<Key, Value>` 模板类

3. **source/dictionary.cpp** - 字典类实现文件
   - 实现了所有字典类的方法

### 测试文件

4. **test/CMakeLists_Dictionary.txt** - 测试项目的 CMake 配置
   - 重命名为 `CMakeLists.txt` 后使用

5. **test/source/dictionary.cpp** - 单元测试文件
   - 包含完整的测试用例

### 示例程序

6. **standalone/CMakeLists_Dictionary.txt** - 示例程序的 CMake 配置
   - 重命名为 `CMakeLists.txt` 后使用

7. **standalone/source/main_dictionary.cpp** - 示例程序主文件
   - 重命名为 `main.cpp` 后使用

### 其他文件

8. **all/CMakeLists_Dictionary.txt** - 构建所有子项目的 CMake 配置
9. **README_Dictionary.md** - 项目文档
10. **deploy_to_linux.sh** - Linux 部署脚本

## 在 Linux 系统上设置项目

### 方法 1: 直接复制文件到目标目录

```bash
# 在 Linux 系统上执行
TARGET_DIR="/root/shared-nvme/users/sde2025/s076/github/cpp/dictionary"
mkdir -p "$TARGET_DIR"

# 创建目录结构
mkdir -p "$TARGET_DIR/include/dictionary"
mkdir -p "$TARGET_DIR/source"
mkdir -p "$TARGET_DIR/test/source"
mkdir -p "$TARGET_DIR/standalone/source"
mkdir -p "$TARGET_DIR/all"
mkdir -p "$TARGET_DIR/cmake"

# 复制文件（从 Windows 系统传输文件后）
# 或者使用 git clone 等方式
```

### 方法 2: 重命名文件并设置项目

在 Linux 系统上，执行以下步骤：

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary

# 重命名 CMakeLists 文件
mv CMakeLists_Dictionary.txt CMakeLists.txt
mv test/CMakeLists_Dictionary.txt test/CMakeLists.txt
mv standalone/CMakeLists_Dictionary.txt standalone/CMakeLists.txt
mv all/CMakeLists_Dictionary.txt all/CMakeLists.txt

# 重命名源文件
mv standalone/source/main_dictionary.cpp standalone/source/main.cpp

# 确保 cmake 目录存在必要的文件
# CPM.cmake 和 tools.cmake 需要从原始项目复制
```

### 方法 3: 使用部署脚本

```bash
# 在 Windows 上准备好文件后，使用 scp 传输
scp -r dictionary/ user@linux-server:/root/shared-nvme/users/sde2025/s076/github/cpp/

# 在 Linux 系统上执行部署脚本
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
chmod +x deploy_to_linux.sh
./deploy_to_linux.sh
```

## 构建项目

### 1. 构建库

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
cmake -S . -B build
cmake --build build
```

### 2. 构建和运行测试

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
cmake -S test -B build/test
cmake --build build/test
./build/test/DictionaryTests
```

### 3. 构建和运行示例程序

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
cmake -S standalone -B build/standalone
cmake --build build/standalone
./build/standalone/Dictionary --command list
```

### 4. 构建所有目标

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
cmake -S all -B build
cmake --build build
```

## 必需的依赖文件

确保以下文件存在于 `cmake/` 目录：

1. **CPM.cmake** - CPM 包管理器
2. **tools.cmake** - 构建工具配置

这些文件可以从原始 ModernCppStarter 项目复制，或者从以下位置下载：

- CPM.cmake: https://github.com/cpm-cmake/CPM.cmake
- tools.cmake: 来自 ModernCppStarter 项目

## 项目结构检查清单

在构建之前，确保以下目录结构存在：

```
dictionary/
├── CMakeLists.txt
├── include/
│   └── dictionary/
│       └── dictionary.h
├── source/
│   └── dictionary.cpp
├── test/
│   ├── CMakeLists.txt
│   └── source/
│       └── dictionary.cpp
├── standalone/
│   ├── CMakeLists.txt
│   └── source/
│       └── main.cpp
├── all/
│   └── CMakeLists.txt
├── cmake/
│   ├── CPM.cmake
│   └── tools.cmake
└── README.md
```

## 故障排除

### 问题 1: CMake 找不到 CPM.cmake

**解决方案**: 确保 `cmake/CPM.cmake` 文件存在，CMake 会自动下载如果不存在。

### 问题 2: 编译错误 - 找不到 dictionary/version.h

**解决方案**: version.h 文件由 PackageProject.cmake 自动生成。确保 CMakeLists.txt 中包含了 PackageProject.cmake 的配置。

### 问题 3: 测试失败

**解决方案**: 
- 确保所有源文件都已正确编译
- 检查测试文件中的包含路径
- 运行 `cmake --build build/test --verbose` 查看详细错误信息

## 下一步

1. 阅读 `README_Dictionary.md` 了解 API 使用方法
2. 运行测试确保一切正常
3. 查看 `standalone/source/main.cpp` 了解使用示例
4. 开始使用字典类库进行开发

## 联系和支持

如有问题，请查看项目文档或提交 Issue。

