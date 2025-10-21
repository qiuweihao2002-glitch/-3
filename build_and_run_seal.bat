@echo off
:: 1. 配置环境变量（确保使用的是 VS 2022 提供的 x64 开发者命令行）
echo 请确保已打开 "x64 Native Tools Command Prompt for VS 2022"。

:: 2. 克隆仓库并初始化子模块
git clone https://github.com/Huelse/SEAL-Python.git
cd SEAL-Python
git submodule update --init --recursive

:: 3. 配置 CMake，生成构建文件
echo 配置 CMake 和生成构建文件...
cmake -S . -B build -G Ninja -DSEAL_USE_MSGSL=OFF -DSEAL_USE_ZLIB=OFF

:: 4. 编译 SEAL 和 Python 扩展
echo 正在编译 SEAL 和 Python 扩展...
cmake --build build

:: 5. 安装 Python 依赖
echo 安装 Python 依赖...
pip install numpy pybind11

:: 6. 构建 Python 扩展
echo 正在构建 Python 扩展...
python setup.py build_ext -i

:: 7. 将生成的 .pyd 文件复制到示例文件夹
echo 将生成的 .pyd 文件复制到示例文件夹...
copy /Y seal.*.pyd examples

:: 8. 运行示例脚本
cd examples
echo 正在运行示例脚本...
python 4_bgv_basics.py

echo 完成！请查看输出并确保没有错误。
pause
