# Initialize AI Project Skill
Standard workspace bootstrap skill for AI/Harness engineering project.

## Overview
This skill automatically generates a **standard, production-grade AI project workspace structure** with unified directory layout, naming conventions, file format rules, and built-in governance.

It will auto create:
- Full standard directory tree
- Standard '.gitignore'
- Complete 'AGENTS.md' navigation map
- Validation script & bootstrap script
- Project initialization intent template
- Minimal RBAC permission policy

## Features
- One-click full workspace initialization
- Strict unified naming & folder hierarchy
- Predefined Markdown / YAML / JSON format specification
- Built-in structure validation
- Minimal permission control by RBAC
- Conflict detection & auto fallback

## Directory Convention
All folders follow:
- Lowercase with hyphen
- No emoji, no special symbol
- Clear separation for agent role / config / workflow / memory / docs / templates

File format rules:
- '.md': Narration, rules, skills, documentation
- '.yaml': Config, workflow, role, policy, template
- ''.json': Pure machine data, cache, snapshot, audit log

## Quick Start
### Option 1: Run bootstrap script
```bash
chmod +x harness/scripts/initialize-ai-project.sh
./harness/scripts/initialize-ai-project.sh
```

### Option 2: Run via AI agent
Call skill: initialize-ai-project to bootstrap the whole workspace automatically.

### Option 3: Use intent template
Copy intent/templates/initialize-ai-project.yaml to intent/active/, fill parameters, then let agent execute.

## Validation
```bash
./harness/scripts/initialize-ai-project-validation.sh
```

## Permission
RBAC policy location:
harness/policies/rbac/initialize-ai-project.yaml

## License
MIT