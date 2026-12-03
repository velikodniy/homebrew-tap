# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.23"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.23-4790387785728000/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "98bd322ad95bb05f874082d401d6948ccc1cf653333b4c3e9e0235f4f51da407"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.23-4790387785728000/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "c71caa59a73d76a3fe06062dfed8ed3772366f76716d70f3933aadc109a7650f"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.23-4790387785728000/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "ddfafac9ff4370d5d47b62ce941c54489c2baa3d9dfce941807abe98102e9bd9"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.23-4790387785728000/linux-x64/cli_linux_x64.tar.gz"
      sha256 "c393f8dbcfc97c1b240b7475500ae18779e84036169b388fabd13f19e29f955c"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
