# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.26"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.26-5842117080252416/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "20149228cba6b4a08fd78251c64ab60db17265495a2fb3d03d1596bc29ac5ab5"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.26-5842117080252416/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "c2477381a984705059c66f60e5b89699a2519633242053d4e8f7431add9280c2"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.26-5842117080252416/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "75ce6c8443e8041a165dd69df590178463ed04c459d435a03f8b638e1a8561e6"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.26-5842117080252416/linux-x64/cli_linux_x64.tar.gz"
      sha256 "d89c1b6bdb55695f108265deb7c524cf1a2d93a3d325d23376b0c53c385f90b0"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
