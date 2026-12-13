class Dene < Formula
  desc "Run commands, tests and local CI steps in isolated CoW snapshots"
  homepage "https://github.com/desxz/dene"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5e36d22417a6b3ae84f93c49a07cfbf1d3654cd29c957d298b4c8eef93226da4"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe1244fb1346f6f62bdaffb46e83346d61d6849795a2ce8f7e5136eda6d99e2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06518ecae1c358f19cc431a05325d5a3f79ad7b5599575cae6c56d0250df473a"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a939d378a7ebbc7b43c55e3dc0f40c028b19afbb502517653d2a2cfa0e5df587"
    end
  end

  def install
    bin.install "dene"
  end

  test do
    assert_match "dene #{version}", shell_output("#{bin}/dene --version")
  end
end
