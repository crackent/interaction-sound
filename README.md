# Interaction Sound

An opencode skill that plays a notification sound when the agent finishes a task or needs user attention.

## Why?

When using opencode in a terminal, you might switch to another window while waiting for a long task. This skill plays a sound so you know when to check back.

## Installation

### Via Skills CLI

```bash
npx skills add crackent/interaction-sound -g -y
```

### Manual

Copy this folder to `~/.agents/skills/interaction-sound/`.

## How It Works

After opencode completes a task or asks a question, it runs a sound command:

- **Windows**: `System.Media.SoundPlayer` (PowerShell)
- **macOS**: `afplay`
- **Linux**: `aplay` / `paplay`

## Custom Sound

Replace `sound.wav` with any valid `.wav` file. Keep it short (under 2 seconds).

## Files

| File | Description |
|------|-------------|
| `SKILL.md` | Skill instructions for opencode |
| `play-sound.ps1` | Cross-platform sound player script |
| `sound.wav` | Default notification sound |

## License

MIT
