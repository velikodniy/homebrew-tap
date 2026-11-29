# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.20"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.20-6722198040346624/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "361b26b1425890022e53d38c8ad5744fe769ead87cc1ec81c722f2c8d1ee7d2e"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.20-6722198040346624/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "57f24d7068cf49f023759a3f930cd9aabc40e973b754d300d2a7191bbec1e13a"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.20-6722198040346624/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "561694715657ff8d3e790fd723de0a5e8be624e95f8b839f171cbafdf334ab9b"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.20-6722198040346624/linux-x64/cli_linux_x64.tar.gz"
      sha256 "7a29d559fed896471a846e067023eee84e4bed60654f1dd0c9e00f70671565eb"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
