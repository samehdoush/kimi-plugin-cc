# Kimi Delegate Skill

A cross-agent skill that lets you delegate coding tasks to [Kimi](https://kimi.com/code) (Moonshot AI's `kimi-code` CLI) from Claude Code, Codex, Cursor, and any other agent that supports the [Agent Skills](https://skills.sh) format.

## Why this skill?

- Use Kimi as a second agent for implementation, refactoring, bug fixes, and more.
- Kimi is only invoked when you explicitly mention it — no accidental delegation.
- Works across multiple agents via `npx skills`.

## Requirements

- [kimi-code CLI](https://kimi.com/code/docs) installed and authenticated on your machine.
- An agent that supports Agent Skills (Claude Code, Codex, Cursor, OpenCode, etc.).

## Install

```bash
npx skills add samehdoush/kimi-plugin-cc
```

Or install only this skill:

```bash
npx skills add samehdoush/kimi-plugin-cc --skill kimi-delegate
```

## Usage

Mention Kimi explicitly in your prompt:

```bash
use kimi to refactor the auth module
```

```bash
kimi: implement the login page
```

```bash
ask kimi to fix the failing test in src/utils.test.ts
```

```bash
let kimi handle the database migration
```

## How it works

When you mention Kimi, your agent loads this skill and delegates the task to the locally installed `kimi` CLI via:

```bash
kimi -p "<your request>"
```

Kimi then works directly in your project directory, edits files, runs tests, and reports back.

## Safety

- This skill only activates when you explicitly mention Kimi.
- Kimi runs in auto mode, so destructive operations should only be requested intentionally.
- Always review Kimi's changes before committing.

## License

MIT
