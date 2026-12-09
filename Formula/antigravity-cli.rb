# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.27"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.27-6126849739325440/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "911dbc2c047cda9bf7fd70e383fe4d6f6ca57d051d17104a1b357ed70ba4ac18"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.27-6126849739325440/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "b6f9534b1cf31b9c9bb9c342c6171fecbf319c789ef21ae8518325cfaf29e3f9"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.27-6126849739325440/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "bd48b7c4d813475221540ed0dc6e1b7bdc5403f7a7542dab0a7f420bd44ae54d"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.27-6126849739325440/linux-x64/cli_linux_x64.tar.gz"
      sha256 "7265b9b1ce68fce4e5b29e12bcfbb2c67a04c675d5b1f7698ed6d693e93422d2"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
