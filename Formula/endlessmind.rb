class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.6/endlessmind-0.1.6-macos-arm64.tar.gz"
      sha256 "164271ecfa3476a1d940486adc3705e9effde72d589ef6452b2e6e9e29472684"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.6/endlessmind-0.1.6-macos-x64.tar.gz"
      sha256 "830bf28a2cd52c6c6d3fc90a864d70f68e3ea3960f737c4b0b2fc0e843ff2f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.6/endlessmind-0.1.6-linux-arm64.tar.gz"
      sha256 "5c6b1ceee5bdb32a0b4378bcfb7fb36249fa02f5d3f67dd2f02f31b096c1c069"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.6/endlessmind-0.1.6-linux-x64.tar.gz"
      sha256 "402c4c0f371c1a7e2c679c0f4dd04fcf65cf2e9a87b5cd52f03a06da2ea995f2"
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
