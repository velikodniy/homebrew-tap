# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.24"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.24-5270640559783936/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "a0b8efcf888738fb0abc9d6f011a9c105e8b301d45f9132717e712741414b0ab"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.24-5270640559783936/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "0ae614d6af70ae34e240d3dc28d408c8a2bada7e6f093d10062bf4334de177d0"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.24-5270640559783936/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "f52384af98841b81c8ed47748301688a3df011e47da67c5f0592c525a64f2a36"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.24-5270640559783936/linux-x64/cli_linux_x64.tar.gz"
      sha256 "65bbc9ed7e880eece4a7ff8a81c16fd7f469010384080708a531cf3f1fe1520e"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
