# Dictionary 项目快速开始指南

## 快速部署到 Linux 系统

### 步骤 1: 准备文件

确保以下文件已准备好：
- `include/dictionary/dictionary.h`
- `source/dictionary.cpp`
- 所有 CMakeLists 文件
- 测试和示例文件

### 步骤 2: 传输到 Linux

```bash
# 从 Windows/Mac 传输到 Linux
scp -r dictionary/ user@linux-server:/root/shared-nvme/users/sde2025/s076/github/cpp/
```

### 步骤 3: 在 Linux 上设置

```bash
# SSH 登录到 Linux 系统
ssh user@linux-server

# 进入项目目录
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary

# 运行设置脚本
chmod +x setup_dictionary_project.sh
./setup_dictionary_project.sh
```

### 步骤 4: 手动重命名（如果脚本不可用）

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary

# 重命名 CMakeLists 文件
mv CMakeLists_Dictionary.txt CMakeLists.txt
mv test/CMakeLists_Dictionary.txt test/CMakeLists.txt
mv standalone/CMakeLists_Dictionary.txt standalone/CMakeLists.txt
mv all/CMakeLists_Dictionary.txt all/CMakeLists.txt

# 重命名源文件
mv standalone/source/main_dictionary.cpp standalone/source/main.cpp

# 设置工具文件（如果不存在）
if [ ! -f cmake/tools.cmake ]; then
    cp cmake/tools_Dictionary.cmake cmake/tools.cmake
fi
```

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
./build/standalone/Dictionary --command list
```

## 快速使用示例

### 基本使用

```cpp
#include <dictionary/dictionary.h>
#include <iostream>

int main() {
    dictionary::Dictionary<std::string, std::string> dict;
    
    // 插入
    dict.insert("name", "Dictionary");
    dict.insert("version", "1.0");
    
    // 获取
    auto name = dict.get("name");
    if (name.has_value()) {
        std::cout << "Name: " << name.value() << std::endl;
    }
    
    // 检查
    if (dict.contains("version")) {
        std::cout << "Version exists!" << std::endl;
    }
    
    // 遍历
    for (const auto& [key, value] : dict) {
        std::cout << key << " = " << value << std::endl;
    }
    
    return 0;
}
```

### 编译和运行

```bash
# 编译
g++ -std=c++17 -I./include main.cpp source/dictionary.cpp -o main

# 运行
./main
```

## 常见问题

### Q: CMake 找不到 CPM.cmake

**A**: CPM.cmake 会在首次运行时自动下载。如果网络有问题，可以手动下载：
```bash
mkdir -p cmake
curl -L https://github.com/cpm-cmake/CPM.cmake/releases/download/v0.32.0/CPM.cmake -o cmake/CPM.cmake
```

### Q: 编译错误 - 找不到 dictionary/version.h

**A**: version.h 由 PackageProject.cmake 自动生成。确保 CMakeLists.txt 正确配置了 PackageProject。

### Q: 测试失败

**A**: 
1. 确保所有文件都已正确重命名
2. 检查 CMake 配置是否正确
3. 运行 `cmake --build build/test --verbose` 查看详细错误

### Q: 权限错误

**A**: 
```bash
chmod +x setup_dictionary_project.sh
chmod +x deploy_to_linux.sh
```

## 项目结构检查

运行以下命令检查项目结构：

```bash
cd /root/shared-nvme/users/sde2025/s076/github/cpp/dictionary
find . -type f -name "*.h" -o -name "*.cpp" -o -name "CMakeLists.txt" | sort
```

应该看到：
- `./include/dictionary/dictionary.h`
- `./source/dictionary.cpp`
- `./CMakeLists.txt`
- `./test/CMakeLists.txt`
- `./test/source/dictionary.cpp`
- `./standalone/CMakeLists.txt`
- `./standalone/source/main.cpp`

## 一键构建脚本

创建 `build.sh`:

```bash
#!/bin/bash
set -e

echo "Building Dictionary project..."

# 构建库
echo "Building library..."
cmake -S . -B build
cmake --build build

# 构建测试
echo "Building tests..."
cmake -S test -B build/test
cmake --build build/test

# 构建示例
echo "Building standalone..."
cmake -S standalone -B build/standalone
cmake --build build/standalone

echo "Build completed!"
echo ""
echo "Run tests: ./build/test/DictionaryTests"
echo "Run example: ./build/standalone/Dictionary --help"
```

使用：
```bash
chmod +x build.sh
./build.sh
```

## 下一步

1. ✅ 项目已创建
2. ⏭️ 传输到 Linux 系统
3. ⏭️ 运行设置脚本
4. ⏭️ 构建和测试
5. ⏭️ 开始使用！

## 获取帮助

- 查看 `README_Dictionary.md` 了解完整文档
- 查看 `SETUP_DICTIONARY.md` 了解详细设置步骤
- 查看 `DICTIONARY_PROJECT_FILES.md` 了解文件清单

---

**祝使用愉快！**

