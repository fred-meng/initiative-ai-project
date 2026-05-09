---
name: initiative-ai-project
description: 在用户指定的工作空间根目录，全自动构建生产级的Harness Engineering项目结构，包含完整目录树、合规.gitignore、完整版AGENTS.md，所有命名、格式、层级严格遵循全局规范，确保项目初始化后可直接投入任务执行。
skill-id: initiative-ai-project
version: 1.0.0
last-updated: 2026-05-08
author: Fred Meng
dependency-skills: []  # 无依赖技能
compatible-agents: [planner, implementer]
execution-mode: automated  # 全自动执行，无需人类干预
risk-level: low  # 低风险，仅创建目录和基础文件
---

## 技能目标

在用户指定的工作空间根目录，全自动构建生产级标准Harness Engineering项目结构，包含完整目录树、合规.gitignore、完整版AGENTS.md，所有命名、格式、层级严格遵循全局规范，确保项目初始化后可直接投入任务执行。

## 适用场景

1. 新建Harness Engineering项目（首选）
2. 旧项目迁移到最新Harness Engineering模式
3. 工作空间重置、清理后重新初始化
4. 批量创建标准化项目模板

## 前置条件（必选）

1. 工作空间根目录已存在且可读写
2. 代理拥有工作空间根目录的读写权限（参考rbac/initializer.yaml）
3. 无同名目录/文件冲突（若有冲突，自动跳过并提示）

## 执行步骤（严格按顺序执行，禁止跳过）
### STEP 1: 环境校验

1. 检查工作空间根目录是否存在，若不存在则创建
2. 检查当前用户/代理是否拥有根目录读写权限
3. 检查是否存在同名目录/文件，若存在则输出冲突提示，跳过该目录/文件创建
4. 校验完成后，输出"环境校验通过，开始初始化"

### STEP 2: 创建标准目录结构（严格对齐定型目录树）

在工作空间根目录创建以下所有目录，层级、命名完全一致：
agents/
harness/config/
harness/policies/rbac/
harness/policies/secrets/
harness/policies/compliance/
harness/skills/
harness/scripts/
orchestration/workflows/
orchestration/state/
orchestration/roles/
memory/lessons-learned/
memory/context-cache/
memory/feedback/
intent/templates/
intent/active/
intent/archived/
dependencies/
docs/core-rules/
docs/domain-specs/
docs/references/
docs/agent-generated/
docs/product-specs/
docs/design-docs/
docs/execution-plans/
docs/tech-debt/
templates/domain/
templates/api/
templates/test/
templates/component/
observability/traces/
observability/metrics/
observability/dashboards/
observability/audits/
workspace/scratch/
workspace/screenshots/
workspace/logs/
src/
tests/acceptance/
tests/unit/
tests/integration/
.github/

### STEP 3: 生成标准.gitignore

在根目录创建.gitignore文件，内容严格遵循规范，覆盖所有临时文件、缓存、IDE配置，适配当前目录结构：
#### dependencies

node_modules/
.pnp/
.pnp.js

#### builds

dist/
build/
out/

#### environment

.env
.env.local
.env.development.local
.env.test.local
.env.production.local

#### harness cache & temp

harness/cache/
harness/output/

#### workspace (agent temporary files)

workspace/

#### memory cache (auto-generated)

memory/context-cache/

#### dependencies temp files

dependencies/.tmp/

#### IDE & editor

.vscode/
.idea/
*.swp
*.swo
*.code-workspace

#### OS files

.DS_Store
Thumbs.db
desktop.ini

#### logs & debug

logs/
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*
.pnpm-debug.log*

#### test & coverage

coverage/
test-results/

### STEP 4: 生成完整版AGENTS.md

在根目录创建AGENTS.md，内容包含完整知识地图、工作流程，所有路径对齐当前目录结构，适配AI代理快速读取：
# AGENTS.md

# 智能体协作指南 & 项目知识地图

## 核心说明

本文件是项目智能体的核心知识入口，所有代理必须优先读取本文件，明确目录定位、工作流程和核心规则，确保执行一致性。

## 1. 项目入口

- 项目说明：README.md（建议初始化后补充）
- 智能体核心规则：本文件
- 全局架构规范：docs/core-rules/02-architecture.md
- 项目初始化技能：harness/skills/initialize-project.md

## 2. 智能体角色定义（路径对齐）

- 规划代理：agents/planner.yaml（任务分解、制定计划）
- 实现代理：agents/implementer.yaml（代码实现、测试编写）
- 评审代理：agents/reviewer.yaml（代码评审、质量校验）
- 测试代理：agents/tester.yaml（验收测试、集成测试）
- 安全审计代理：agents/security-auditor.yaml（安全合规检查）
- 垃圾回收代理：agents/garbage-collector.yaml（技术债务清理）

## 3. 项目配置（环境差异化）
- 基础配置（所有环境共用）：harness/config/base.yaml
- 开发环境配置：harness/config/dev.yaml
- 测试环境配置：harness/config/staging.yaml
- 生产环境配置：harness/config/prod.yaml

## 4. 策略与权限（最小权限原则）
- 基于角色访问控制（RBAC）：harness/policies/rbac/
- 合规规则（GDPR/基线安全）：harness/policies/compliance/
- 密钥管理模板：harness/policies/secrets/env-template.yaml

