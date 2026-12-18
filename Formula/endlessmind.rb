class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.5/endlessmind-0.1.5-macos-arm64.tar.gz"
      sha256 "1508da1b87ca917f66adc65ab5101b2032a1eb78482665306abda6e5695a4328"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.5/endlessmind-0.1.5-macos-x64.tar.gz"
      sha256 "4b697f7da77475c44c33bb316c565b0416b6bb2d05bffd6abf91eaeda7593c52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.5/endlessmind-0.1.5-linux-arm64.tar.gz"
      sha256 "38c883b498eda0f888d222586588cfa13618205e947b8351c709a07a3f30c68b"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.5/endlessmind-0.1.5-linux-x64.tar.gz"
      sha256 "98d3a330461a1ef1afb74a81ce0c97665782074f4bb23fa4de941540be8c3e7e"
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
