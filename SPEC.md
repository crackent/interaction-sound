# Interaction Sound - Specification

## Overview

A global skill for opencode that plays a notification sound when the agent finishes a task or queries the user, so the user knows to check the terminal.

## Requirements

- Play a `.wav` sound file on task completion or user-facing questions
- Cross-platform support (Windows, macOS, Linux)
- Short sound duration (under 2 seconds) to avoid disrupting workflow
- Global installation via opencode skills system

## File Structure

```
interaction-sound/
├── SKILL.md          # Skill instructions loaded by opencode
├── play-sound.ps1    # Cross-platform PowerShell sound player
├── sound.wav         # Default notification sound (44100Hz, 880Hz tone, 0.5s with fade-out)
├── README.md         # Documentation
└── SPEC.md           # This file
```

## Behavior

### Trigger Conditions

The sound plays when:

- A non-trivial task is completed (file edits, code generation, script execution)
- A question is presented to the user
- A multi-step operation finishes
- Search/exploration results are returned

### Non-Trigger Conditions

The sound does NOT play when:

- Starting a task
- During intermediate steps of a larger task
- A task fails or errors (the error itself signals the user)

### Platform Support

| Platform | Method |
|----------|--------|
| Windows  | `System.Media.SoundPlayer.PlaySync()` |
| macOS    | `afplay` |
| Linux    | `aplay` or `paplay`, fallback to `[console]::beep` |

## Sound File

- Format: PCM WAV, 16-bit, mono
- Sample rate: 44100 Hz
- Frequency: 880 Hz (A5 note)
- Duration: 0.5 seconds
- Envelope: Linear fade-out

## Installation

```bash
npx skills add crackent/interaction-sound -g -y
```

Or manually copy to `~/.agents/skills/interaction-sound/`.

## License

MIT
