# AA1 Labs Homebrew Tap

```sh
brew tap AA1labs/tap
brew trust AA1labs/tap
brew install --cask raymate      # or: disklyzer, windowbadge
```

Homebrew asks you to trust a tap outside its own repositories before it will read a cask from
it; the second line is that, once.

[RayMate](https://raymate.app) is an AI launcher for macOS: chat, quick prompts and on-device
dictation. Apple Silicon, macOS 12 or later. The app updates itself, so Homebrew installs it
and then leaves it alone.

[DiskLyzer](https://aa1labs.com/disklyzer) shows what is using your disk and what is safe to
remove. Apple Silicon, macOS 15 or later. The app updates itself from
0.9.1 on.

[WindowBadge](https://github.com/AA1labs/WindowBadge) tells VS Code and Cursor windows apart with
colours, logos and floating badges. Apple Silicon, macOS 14 or later. Update it with
`brew upgrade --cask windowbadge`.
