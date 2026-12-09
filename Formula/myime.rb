# Homebrew Formula for myime
# Chinese Pinyin & Xiaohe Shuangpin input method for macOS (powered by Rime)
#
# Install:  brew tap aaa2015/ss && brew install aaa2015/ss/myime
# Upgrade:  brew upgrade aaa2015/ss/myime

class Myime < Formula
  desc "Chinese Pinyin & Xiaohe Shuangpin input method for macOS (powered by Rime)"
  homepage "https://github.com/aaa2015/homebrew-ss/releases/tag/myime-v0.1.0"
  url "https://github.com/aaa2015/homebrew-ss/releases/download/myime-v0.1.0/myime-macos-0.1.0.tar.gz"
  sha256 "3db122d249024873bb5cef4f963d66ec3bb037b9ba0217110c5907a153c63bde"
  version "0.1.0"
  license "MIT"

  depends_on :macos
  depends_on "librime"

  def install
    system "bash", "macos/build.sh"
    dylib = Formula["librime"].opt_lib/"librime.dylib"
    frameworks = Pathname("macos/build/myime.app/Contents/Frameworks")
    unless (frameworks/"librime.dylib").exist?
      cp dylib, frameworks/"librime.dylib"
      system "codesign", "--force", "--deep", "--sign", "-", "macos/build/myime.app"
    end
    prefix.install "macos/build/myime.app"
  end

  def caveats
    <<~EOS
      To install or update myime in macOS Input Methods, run:
        rm -rf "$HOME/Library/Input Methods/myime.app"
        cp -R "#{prefix}/myime.app" "$HOME/Library/Input Methods/myime.app"
        killall myime 2>/dev/null || true

      Then log out and back in (if first time), and add "myime" in:
        System Settings -> Keyboard -> Input Sources
    EOS
  end

  test do
    assert_predicate prefix/"myime.app/Contents/MacOS/myime", :exist?
  end
end
