---
name: kimi-delegate
description: Delegate the current coding task to Kimi (Moonshot AI's kimi-code CLI) for execution. ONLY activate when the user explicitly mentions 'kimi', 'Kimi', 'use kimi', 'ask kimi', 'let kimi', or 'kimi:' in their message.
license: MIT
metadata:
  author: linxule
  version: "1.0.0"
---

# Kimi Delegate

This skill delegates the current task to Kimi (Moonshot AI's `kimi-code` CLI) as a second agent that can read, write, and execute commands in the project.

## Activation rule — STRICT

**Only use this skill if the user explicitly mentions Kimi.**  
Examples of valid triggers:

- "use kimi to refactor this"
- "ask kimi to fix the bug"
- "let kimi handle this feature"
- "kimi: implement the login flow"
- "Kimi, please review and edit"
- "delegate to kimi"
- "نفذ بواسطة كيمي"

If the user did **not** mention Kimi explicitly, **do not use this skill**. Continue with your normal workflow.

## Pre-flight check

Before delegating, verify:

1. `kimi` is installed: `which kimi`
2. You are in the correct project directory.
3. You have the user's exact request.

If Kimi is not installed, tell the user to install it from https://kimi.com/code/docs.

## How to delegate

Run Kimi in non-interactive prompt mode with the user's task. Use the helper script installed with this skill:

```bash
bash "${SKILL_DIR:-~/.claude/skills/kimi-delegate}/scripts/kimi-delegate.sh" "<exact user request>"
```

Or run Kimi directly:

```bash
kimi -p "You are Kimi, an expert software engineer working in $(pwd). The user asked: <exact user request>. Please implement the requested changes, run relevant tests if they exist, and report what you changed. Avoid destructive operations (rm -rf, git reset --hard, database drops, etc.) unless explicitly requested."
```

Replace `<exact user request>` with the user's full request, including any context they provided (files, line numbers, design constraints, etc.).

## After Kimi finishes

1. Read Kimi's output.
2. If Kimi made file changes, use your own tools to verify the changes (read the modified files, run tests, etc.).
3. Summarize the result for the user, including:
   - What Kimi changed
   - Any tests that were run
   - Any issues or follow-ups needed

## Safety guardrails

- Do NOT use this skill unless Kimi was explicitly mentioned.
- Do NOT pass destructive commands to Kimi unless the user explicitly asks for them.
- Do NOT use this skill for simple read-only questions unless the user explicitly asks Kimi.
- Always review Kimi's changes before declaring the task complete.
