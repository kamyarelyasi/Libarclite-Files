#!/bin/bash

# 定义目标目录路径
TARGET_DIR="/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/arc/"

# 显示脚本用途
echo "此脚本将修复Xcode老项目的ARC lib缺失问题"
echo "将复制所有.a文件到: $TARGET_DIR"
echo "----------------------------------------"

# 检查当前目录是否有.a文件
if [ -z "$(ls *.a 2>/dev/null)" ]; then
    echo "错误: 在当前目录未找到任何.a文件!"
    echo "请确保脚本与libarclite_*.a文件在同一目录下"
    exit 1
fi

# 创建目标目录（需要管理员权限）
echo "正在需要管理员权限来创建目录和复制文件"
sudo mkdir -p "$TARGET_DIR"

# 检查目录创建是否成功
if [ $? -ne 0 ]; then
    echo "错误: 无法创建目标目录，请检查权限"
    exit 1
fi

# 复制所有.a文件到目标目录
echo "正在复制文件..."
sudo cp -v *.a "$TARGET_DIR"

# 检查复制是否成功
if [ $? -eq 0 ]; then
    echo "----------------------------------------"
    echo "操作完成! 文件已成功复制到目标目录"
    echo "目标路径: $TARGET_DIR"
else
    echo "----------------------------------------"
    echo "错误: 文件复制失败"
    exit 1
fi
