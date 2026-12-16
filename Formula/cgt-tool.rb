# typed: false
# frozen_string_literal: true

class CgtTool < Formula
  desc "CLI for UK Capital Gains Tax calculation"
  homepage "https://github.com/velikodniy/cgt-tool"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/velikodniy/cgt-tool/releases/download/v0.17.4/cgt-tool-macos-aarch64"
      sha256 "728251379526ae09f80451a81effb6b7d507626447ab581079e0b062924b12e0"
    end
    on_intel do
      url "https://github.com/velikodniy/cgt-tool/releases/download/v0.17.4/cgt-tool-macos-x86_64"
      sha256 "33dd57ab1c7a9e7affb1a8e3bc09005b67006d8184390da4122bdf7201ad26ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/velikodniy/cgt-tool/releases/download/v0.17.4/cgt-tool-linux-aarch64"
      sha256 "acb06d90d0005dd8237975689848f32dbaf71327d9dba1ded0736093f3960d93"
    end
    on_intel do
      url "https://github.com/velikodniy/cgt-tool/releases/download/v0.17.4/cgt-tool-linux-x86_64"
      sha256 "3412de8d1f42286251fbadd26e458248478906a47e9fee5a9c214c7eb0d3b7c4"
    end
  end

  def install
    binary = Dir["cgt-tool-*"]&.first
    odie "binary not found" unless binary
    bin.install binary => "cgt-tool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cgt-tool --version")
  end
end
