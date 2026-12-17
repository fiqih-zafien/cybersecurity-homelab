<div align="center">

# Cybersecurity Homelab

### A hands-on learning lab for Linux security, networking, defensive security, and automation.

[![Platform](https://img.shields.io/badge/Platform-Linux-0D1117?style=flat-square&logo=linux&logoColor=FCC624)](https://www.linux.org/)
[![Shell](https://img.shields.io/badge/Shell-Bash-0D1117?style=flat-square&logo=gnubash&logoColor=4EAA25)](https://www.gnu.org/software/bash/)
[![Focus](https://img.shields.io/badge/Focus-Blue%20Team-0D1117?style=flat-square&logo=shield&logoColor=38BDF8)](#learning-objectives)
[![Status](https://img.shields.io/badge/Status-Learning%20in%20Progress-0D1117?style=flat-square)](#roadmap)

**Owner:** [Fiqih Zafien](https://github.com/fiqih-zafien)

</div>

---

## About

This repository documents my learning journey in cybersecurity through controlled, hands-on experiments. I am an undergraduate student exploring the intersection of **cybersecurity, Linux administration, networking, and DevOps**.

The goal is to understand how systems work, identify basic security weaknesses, apply defensive practices, and document the results clearly.

> This is a learning portfolio. Tools and techniques are used only on systems I own or have explicit permission to test.

## Learning objectives

- Build a solid foundation in Linux and networking.
- Understand users, groups, permissions, processes, and services.
- Read and interpret system and authentication logs.
- Practice basic defensive system auditing.
- Write small scripts to automate repeatable checks.
- Document methodology, evidence, findings, and remediation.

## Repository structure

```text
cybersecurity-homelab/
├── docs/                 # Scope, methodology, and learning roadmap
├── labs/
│   ├── 01-linux-security/
│   ├── 02-networking/
│   ├── 03-log-analysis/
│   ├── 04-system-auditing/
│   └── 05-security-automation/
├── scripts/              # Read-only helper scripts
├── reports/              # Sanitized experiment reports
└── screenshots/          # Sanitized visual evidence
```

## Labs

| Lab | Topic | Status |
|---|---|---|
| 01 | Linux Security Fundamentals | In progress |
| 02 | Networking Fundamentals | Planned |
| 03 | Log Analysis | Planned |
| 04 | System Auditing | Planned |
| 05 | Security Automation | Planned |

Each lab should include its objective, environment, steps, observations, evidence, and lessons learned.

## Quick start

### Requirements

- Ubuntu Linux (native, virtual machine, or WSL2)
- Bash
- Git

### Run the baseline audit

```bash
git clone https://github.com/fiqih-zafien/cybersecurity-homelab.git
cd cybersecurity-homelab

chmod +x scripts/linux-baseline-audit.sh
./scripts/linux-baseline-audit.sh
```

The script performs read-only checks and prints a basic system snapshot. It does not change system configuration or claim to be a complete security scanner.

## Documentation

- [Lab scope and safety rules](docs/lab-scope.md)
- [Experiment methodology](docs/methodology.md)
- [Learning roadmap](docs/learning-roadmap.md)
- [Lab 01: Linux Security](labs/01-linux-security/README.md)

## Reporting standard

For every experiment, document:

1. **Objective** — What question am I investigating?
2. **Environment** — OS, version, and lab setup.
3. **Method** — Commands and steps performed.
4. **Observations** — What did I actually see?
5. **Findings** — What does the evidence mean?
6. **Remediation** — What defensive improvement is appropriate?
7. **Limitations** — What did this experiment not prove?

Never commit passwords, tokens, private keys, personal data, public IP addresses, or unredacted logs.

## Roadmap

- [x] Create repository structure and scope
- [ ] Complete Linux fundamentals checklist
- [ ] Run and document the baseline audit
- [ ] Learn basic network inspection
- [ ] Analyze sample system logs
- [ ] Add a small automation workflow

## Disclaimer

This repository is for education and defensive security practice. All testing must remain within systems and networks that I own or am explicitly authorized to assess. No activity in this repository is intended to disrupt services, access data without permission, or bypass security controls.

---

<div align="center">

*Learn deliberately. Test responsibly. Document clearly.*

</div>
