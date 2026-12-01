# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.21"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-6662629461196800/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "e16448a245531879074e2959eb03b181defa25f5b8e70dfb5b2d7a0e9fac1342"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-6662629461196800/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "ca6cfe6b56f4a151da33772b29df55b17c634df5a417463f78aaac9c29bf2be1"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-6662629461196800/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "e12d1b26e0da0010b0fe1a83f5934e3a335be287cd909128f81d91ecb0473400"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.21-6662629461196800/linux-x64/cli_linux_x64.tar.gz"
      sha256 "45c992ac7a08475fe895a4fc7cbb865f62d8454027f2f5174a5902c4621b426b"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
