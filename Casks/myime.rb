cask "myime" do
  version "0.1.3"
  sha256 "ed18011ae98cb1e3e3cf500290b614ef8ef95f04bdfd833d8c045ffd260d3374"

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
    myime 0.1.2 and newer declare a single input mode (com.myime.inputmethod.myime.Hans),
    so the input source entry used by 0.1.1 and earlier is no longer selectable.
    If you are upgrading, remove it and add it back once:
      System Settings -> Keyboard -> Input Sources
      select "myime", press "-", then press "+" -> Simplified Chinese -> myime

    If "myime" does not appear immediately under:
      System Settings -> Keyboard -> Input Sources -> + -> Simplified Chinese
    please log out and back in once.
  EOS
end
