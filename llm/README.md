# Homebrew tap for LLM agents

This directory tells an AI assistant how this tap works, so it does not edit a formula
that the next release overwrites. The skill is
[`skills/anastylosis-tap/`](skills/anastylosis-tap/SKILL.md), in the
[Agent Skills](https://agentskills.io) format.

It is only useful in a checkout of this repository. Copy the folder to where your
assistant looks for a project's skills, and start a new session:

| Assistant | Folder in the checkout |
|---|---|
| Claude Code | `.claude/skills/` |
| OpenAI Codex | `.agents/skills/` |
| Grok Build, OpenCode | reads `.claude/skills/` too |

An assistant without skills can be told to read the file, or given its text as a system
prompt.