## 5. 技能库（可直接调用）

- 编写测试：harness/skills/write-tests.md
- UI调试：harness/skills/debug-ui.md
- 代码重构：harness/skills/refactor-code.md
- 结构化意图：harness/skills/structured-intent.md
- 项目初始化：harness/skills/initialize-project.md

## 6. 自动化脚本（批量执行）
- 文档维护：harness/scripts/doc-gardening.sh
- 垃圾回收：harness/scripts/garbage-collection.sh
- 记忆蒸馏：harness/scripts/memory-distillation.sh
- 项目初始化：harness/scripts/initialize-project.sh
- 初始化校验：harness/scripts/initialize-validation.sh

## 7. 工作流编排（标准化执行）
- TDD功能开发（首选）：orchestration/workflows/tdd-feature.yaml
- Bug修复：orchestration/workflows/bug-fix.yaml
- 代码重构：orchestration/workflows/refactoring.yaml

## 8. 任务意图（结构化管理）
- 意图模板：intent/templates/（含初始化模板）
- 活跃任务：intent/active/（当前执行任务）
- 已归档任务：intent/archived/（执行完成任务）

## 9. 依赖管理（安全合规）
- 批准使用包清单：dependencies/approved-packages.yaml
- 版本策略：dependencies/version-policy.md
- 依赖关系图：dependencies/dependency-graph.json

## 10. 知识库（三级优先级）
- 核心规则（必读）：docs/core-rules/
  - 不可妥协规则：01-non-negotiables.md
  - 架构规范：02-architecture.md
  - 质量门禁：03-quality-gates.md
  - 安全基线：04-security-baseline.md
- 领域规范：docs/domain-specs/（各业务领域专属规范）
- 参考资料：docs/references/（API规范、设计系统等）
- 产品规格：docs/product-specs/（需求文档）
- 设计文档：docs/design-docs/（架构设计、模块设计）
- 执行计划：docs/execution-plans/（任务执行计划）
- 技术债务：docs/tech-debt/（债务跟踪、清理计划）
- 自动生成文档：docs/agent-generated/（代理生成的API文档、数据库文档）

## 11. 代码模板（标准化生成）
- 领域模块模板：templates/domain/
- API接口模板：templates/api/
- 测试模板（验收/单元/集成）：templates/test/
- UI组件模板：templates/component/

## 12. 可观测性（全链路追踪）
- 执行追踪：observability/traces/（任务执行轨迹）
- 性能指标：observability/metrics/（代理执行效率、代码质量指标）
- 监控仪表板：observability/dashboards/（可视化监控）
- 审计日志：observability/audits/（文件访问、命令执行日志）

## 13. 代理记忆（经验复用）
- 经验教训：memory/lessons-learned/（常见错误、最佳实践）
- 上下文缓存：memory/context-cache/（领域上下文摘要）
- 人类反馈：memory/feedback/（评审意见、纠正记录）

## 14. 源代码与测试
- 主源代码：src/（按领域划分）
- 验收测试：tests/acceptance/（TDD先行）
- 单元测试：tests/unit/（业务逻辑测试）
- 集成测试：tests/integration/（模块集成测试）

## 标准工作流程（强制执行）
1. 人类/代理在intent/active/创建结构化任务意图（使用intent/templates/模板）
2. 代理读取本文件，明确目录定位和核心规则
3. 代理调用对应技能（harness/skills/），按工作流执行任务
4. 在src/和tests/中完成开发、测试，遵循docs/core-rules/规范
5. 执行自检（运行测试、校验规范），通过后提交
6. 任务完成后，将意图文件归档到intent/archived/
7. 提取经验教训，更新到memory/lessons-learned/

### STEP 5: 初始化校验

1. 调用harness/scripts/initialize-validation.sh脚本，校验目录结构完整性
2. 校验.gitignore、AGENTS.md文件是否存在且内容完整
3. 校验所有必要目录是否创建成功，缺失目录自动补全
4. 校验完成后，输出校验报告

### STEP 6: 完成确认（标准化输出）
输出以下固定格式的成功消息，确保代理可识别初始化完成：
✅ 项目初始化完成
✅ 所有标准目录结构已创建（共32个核心目录）
✅ .gitignore文件已生成（符合2026年5月规范）
✅ AGENTS.md文件已生成（完整版知识地图）
✅ 初始化校验通过，无缺失目录/文件
✅ 项目已完全就绪，可执行后续任务（建议先创建结构化意图）

## 异常处理

1. 目录创建失败：输出具体失败目录，提示检查权限，跳过该目录并继续执行其他步骤
2. 文件生成失败：删除不完整文件，重新生成，若多次失败则输出错误提示，终止执行
3. 权限不足：输出权限不足提示，指定需要的权限（参考rbac/initializer.yaml），终止执行
4. 目录/文件冲突：输出冲突列表，提示手动处理冲突后重新执行，跳过冲突项

## 维护说明

1. 本技能需与initialize-project.sh脚本配套使用，确保自动化执行
2. 若目录结构更新，需同步修改本技能的STEP 2和脚本内容
3. 每季度更新一次本技能，对齐Harness Engineering最新最佳实践
