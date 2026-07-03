# Contributing to Cyber Tools ASAP Lab

This lab is for **authorized testing and learning only**. Before contributing, understand the legal and security implications.

---

## 🚨 Prerequisites

Before making ANY contribution:

- [ ] Read **SECURITY_AND_LEGAL.md** (non-negotiable)
- [ ] You understand: **Unauthorized testing is a federal crime**
- [ ] You agree to test only YOUR OWN systems or with written permission
- [ ] You will not use this lab to attack, scan, or exploit systems you don't own

---

## 📋 Contributing Guidelines

### What We Welcome

✅ **Lab improvements:**
- Better documentation
- New lab scenarios (more vulnerable apps)
- Better tool guides
- Automation scripts
- Security hardening
- Bug fixes

✅ **Educational content:**
- New tool documentation
- How-to guides
- Safer lab setups
- Best practices
- CTF walkthroughs (that you solved yourself)

❌ **What we do NOT accept:**

- Exploit code targeting production systems
- Tools for illegal scanning/hacking
- Credentials or API keys
- Private security vulnerabilities (report to vendors instead)
- Content that encourages illegal activity

---

## How to Contribute

### Step 1: Set Up Your Environment

```bash
# Clone the repo
git clone https://github.com/bttecs/cyber-tools-asap-lab.git
cd cyber-tools-asap-lab

# Create your branch
git checkout -b feature/your-improvement

# Copy .env.example
cp .env.example .env
# Edit .env with YOUR lab values (never commit)
```

### Step 2: Make Changes

```bash
# Edit files
nano labs/99-my-new-lab.md

# Test your changes
bash scripts/check-tools.sh
docker compose up -d
# ... test the lab ...
docker compose down

# Verify no secrets in your changes
git diff | grep -iE "password|api_key|secret|token"
# Expected: (nothing)
```

### Step 3: Commit & Push

```bash
# Stage changes
git add labs/99-my-new-lab.md

# Commit with clear message
git commit -m "Add new lab scenario: XXX"

# Push to your branch
git push origin feature/your-improvement
```

### Step 4: Create Pull Request

1. Go to: https://github.com/bttecs/cyber-tools-asap-lab/pulls
2. Click "New Pull Request"
3. Select your branch
4. Describe your changes:
   - What you added/fixed
   - Why it's valuable
   - Any testing you did
5. Submit

### Step 5: Code Review

Maintainers will review for:
- ✅ No illegal content
- ✅ No real credentials or secrets
- ✅ Clear documentation
- ✅ Lab works correctly
- ✅ Follows legal guidelines

Address feedback and update your PR. When approved, maintainer merges.

---

## 📝 Lab Template

When adding a new lab, use this structure:

```markdown
# Lab XX: [Tool Name]

## Objectives
- What will students learn?
- What skills do they gain?

## Prerequisites
- Previous labs that must be complete
- Required tools/software

## Safety Rules
- How to use this tool safely
- What NOT to test

## Hands-On Exercises
1. Exercise 1: [Description]
2. Exercise 2: [Description]
3. Exercise 3: [Description]

## Expected Output
- What should happen when they succeed
- Where to save results (reports/)

## Resources
- Official tool docs
- References
- Further learning

## Troubleshooting
- Common issues and fixes
```

---

## ✅ Contribution Checklist

Before submitting a PR, verify:

- [ ] Read SECURITY_AND_LEGAL.md
- [ ] No API keys, passwords, or credentials in code
- [ ] No illegal content
- [ ] No real exploit code
- [ ] Tested the lab (if applicable)
- [ ] Followed existing documentation style
- [ ] Clear commit messages
- [ ] Links work (if included)
- [ ] No copyrighted material without attribution

---

## 🔒 Security Sensitive Contributions

If you found a vulnerability in a tool used by this lab:

1. **Do NOT open a GitHub issue** (makes it public)
2. **Report to the tool vendor** (not this repo)
3. **Allow 90 days** for them to patch
4. **Then update** the lab with the fix

Example: If you find a bug in Nmap:
- Report: https://bugzilla.nmap.org
- Wait for patch
- Update our documentation
- Submit PR to lab

---

## 📞 Questions?

- **Legal/security question:** Email security@bttecs.com
- **Lab help:** Open an Issue with `[HELP]` tag
- **Bug report:** Open an Issue with `[BUG]` tag
- **Feature request:** Open an Issue with `[FEATURE]` tag

---

## 🙏 Thank You

Thank you for contributing to ethical cybersecurity education!

By contributing, you:
- Help others learn safely
- Make security education accessible
- Follow responsible disclosure principles
- Support authorized testing practices

---

**Remember:** With great security knowledge comes great responsibility. Use it wisely. Use it legally.

Last Updated: May 2026
