# Homebrew Tap: aaa2015/ss

This is a Homebrew tap for personal tools.

## Installation

```bash
# Add the tap
brew tap aaa2015/ss
```

## Available Formulae

| Formula | Description |
|---------|-------------|
| myss | Socket statistics tool for macOS (Linux ss command clone) |
| myime | Chinese Pinyin & Xiaohe Shuangpin input method for macOS (powered by Rime) |

## myime

```bash
# Install (automatically builds, installs into ~/Library/Input Methods, and registers)
brew install --cask aaa2015/ss/myime
```

Then add **myime** in **System Settings → Keyboard → Input Sources → + → Simplified Chinese** (log out and back in if it doesn't appear immediately).

## myss

```bash
# Install
brew install aaa2015/ss/myss

# Show listening TCP/UDP sockets with process info
myss -tulnp

# Show established connections
myss -t state established
```

## More Information

- [myime Release (macOS)](https://github.com/aaa2015/homebrew-ss/releases/tag/myime-v0.1.0)
- [myss Repository](https://github.com/aaa2015/myiosss)

## License

MIT License
