# typed: false
# frozen_string_literal: true

class AntigravityCli < Formula
  desc "Google Antigravity CLI (agy)"
  homepage "https://antigravity.google/"
  version "1.6.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.6-5246849309868032/darwin-arm/cli_mac_arm64.tar.gz"
      sha256 "1fd3af21a26eea3b43843e65047cc7be3d8fe6b4abb937ee561184bcb1745c8a"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.6-5246849309868032/darwin-x64/cli_mac_x64.tar.gz"
      sha256 "8e247dba19afeb5a7e2939e4ea731f95647787f956a3c4a35ffe104e2ae0bbbe"
    end
  end

  on_linux do
    on_arm do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.6-5246849309868032/linux-arm/cli_linux_arm64.tar.gz"
      sha256 "5b29ea903b311672f3fc9cd36f53869a4cd8fe61cc31f4682394bf80425e9cdd"
    end
    on_intel do
      url "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.6.6-5246849309868032/linux-x64/cli_linux_x64.tar.gz"
      sha256 "8a08c31c539213dea27050f72fc2cb040c22c98c7ad16a21d3c392b6fd76a163"
    end
  end

  def install
    bin.install "antigravity" => "agy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy --version")
  end
end
