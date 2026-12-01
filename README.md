# Kalut Homebrew tap

Install KalutX on macOS or Linux:

```sh
brew install kalut-ai/tap/kalutx
kalutx review-mr --help
```

To upgrade an existing installation:

```sh
brew update
brew upgrade kalutx
```

The formula uses the CLI archive published by KalutX, verifies its SHA-256 checksum, and installs the pinned Codex dependency for the machine. The tap checks for promoted releases daily and tests candidate updates on macOS and Linux. [KalutX documentation](https://github.com/Kalut-AI/KalutX/tree/kalutx/kalutx)
