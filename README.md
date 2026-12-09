# homebrew-tap

Official Homebrew tap for CLI tools by [@yuga-hashimoto](https://github.com/yuga-hashimoto).

## Install

```bash
# Compress verbose test & build logs by 80-95% for AI coding agents
brew install yuga-hashimoto/tap/testslim

# Token-efficient Android (ADB) & iOS Simulator CLI for AI coding agents
brew install yuga-hashimoto/tap/mobcli
```

Or tap once and install by name:

```bash
brew tap yuga-hashimoto/tap
brew install testslim mobcli
```

## Available Formulas

| Formula | Description | Repository |
| :--- | :--- | :--- |
| `testslim` | Compress verbose test & build logs by 80–95% for AI coding agents | [yuga-hashimoto/testslim](https://github.com/yuga-hashimoto/testslim) |
| `mobcli` | Token-efficient Android (ADB) & iOS Simulator CLI for AI coding agents | [yuga-hashimoto/mobcli](https://github.com/yuga-hashimoto/mobcli) |

## Automatic Updates

Formulas in `Formula/` are automatically synchronized from GitHub Releases via `.github/workflows/update-formulas.yml`.
