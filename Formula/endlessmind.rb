class Endlessmind < Formula
  desc "Run and host Endless Mind games"
  homepage "https://endlessmind.com/"
  version "0.1.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.7/endlessmind-0.1.7-macos-arm64.tar.gz"
      sha256 "523da71bac850f2986916aee7e6950c411a17d8f7589c93aa54335ea2e4aa3a0"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.7/endlessmind-0.1.7-macos-x64.tar.gz"
      sha256 "e2fd8da30987c2ec9cdaf46533c7fa903bd54d64166be6e5bd8afa29aea970cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.7/endlessmind-0.1.7-linux-arm64.tar.gz"
      sha256 "dc961abe1fce0c934f417c0a77aaa8a96e323930df49e8104a0e874f7c0ddb85"
    end
    on_intel do
      url "https://github.com/freeideas/EndlessMind/releases/download/v0.1.7/endlessmind-0.1.7-linux-x64.tar.gz"
      sha256 "63dc64bd687045aebc5c1dcd411d05b93e8b11f341b219cf64e654b3388a11ba"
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
