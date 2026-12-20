# typed: false
# frozen_string_literal: true

class Opencode < Formula
  desc "AI-powered development tool"
  homepage "https://github.com/anomalyco/opencode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.5/opencode-darwin-arm64.zip"
      sha256 "a382e36fb99b01ef514c3320f570344c0ab40afbea54489eee70b8387e485081"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.5/opencode-darwin-x64.zip"
      sha256 "3f519c538615d02f78118a869d4ab048713056c8f2da3a551ad7073386eabf14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.5/opencode-linux-arm64.tar.gz"
      sha256 "4e0eff937a94ea45a354ad91b8de361893e339b6dd8ee75551f2f4ced71bcb00"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.5/opencode-linux-x64.tar.gz"
      sha256 "cf5c94301005eb2691aa526a1fb5f2295ad87cea960b8c10af1efa3e0857c668"
    end
  end

  def install
    bin.install "opencode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencode --version")
  end
end
