# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.25"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.25-4542227695927296/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "e9ed99d5c5fda4dd3e426382e1b4d89965f52bfedea5883f9539225cb3f408c7"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.25-4542227695927296/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "bd2b65c41a0d5790f162de3b47b5769612d2919a264ef0115aa7eada95fe4782"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.25-4542227695927296/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "b0b2245872d8d1663d62567ecb8c58138c92597aca8ebaabcdfa30b03bfb9115"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.25-4542227695927296/linux-x64/cli_linux_x64.tar.gz"
      sha256 "1b46028b579c9e14ddff352caa5d921a4e9c6bd81cdfa936ab4c48ec5c217210"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
