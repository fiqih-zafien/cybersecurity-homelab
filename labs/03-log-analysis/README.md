# Lab 03 — Log Analysis

## Objective

Learn how operating systems record events and how to interpret basic log entries.

## Suggested exercises

1. Inspect recent system journal entries with `journalctl -n 50 --no-pager`.
2. Filter entries by priority using `journalctl -p warning -n 30 --no-pager`.
3. Identify timestamps, service names, and messages.
4. Use synthetic sample logs for exercises involving authentication events.
5. Write a short report describing observations and limitations.

## Privacy

Do not publish raw authentication logs or logs containing usernames, IP addresses, tokens, or other personal or sensitive information. Redact or synthesize data first.
