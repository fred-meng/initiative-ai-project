# AI项目结构初始化构建SKILL
面向AI/Harness Engineering体系的标准化工作空间一键搭建技能

## 概述
本技能用于**全自动生成标准化、生产级AI项目目录结构**,严格遵循统一命名规范、目录层级、文件格式划分与工程治理规范.

自动生成内容包含:
- 完整标准项目目录树
- 规范标准版 '.gitignore'
- 完整版导航知识地图 'AGENTS.md'
- 项目初始化脚本 + 结构校验脚本
- 结构化任务意图模板
- 最小权限 RBAC 角色权限配置

## 核心能力
- 一键初始化完整工程结构
- 统一小写连字符命名、无图标无特殊符号
- 严格区分 Markdown / YAML / JSON 格式边界
- 内置目录结构完整性校验
- 遵循最小权限安全原则
- 自动冲突检测、跳过已存在目录

## 目录与格式规范
目录规范:
- 全部小写 + 连字符分隔
- 无表情图标、无大写混搭、无特殊字符
- 严格划分:代理角色 / 配置策略 / 编排工作流 / 记忆体系 / 文档库 / 代码模板

文件格式最优约定:
- '.md': 规则说明、技能文档、架构规范、经验总结
- '.yaml': 配置、角色、工作流、权限策略、任务模板
- '.json': 纯机器数据、缓存快照、审计日志、自动生成数据

## 快速使用
### 方式一: 执行初始化脚本
```bash
chmod +x harness/scripts/initialize-ai-project.sh
./harness/scripts/initialize-ai-project.sh
```

### 方式二: AI Agents调用技能
直接让Agent执行: 调用initialize-ai-project技能, 自动构建整套工作空间.

### 方式三: 使用结构化意图模板
复制 intent/templates/initialize-ai-project.yaml 到 intent/active/, 填写参数后由代理自动执行初始化.

## 结构校验
```bash
./harness/scripts/initialize-ai-project-validation.sh
```
## 权限配置
RBAC 最小权限策略文件位置：
harness/policies/rbac/initialize-ai-project.yaml

## 开源协议
MIT
