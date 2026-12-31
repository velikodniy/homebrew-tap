# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.6.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.7-6098544143237120/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "b73ec87ea168deea833c903494dfb0db6b5cbf8c0611f9525ccaabd604d801b8"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.7-6098544143237120/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "b3849ce9db530a0191da8c5ff6c4a4c58e2a31bb1fe3631dba3af107ac4c8dd5"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.7-6098544143237120/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "64e6b4a11b351e6b9a7bdd17763671cc0ed1bb49a439c2d0395d6057981b1200"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.7-6098544143237120/linux-x64/cli_linux_x64.tar.gz"
      sha256 "5b977614001ccb9463753b89073c78ad2a38cb1f28f411512f9f1764e8d7f597"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
