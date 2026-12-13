class Dene < Formula
  desc "Run commands, tests and local CI steps in isolated CoW snapshots"
  homepage "https://github.com/desxz/dene"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "400449ebee496734d000a622293255aae17c42fb1e3cd2f221f0229d95cd467b"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9cb751da725f0142867d655e9d75bd3c1930a4f3a56277eb21f131af561162d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cba2930a177b5d1c9c53633bb6d3be71c62098ffff807381e5bd3520afb3d7a1"
    end

    on_intel do
      url "https://github.com/desxz/dene/releases/download/v0.1.0/dene-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a10abe20d44b43c28a917e8f81a47d57714a03d989a43c7256d429081832b4f9"
    end
  end

  def install
    # Homebrew stages a single-directory tarball by its contents,
    # so the binary may sit at the stage root or one level down.
    STDERR.puts "DEBUG CWD=#{Dir.pwd} ENTRIES=#{Dir.entries('.').inspect}"
    bin.install "dene-v#{version}-aarch64-apple-darwin/dene"
  end

  test do
    assert_match "dene #{version}", shell_output("#{bin}/dene --version")
  end
end
