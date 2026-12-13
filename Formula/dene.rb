class Dene < Formula
  desc "Run commands, tests and local CI steps in isolated CoW snapshots"
  homepage "https://github.com/desxz/dene"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "7a5ba5461bc99c0d5eb456c52a046751ce62ec2e01bfd23d351472c3e0dd8546"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "aa25b60e109995fa1d8d4aa1788bbc1b32017aa71bea57db11dc2508c2be2bdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "009d57f18d798dfa5c1b5a88399bfa6dda7d5275954c1a6dacfc32d088a0bff3"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92051780ae9debe3017e62007d34c5a6bada396e17b69e06cf965f8a0ada6572"
    end
  end

  def install
    bin.install "dene"
  end

  test do
    assert_match "dene #{version}", shell_output("#{bin}/dene --version")
  end
end
