class Vibeband < Formula
  desc "Ambient sound generator for your terminal"
  homepage "https://github.com/daveliu/vibeband"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daveliu/vibeband/releases/download/v#{version}/vibeband-aarch64-apple-darwin.tar.gz"
      sha256 "684e259227b5b1f5a2b308c704630a6bb4e90fc29be3ad38d8b2b584769ab4b9"
    else
      url "https://github.com/daveliu/vibeband/releases/download/v#{version}/vibeband-x86_64-apple-darwin.tar.gz"
      sha256 "98bf7131b4a74ad5a2fcf1b0bdfbc79fd67cf12051ef204ee37692849ee249b7"
    end
  end

  on_linux do
    url "https://github.com/daveliu/vibeband/releases/download/v#{version}/vibeband-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d5e0c99de7f28fbea2ac8430e1cde20eeb248b07eb068a57dd5084d4a9c600b5"
  end

  def install
    bin.install "vibeband"
  end

  test do
    assert_match "vibeband", shell_output("#{bin}/vibeband --help")
  end
end
