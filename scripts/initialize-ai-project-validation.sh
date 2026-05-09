#!/bin/bash
# 项目初始化校验脚本(2026年5月最新版)
# 配套initialize-project.sh,校验目录结构和文件完整性
# 执行方式:./initialize-validation.sh [工作空间根目录路径]

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# 解析工作空间路径
if [ $# -eq 1 ]; then
    WORKSPACE_ROOT=$1
else
    WORKSPACE_ROOT=$(pwd)
fi

echo -e "${YELLOW} 项目初始化校验报告${NC}"
echo -e "工作空间根目录:$WORKSPACE_ROOT\n"

# 定义需要校验的目录和文件
REQUIRED_DIRECTORIES=(
    "agents"
    "harness/config"
    "harness/policies/rbac"
    "harness/skills"
    "orchestration/workflows"
    "memory/lessons-learned"
    "intent/templates"
    "dependencies"
    "docs/core-rules"
    "templates/test"
    "observability/audits"
    "workspace/scratch"
    "src"
    "tests/acceptance"
)

REQUIRED_FILES=(
    ".gitignore"
    "AGENTS.md"
)

# 校验目录
echo -e "${YELLOW} 目录校验:${NC}"
DIRECTORY_ERROR=0
for dir in "${REQUIRED_DIRECTORIES[@]}"; do
    FULL_PATH="$WORKSPACE_ROOT/$dir"
    if [ ! -d "$FULL_PATH" ]; then
        echo -e "${RED} 缺失目录:$dir${NC}"
        DIRECTORY_ERROR=1
        # 自动补全缺失目录
        mkdir -p "$FULL_PATH"
        echo -e "${YELLOW} 已自动补全目录:$dir${NC}"
    else
        echo -e "${GREEN} 存在:$dir${NC}"
    fi
done

# 校验文件
echo -e "\n${YELLOW} 文件校验:${NC}"
FILE_ERROR=0
for file in "${REQUIRED_FILES[@]}"; do
    FULL_PATH="$WORKSPACE_ROOT/$file"
    if [ ! -f "$FULL_PATH" ]; then
        echo -e "${RED} 缺失文件:$file${NC}"
        FILE_ERROR=1
    else
        # 校验文件大小(避免空文件)
        FILE_SIZE=$(wc -c < "$FULL_PATH")
        if [ $FILE_SIZE -lt 100 ]; then
            echo -e "${YELLOW} 文件过小(可能不完整):$file${NC}"
        else
            echo -e "${GREEN} 存在且完整:$file${NC}"
        fi
    fi
done

# 输出校验结果
echo -e "\n${YELLOW} 校验总结: ${NC}"
if [ $DIRECTORY_ERROR -eq 0 ] && [ $FILE_ERROR -eq 0 ]; then
    echo -e "${GREEN} 校验通过:所有目录和文件均符合标准${NC}"
else
    echo -e "${YELLOW} 校验完成,存在部分缺失/不完整项(已自动补全目录)${NC}"
    echo -e "${YELLOW} 建议检查缺失文件,重新执行初始化脚本${NC}"
fi
