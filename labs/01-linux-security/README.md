# Lab 01 — Linux Security Fundamentals

## Objective

Understand basic Linux security concepts by inspecting the local lab machine.

## Environment

- Ubuntu Linux (native, VM, or WSL2)
- A non-production machine that I administer
- Bash terminal

## Exercises

### 1. Identify the current user

```bash
whoami
id
```

Explain the current account and its group memberships.

### 2. Inspect file permissions

```bash
ls -l
stat /etc/passwd
```

Explain the owner, group, and permission bits. Do not modify system files during this introductory exercise.

### 3. Inspect running processes

```bash
ps aux
```

Identify a few familiar processes. Avoid terminating processes as part of this exercise.

### 4. Inspect listening sockets

```bash
ss -tuln
```

Record what a listening socket means. A listening port is not automatically a vulnerability; context and exposure matter.

### 5. Review system information

```bash
uname -a
cat /etc/os-release
```

Record the kernel and distribution information, omitting sensitive host details from public reports.

## Results

Complete the experiment report using [the methodology template](../../docs/methodology.md).

## What I learned

_To be completed after performing the lab. Do not claim results before running the commands._
