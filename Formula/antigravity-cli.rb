# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.5.28"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.28-5974023193100288/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "ea9343acb68580aa320251fc4d9573fcea11d88871b7f0fb55e42037650941ca"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.28-5974023193100288/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "ef2d68f91b503eef46546019098a23e657caf8156b714ae30d49d30b055a9271"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.28-5974023193100288/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "5080e164544c0fd2f94bb2734e8a510d93793f0d7f0a58e62e5b9542540d7479"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.28-5974023193100288/linux-x64/cli_linux_x64.tar.gz"
      sha256 "b648a39bbab6d15c9b8516395cc59a14e39ae6c3ead23dc7f9d98cfe37371613"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
