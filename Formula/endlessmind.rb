class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.1/endlessmind-0.1.1-macos-arm64.tar.gz"
      sha256 "b3cb088baaa67fc5c6c53c63371d778be09fde3a1206099ee96a784fd0808d8c"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.1/endlessmind-0.1.1-macos-x64.tar.gz"
      sha256 "62fcd9e77cdba345974ba35749d6f16e3a377f7ca03550037da6eed8b81bf31b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.1/endlessmind-0.1.1-linux-arm64.tar.gz"
      sha256 "63c022e3b49ff272dc79a5d179aae53316674e776b8b086c421f917986d67d31"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.1/endlessmind-0.1.1-linux-x64.tar.gz"
      sha256 "35b70b610bcab6d7fb8b080877c17ae4c05a0569e07673093402fbaf5e406b52"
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
