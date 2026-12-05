class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.0/endlessmind-0.1.0-macos-arm64.tar.gz"
      sha256 "7146c364a658b88f763fbe0710ecb0782d5598888fa7b4c382d98109d44f99dc"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.0/endlessmind-0.1.0-macos-x64.tar.gz"
      sha256 "c785545253ce67e3cde43b51b4f2c0fd428633d9c45de592d3d1c6d15bd0ff10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.0/endlessmind-0.1.0-linux-arm64.tar.gz"
      sha256 "779fc2b0a4870aa67bb1cc15a7492f5b0b2effe2af7ee2f3b49c219e5339bc6f"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.0/endlessmind-0.1.0-linux-x64.tar.gz"
      sha256 "059c252061f983a700e4d50c7c68847087b934f0e963abb8cb4598d4425a40c3"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"endlessmind"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/endlessmind")
  end
end
