class Dene < Formula
  desc "Run commands, tests and local CI steps in isolated CoW snapshots"
  homepage "https://github.com/desxz/dene"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "98491838af49315ac461993702c9f7ff3d7a36c8789f8919676dbf3f3c13c340"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1bc0f65570ee6427bdafa2ff9ea694f08a8b0bc97a964eeba4a36b2d1f1bcf1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e27348fd6472e37e065e111805606b272df45629bfb88206b9a33613ed247e70"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0b6c42d63127c283a80d9c7a476daf922cb128c348fc2ee6f02b82621cda731"
    end
  end

  def install
    bin.install "dene"
  end

  test do
    assert_match "dene #{version}", shell_output("#{bin}/dene --version")
  end
end
