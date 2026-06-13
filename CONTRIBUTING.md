# Contributing to CloudSaver

Thank you for your interest in contributing to CloudSaver! This document provides guidelines and information for contributors.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How to Contribute](#how-to-contribute)
- [Development Setup](#development-setup)
- [Skill Structure](#skill-structure)
- [Submitting Changes](#submitting-changes)
- [Reporting Issues](#reporting-issues)
- [License](#license)

## Code of Conduct

Please read and follow our [Code of Conduct](CODE_OF_CONDUCT.md). We are committed to providing a welcoming and inclusive experience for everyone.

## How to Contribute

### Types of Contributions

1. **Bug Reports** - Report issues with existing skills
2. **Feature Requests** - Suggest new features or improvements
3. **Code Contributions** - Submit pull requests with fixes or new features
4. **Documentation** - Improve documentation or add examples
5. **Testing** - Help test skills and report results

### Getting Started

1. Fork the repository
2. Create a new branch for your feature/fix
3. Make your changes
4. Test your changes
5. Submit a pull request

## Development Setup

### Prerequisites

- Git
- Access to cloud services (Supabase, Cloudflare, Redis)

### Setup Steps

```bash
# Clone your fork
git clone https://github.com/yourusername/cloudsaver.git
cd cloudsaver

# Create a branch
git checkout -b feature/your-feature-name

# Make your changes
# ...

# Test your changes
# ...

# Commit and push
git add .
git commit -m "feat: add your feature"
git push origin feature/your-feature-name
```

## Skill Structure

Each skill follows this structure:

```
.claude/skills/<skill-name>/
├── SKILL.md           # Main instructions (required)
├── template.md        # Report template
├── examples/
│   └── sample.md      # Example output
└── scripts/
    └── validate.sh    # Validation script
```

### SKILL.md Format

```markdown
---
name: skill-name
description: What this skill does and when to use it
when_to_use: |
  - Trigger keyword 1
  - Trigger keyword 2
allowed-tools: Bash(command *)
---

# Skill Title

## Instructions

Your instructions here...
```

### template.md Format

Use `{{VARIABLE}}` placeholders for dynamic content:

```markdown
# Report Template

## Section 1

Current value: {{CURRENT_VALUE}}
Optimized value: {{OPTIMIZED_VALUE}}
```

### examples/sample.md Format

Provide a complete example showing expected output:

```markdown
# Example Report

## Section 1

Current value: 100MB
Optimized value: 10MB
Improvement: 90%
```

### scripts/validate.sh Format

```bash
#!/bin/bash
# Validation script
# Usage: ./validate.sh <arguments>

set -e

echo "=== Validation ==="
# Validation logic here
echo "=== Complete ==="
```

## Submitting Changes

### Pull Request Process

1. **Update Documentation** - Update README if needed
2. **Add Tests** - Include validation scripts
3. **Update Examples** - Add/update example output
4. **Commit Messages** - Use conventional commits

### Commit Message Format

```
type(scope): description

[optional body]

[optional footer]
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Formatting
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance

Examples:
```
feat(d1): add index optimization skill
fix(supabase): correct Spend Cap detection
docs(readme): update installation instructions
```

### Pull Request Template

```markdown
## Description

Brief description of changes

## Type of Change

- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update
- [ ] Refactoring

## Testing

- [ ] Validation script passes
- [ ] Examples updated

## Checklist

- [ ] Code follows project style
- [ ] Documentation updated
- [ ] Examples added/updated
- [ ] Validation script added
```

## Reporting Issues

### Bug Reports

Include:
1. **Description** - What happened
2. **Expected** - What should happen
3. **Steps** - How to reproduce
4. **Environment** - OS, runtime version, etc.

### Feature Requests

Include:
1. **Problem** - What problem does this solve
2. **Solution** - Proposed solution
3. **Alternatives** - Other solutions considered
4. **Context** - Additional information

## Cloud Platform Contributions

### Adding New Cloud Platform Support

1. Create new skill directory
2. Add SKILL.md with platform-specific instructions
3. Add template.md with report format
4. Add examples/sample.md with example output
5. Add scripts/validate.sh for validation
6. Update README with new skill
7. Update ROADMAP with platform support

### Improving Existing Skills

1. Identify improvement area
2. Test changes thoroughly
3. Update documentation
4. Submit pull request

## License

By contributing, you agree that your contributions will be licensed under the Apache License 2.0.

## Questions?

- Open an issue for bugs
- Start a discussion for questions
- Join our community chat (coming soon)

Thank you for contributing to CloudSaver! 🎉
