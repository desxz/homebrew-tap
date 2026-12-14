class Dene < Formula
  desc "Run commands, tests and local CI steps in isolated CoW snapshots"
  homepage "https://github.com/desxz/dene"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2d8d85936b38935ac41f15037ad5765f4742f231cfa5346d93c4527fc8260acf"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a5127796a9151be9cf5e87e2261bc295c133db4508e41a58b5be2d6289156c21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c5b5fcc0a26edc6d740c26c67fd7a580b9218c2332127665911f8437c0b0724"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "496bdaf25d530c92385358d888f5f2a4e14fc571ba9f0b9577d7f9bc5cd4d79c"
    end
  end

  def install
    bin.install "dene"
  end

  test do
    assert_match "dene #{version}", shell_output("#{bin}/dene --version")
  end
end
