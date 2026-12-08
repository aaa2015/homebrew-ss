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
# Install
brew install aaa2015/ss/myime

# Copy into macOS Input Methods
rm -rf "$HOME/Library/Input Methods/myime.app"
cp -R "$(brew --prefix myime)/myime.app" "$HOME/Library/Input Methods/myime.app"
killall myime 2>/dev/null || true
```

Then add **myime** in **System Settings → Keyboard → Input Sources**.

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
