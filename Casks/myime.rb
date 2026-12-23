cask "myime" do
  version "0.1.1"
  sha256 "2ed534036453b6ea12456f038dd8e3deec6eb964168183f4c20e12cd1450039f"

  url "https://github.com/aaa2015/homebrew-ss/releases/download/myime-v#{version}/myime-macos-#{version}.tar.gz"
  name "myime"
  desc "Chinese Pinyin & Xiaohe Shuangpin input method (powered by Rime)"
  homepage "https://github.com/aaa2015/homebrew-ss/releases/tag/myime-v#{version}"

  depends_on formula: "librime"
  depends_on macos: :ventura

  input_method "myime-macos-#{version}/macos/build/myime.app"

  preflight_steps do
    run "/bin/bash",
        args:           ["{{staged_path}}/myime-macos-{{version}}/macos/build.sh"],
        writable_paths: ["{{staged_path}}/myime-macos-{{version}}"],
        print_stdout:   true
  end

  postflight_steps do
    terminate_process "myime"
  end

  caveats <<~EOS
    If "myime" does not appear immediately under:
      System Settings -> Keyboard -> Input Sources -> + -> Simplified Chinese
    please log out and back in once.
  EOS
end
