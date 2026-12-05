class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.2/endlessmind-0.1.2-macos-arm64.tar.gz"
      sha256 "0b4110e957618aa8af1c5e10d93f33cb5ddd1aded14a88ce6631c3e7b849294d"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.2/endlessmind-0.1.2-macos-x64.tar.gz"
      sha256 "e7ad58e595c40f9cb6d3ddfad7f3ac45d934bf19cc8679896730389be0f90922"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.2/endlessmind-0.1.2-linux-arm64.tar.gz"
      sha256 "d23dce68f725d216d6e96ac587661a9aa0308eeb5119fcdec7c19aab7d3bb6b6"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.2/endlessmind-0.1.2-linux-x64.tar.gz"
      sha256 "68154bf3ea744ad3164af19c178a341a9c013070c7f53251dbe508de57eef7c4"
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
