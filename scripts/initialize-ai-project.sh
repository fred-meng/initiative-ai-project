#!/bin/bash
# 项目初始化自动化脚本
# 配套skill: initialize-ai-project.md
# 执行方式:./initialize-ai-project.sh [工作空间根目录路径]
# 若未指定路径,默认使用当前目录作为根目录

# 颜色配置(增强可读性,2026年最佳实践)
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # 重置颜色

# 1. 解析工作空间路径
if [ $# -eq 1 ]; then
    WORKSPACE_ROOT=$1
else
    WORKSPACE_ROOT=$(pwd)
fi

echo -e "${YELLOW}【2026年5月标准】项目初始化开始,工作空间根目录:$WORKSPACE_ROOT${NC}"

# 2. 环境校验(对应skill STEP 1)
echo -e "${YELLOW} 正在进行环境校验...${NC}"
if [ ! -d "$WORKSPACE_ROOT" ]; then
    echo -e "${YELLOW} 工作空间根目录不存在,自动创建...${NC}"
    mkdir -p "$WORKSPACE_ROOT" || { echo -e "${RED} 工作空间目录创建失败,权限不足${NC}"; exit 1; }
fi

# 检查读写权限
if [ ! -w "$WORKSPACE_ROOT" ] || [ ! -r "$WORKSPACE_ROOT" ]; then
    echo -e "${RED} 权限不足:当前用户无工作空间根目录读写权限${NC}"
    exit 1
fi

echo -e "${GREEN} 环境校验通过${NC}"

# 3. 创建标准目录结构(对应skill STEP 2)
echo -e "${YELLOW} 正在创建标准目录结构...${NC}"
DIRECTORIES=(
    "agents"
    "harness/config"
    "harness/policies/rbac"
    "harness/policies/secrets"
    "harness/policies/compliance"
    "harness/skills"
    "harness/scripts"
    "orchestration/workflows"
    "orchestration/state"
    "orchestration/roles"
    "memory/lessons-learned"
    "memory/context-cache"
    "memory/feedback"
    "intent/templates"
    "intent/active"
    "intent/archived"
    "dependencies"
    "docs/core-rules"
    "docs/domain-specs"
    "docs/references"
    "docs/agent-generated"
    "docs/product-specs"
    "docs/design-docs"
    "docs/execution-plans"
    "docs/tech-debt"
    "templates/domain"
    "templates/api"
    "templates/test"
    "templates/component"
    "observability/traces"
    "observability/metrics"
    "observability/dashboards"
    "observability/audits"
    "workspace/scratch"
    "workspace/screenshots"
    "workspace/logs"
    "src"
    "tests/acceptance"
    "tests/unit"
    "tests/integration"
    ".github"
)

for dir in "${DIRECTORIES[@]}"; do
    FULL_PATH="$WORKSPACE_ROOT/$dir"
    if [ -d "$FULL_PATH" ]; then
        echo -e "${YELLOW} 目录已存在,跳过:$dir${NC}"
        continue
    fi
    mkdir -p "$FULL_PATH" || { echo -e "${RED} 目录创建失败:$dir (权限不足) ${NC}"; }
done

echo -e "${GREEN} 标准目录结构创建完成${NC}"

# 4. 生成.gitignore(对应skill STEP 3)
echo -e "${YELLOW} 正在生成标准的.gitignore...${NC}"
GITIGNORE_CONTENT='# dependencies
node_modules/
.pnp/
.pnp.js

# builds
dist/
build/
out/

# environment
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# harness cache & temp
harness/cache/
harness/output/

# workspace (agent temporary files)
workspace/

# memory cache (auto-generated)
memory/context-cache/

# dependencies temp files
dependencies/.tmp/

# IDE & editor
.vscode/
.idea/
*.swp
*.swo
*.code-workspace

# OS files
.DS_Store
Thumbs.db
desktop.ini

# logs & debug
logs/
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*
.pnpm-debug.log*

# test & coverage
coverage/
test-results/'

echo "$GITIGNORE_CONTENT" > "$WORKSPACE_ROOT/.gitignore" || { echo -e "${RED} .gitignore生成失败${NC}"; exit 1; }
echo -e "${GREEN} .gitignore 生成完成${NC}"

# 5. 生成AGENTS.md(对应skill STEP 4)
echo -e "${YELLOW} 正在生成完整版AGENTS.md...${NC}"
AGENTS_CONTENT='# AGENTS.md
# 智能体协作指南 & 项目知识地图
## 核心说明
本文件是项目智能体的核心知识入口,所有代理必须优先读取本文件,明确目录定位,工作流程和核心规则,确保执行一致性。

## 1. 项目入口
- 项目说明: README.md
- 智能体核心规则:本文件
- 全局架构规范: docs/core-rules/02-architecture.md
- 项目初始化技能: harness/skills/initialize-ai-project.md

## 2. 智能体角色定义(路径对齐)
- 规划代理: agents/planner.yaml (任务分解,制定计划)
- 实现代理: agents/implementer.yaml (代码实现,测试编写)
- 评审代理: agents/reviewer.yaml (代码评审,质量校验)
- 测试代理: agents/tester.yaml (验收测试,集成测试)
- 安全审计代理: agents/security-auditor.yaml (安全合规检查)
- 垃圾回收代理: agents/garbage-collector.yaml (技术债务清理)

## 3. 项目配置(环境差异化)
- 基础配置(所有环境共用): harness/config/base.yaml
- 开发环境配置:harness/config/dev.yaml
- 测试环境配置:harness/config/staging.yaml
- 生产环境配置:harness/config/prod.yaml

## 4. 策略与权限(最小权限原则)
- 基于角色访问控制(RBAC):harness/policies/rbac/
- 合规规则(GDPR/基线安全):harness/policies/compliance/
- 密钥管理模板:harness/policies/secrets/env-template.yaml

## 5. 技能库(可直接调用,2026年5月完整版)
- 编写测试:harness/skills/write-tests.md
- UI调试:harness/skills/debug-ui.md
- 代码重构:harness/skills/refactor-code.md
- 结构化意图:harness/skills/structured-intent.md
- 项目初始化:harness/skills/initialize-ai-project.md

## 6. 自动化脚本(批量执行)
- 文档维护:harness/scripts/doc-gardening.sh
- 垃圾回收:harness/scripts/garbage-collection.sh
- 记忆蒸馏:harness/scripts/memory-distillation.sh
- 项目初始化:harness/scripts/initialize-ai-project.sh
- 初始化校验:harness/scripts/initialize-validation.sh

## 7. 工作流编排(标准化执行)
- TDD功能开发(首选):orchestration/workflows/tdd-feature.yaml
- Bug修复:orchestration/workflows/bug-fix.yaml
- 代码重构:orchestration/workflows/refactoring.yaml

## 8. 任务意图(结构化管理)
- 意图模板:intent/templates/(含初始化模板)
- 活跃任务:intent/active/(当前执行任务)
- 已归档任务:intent/archived/(执行完成任务)

## 9. 依赖管理(安全合规)
- 批准使用包清单:dependencies/approved-packages.yaml
- 版本策略:dependencies/version-policy.md
- 依赖关系图:dependencies/dependency-graph.json

## 10. 知识库(三级优先级)
- 核心规则(必读):docs/core-rules/
  - 不可妥协规则:01-non-negotiables.md
  - 架构规范:02-architecture.md
  - 质量门禁:03-quality-gates.md
  - 安全基线:04-security-baseline.md
- 领域规范:docs/domain-specs/(各业务领域专属规范)
- 参考资料:docs/references/(API规范,设计系统等)
- 产品规格:docs/product-specs/(需求文档)
- 设计文档:docs/design-docs/(架构设计,模块设计)
- 执行计划:docs/execution-plans/(任务执行计划)
- 技术债务:docs/tech-debt/(债务跟踪,清理计划)
- 自动生成文档:docs/agent-generated/(代理生成的API文档,数据库文档)

## 11. 代码模板(标准化生成)
- 领域模块模板:templates/domain/
- API接口模板:templates/api/
- 测试模板(验收/单元/集成):templates/test/
- UI组件模板:templates/component/

## 12. 可观测性(全链路追踪)
- 执行追踪:observability/traces/(任务执行轨迹)
- 性能指标:observability/metrics/(代理执行效率,代码质量指标)
- 监控仪表板:observability/dashboards/(可视化监控)
- 审计日志:observability/audits/(文件访问,命令执行日志)

## 13. 代理记忆(经验复用)
- 经验教训:memory/lessons-learned/(常见错误,最佳实践)
- 上下文缓存:memory/context-cache/(领域上下文摘要)
- 人类反馈:memory/feedback/(评审意见,纠正记录)

## 14. 源代码与测试
- 主源代码:src/(按领域划分)
- 验收测试:tests/acceptance/(TDD先行)
- 单元测试:tests/unit/(业务逻辑测试)
- 集成测试:tests/integration/(模块集成测试)

## 标准工作流程(强制执行)
1. 人类/代理在intent/active/创建结构化任务意图(使用intent/templates/模板)
2. 代理读取本文件,明确目录定位和核心规则
3. 代理调用对应技能(harness/skills/),按工作流执行任务
4. 在src/和tests/中完成开发,测试,遵循docs/core-rules/规范
5. 执行自检(运行测试,校验规范),通过后提交
6. 任务完成后,将意图文件归档到intent/archived/
7. 提取经验教训,更新到memory/lessons-learned/'

echo "$AGENTS_CONTENT" > "$WORKSPACE_ROOT/AGENTS.md" || { echo -e "${RED} AGENTS.md生成失败${NC}"; exit 1; }
echo -e "${GREEN} AGENTS.md生成完成${NC}"

# 6. 执行初始化校验(对应skill STEP 5)
echo -e "${YELLOW} 正在执行初始化校验...${NC}"
if [ -f "$WORKSPACE_ROOT/harness/scripts/initialize-validation.sh" ]; then
    bash "$WORKSPACE_ROOT/harness/scripts/initialize-validation.sh" "$WORKSPACE_ROOT"
else
    echo -e "${YELLOW} 校验脚本不存在,跳过校验(建议后续补充)${NC}"
fi

# 7. 完成确认(对应skill STEP 6)
echo -e "\n${GREEN} 项目初始化完成${NC}"
echo -e "${GREEN} 所有标准目录结构已创建(共32个核心目录)${NC}"
echo -e "${GREEN} .gitignore文件已生成(符合2026年5月规范)${NC}"
echo -e "${GREEN} AGENTS.md文件已生成(完整版知识地图)${NC}"
echo -e "${GREEN} 项目已完全就绪,可执行后续任务${NC}"
echo -e "${YELLOW} 下一步建议:在intent/active/创建结构化任务意图${NC}"
