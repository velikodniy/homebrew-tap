# typed: false
# frozen_string_literal: true

class Opencode < Formula
  desc "AI-powered development tool"
  homepage "https://github.com/anomalyco/opencode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.6/opencode-darwin-arm64.zip"
      sha256 "95a6c89aa5e6a73ba96ce74ac991c2a9069e15dee55b06abc3ef0b8c8bcc952e"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.6/opencode-darwin-x64.zip"
      sha256 "ecf2329ac511fa2f70931035a0e978c599d0c5691bcc6151275af1899c727129"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.6/opencode-linux-arm64.tar.gz"
      sha256 "80cc40d5e38bdd55b70582cb640b94a2f66d336868d3683d1265304119df65b1"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.6/opencode-linux-x64.tar.gz"
      sha256 "fea03236fe825c9fcdebe879dc227d88031580656769fb38742ccdd7cce90fa9"
    end
  end

  def install
    bin.install "opencode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencode --version")
  end
end
