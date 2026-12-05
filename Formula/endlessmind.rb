class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.3/endlessmind-0.1.3-macos-arm64.tar.gz"
      sha256 "6c910dc9376e203ae47dbf3f415eb206dd3436e153a78194b7d3a8dd560b2e22"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.3/endlessmind-0.1.3-macos-x64.tar.gz"
      sha256 "2a9715b4f3cd96d5be732bef48770400ac4a609f3c364964abc1238ed6c3891c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.3/endlessmind-0.1.3-linux-arm64.tar.gz"
      sha256 "a5b83663ee162259a1a6c09fc25c3b86f2bf6fb7d0ef722b79479ed989259a82"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.3/endlessmind-0.1.3-linux-x64.tar.gz"
      sha256 "cde5464c9e98a8cae68b7de5c5d1b347520b3c68e48589b98b3341754b148494"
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
