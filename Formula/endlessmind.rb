class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.4/endlessmind-0.1.4-macos-arm64.tar.gz"
      sha256 "b95693752172be619c216cb54048904ece40b8fd1d052a82cf4a48357c0c3bc5"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.4/endlessmind-0.1.4-macos-x64.tar.gz"
      sha256 "065d2aeec008ef168ddfa7dad7838f5bca0eace40cfe068762b81490ae7adc61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.4/endlessmind-0.1.4-linux-arm64.tar.gz"
      sha256 "20e88946e48d080b3344708e98c3484449c35930f6a834245bfe8c0e90c46dfb"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.4/endlessmind-0.1.4-linux-x64.tar.gz"
      sha256 "a3f792ee4f8d719a1e5afd3f75d15f3869a97ab6b491f24aa63374dafc786869"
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
