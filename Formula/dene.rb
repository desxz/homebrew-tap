class Dene < Formula
  desc "Run commands, tests and local CI steps in isolated CoW snapshots"
  homepage "https://github.com/desxz/dene"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c0a3960788d71c47dc604ba3b5a8eb2b804d887b15967413ac892e8e9349a15e"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fa35c027d8b72b621c7de41c137ed380069804420a271f95dec19712e723a1e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea999717c031aa46537a1aa476e038f99b771abe9041fb7f0e27ae982e5d590b"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "170aa968b430ec8f1773a818d46f9449d3c2fc09a7d3e1e1a576025392a05e70"
    end
  end

  def install
    bin.install "dene"
  end

  test do
    assert_match "dene #{version}", shell_output("#{bin}/dene --version")
  end
end
