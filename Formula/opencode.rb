# typed: false
# frozen_string_literal: true

class Opencode < Formula
  desc "AI-powered development tool"
  homepage "https://github.com/anomalyco/opencode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.3/opencode-darwin-arm64.zip"
      sha256 "71c7051112ad19fe2d4ed7c4351fe5c77180a74cbe69372ab43ab3c65dfedf4e"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.3/opencode-darwin-x64.zip"
      sha256 "d02e6f8c0ef9df4e7d057c62942a11d8c8a864cb38f310a62146b5e72ba14f37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.3/opencode-linux-arm64.tar.gz"
      sha256 "f540910c70ee7c5e2cc866c2bf7c2877a1f53bdf40e2b110ec0fdc8c643915b0"
    end
    on_intel do
      url "https://github.com/anomalyco/opencode/releases/download/v2.6.3/opencode-linux-x64.tar.gz"
      sha256 "26959fd66d96c5d9241d308725a98abfdece1937174198f5a400418b2f4a7d30"
    end
  end

  def install
    bin.install "opencode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencode --version")
  end
end
