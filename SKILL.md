---
name: interaction-sound
description: Plays a notification sound when opencode finishes a task or queries the user. Use this skill proactively after every completed task or user-facing question to alert the user that their attention is needed.
license: MIT
---

# Interaction Sound

This skill plays a notification sound to alert the user whenever opencode finishes a task or asks a question, so the user knows to check the terminal.

## When to Play the Sound

Play the sound in these situations:

- After completing any non-trivial task (file edits, script execution, code generation, etc.)
- After asking the user a question (using the question tool or waiting for input)
- After finishing a multi-step operation
- After returning search/exploration results

You do NOT need to play the sound:

- Before starting a task (avoid redundant noise)
- For intermediate steps within a larger task (only at completion)
- If the task failed or produced an error (the error itself is the signal)

## How to Play the Sound

Run the following command via the Bash tool:

### Windows (PowerShell)

```bash
powershell -c "(New-Object Media.SoundPlayer '{{SKILL_DIR}}/sound.wav').PlaySync();"
```

Or if the terminal supports it:

```bash
powershell -c "[console]::beep(1000,300)"
```

### macOS

```bash
afplay "{{SKILL_DIR}}/sound.wav"
```

### Linux

```bash
aplay "{{SKILL_DIR}}/sound.wav" 2>/dev/null || paplay "{{SKILL_DIR}}/sound.wav" 2>/dev/null || echo -e '\a'
```

The `{{SKILL_DIR}}` placeholder refers to the directory where this skill is installed.

## Platform Detection

Detect the platform from the environment variable `$env:OS` or the system info:

- **Windows**: Use `powershell -c "(New-Object Media.SoundPlayer '...').PlaySync();"`
- **macOS**: Use `afplay`
- **Linux**: Use `aplay` or `paplay` with fallback to `echo -e '\a'`

## Custom Sound File

To use a custom sound file, replace `sound.wav` in the commands above with the path to your preferred `.wav` file. Place the file in the skill directory for portability.

## Important Notes

- Always use `PlaySync()` (synchronous) on Windows to ensure the sound completes before the process exits.
- The sound file must be a valid `.wav` format.
- Keep the sound short (under 2 seconds) to avoid disrupting workflow.
