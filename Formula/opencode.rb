# typed: false
# frozen_string_literal: true

class Opencode < Formula
  desc "AI-powered development tool"
  homepage "https://github.com/anomalyco/opencode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.5/opencode-darwin-arm64.zip"
      sha256 "97077ee772f5ec5f6a5ab9c8365b1022c3fe83368f4aec83d38eb544dfb3400e"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.5/opencode-darwin-x64.zip"
      sha256 "22dd67fc7d02acae1e9d0a3241fc39212aad43357bfee97bd2344f8da2bf1c86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.5/opencode-linux-arm64.tar.gz"
      sha256 "d9728b00903624972871c9c19d5c66a1851f8499d532c93666acf5a465454a5e"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.4.5/opencode-linux-x64.tar.gz"
      sha256 "51a439e5522d4dd05c2ac8e97cf3cfddeffdc3d4116f644acb901741d940fdff"
    end
  end

  def install
    bin.install "opencode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencode --version")
  end
end
