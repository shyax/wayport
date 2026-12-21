# After each release, update `version` and the sha256 values from the release's .sha256 files.
class Wayport < Formula
  desc "SSH tunnel manager for the terminal"
  homepage "https://github.com/shyax/wayport"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shyax/wayport/releases/download/v0.1.1/wayport-darwin-arm64.tar.gz"
      sha256 "aa1c7dc32c5fb8df278b5270df67a8ba3e6748f8839c04bea7684d5758945438"
    end
    on_intel do
      url "https://github.com/shyax/wayport/releases/download/v0.1.1/wayport-darwin-x64.tar.gz"
      sha256 "150546909aeb73d34050b6bebe1a6eaa74023fe4e60419cb192613a7d0613de2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shyax/wayport/releases/download/v0.1.1/wayport-linux-amd64.tar.gz"
      sha256 "dd6ee5790adb6cc9984e5c1abc0bf6f051142e72430577498e28d197b6e17b83"
    end
  end

  def install
    bin.install "wayport"
  end

  test do
    assert_match "wayport", shell_output("#{bin}/wayport --version")
  end
end
