cask "myime" do
  version "0.1.0"
  sha256 "3db122d249024873bb5cef4f963d66ec3bb037b9ba0217110c5907a153c63bde"

  url "https://github.com/aaa2015/homebrew-ss/releases/download/myime-v#{version}/myime-macos-#{version}.tar.gz"
  name "myime"
  desc "Chinese Pinyin & Xiaohe Shuangpin input method for macOS (powered by Rime)"
  homepage "https://github.com/aaa2015/homebrew-ss/releases/tag/myime-v#{version}"

  depends_on macos: ">= :ventura"
  depends_on formula: "librime"

  preflight do
    build_root = staged_path/"myime-macos-#{version}"
    system_command "/bin/bash", args: ["#{build_root}/macos/build.sh"]
    librime_dylib = HOMEBREW_PREFIX/"opt/librime/lib/librime.dylib"
    frameworks = build_root/"macos/build/myime.app/Contents/Frameworks"
    if librime_dylib.exist? && !(frameworks/"librime.dylib").exist?
      FileUtils.cp librime_dylib, frameworks/"librime.dylib"
      system_command "/usr/bin/codesign",
                     args: ["--force", "--deep", "--sign", "-", "#{build_root}/macos/build/myime.app"]
    end
  end

  input_method "myime-macos-#{version}/macos/build/myime.app"

  postflight do
    app_path = "#{Dir.home}/Library/Input Methods/myime.app"
    system_command "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister",
                   args: ["-f", app_path]
    system_command "/usr/bin/swift",
                   args: ["-e", "import Carbon; TISRegisterInputSource(URL(fileURLWithPath: \"#{app_path}\") as CFURL)"]
    system_command "/usr/bin/killall", args: ["myime"], must_succeed: false
  end

  caveats <<~EOS
    If "myime" does not appear immediately under:
      System Settings -> Keyboard -> Input Sources -> + -> Simplified Chinese
    please log out and back in once.
  EOS
end
