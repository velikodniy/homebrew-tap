cask "greycard" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.13.1"
  sha256 arm:   "c5daba09740f0c72ee0b549ad34c682296ce65596081eb20f2222a1e58df49d6",
         intel: "6cac6a30c214d1f28852a0b49d5d4c7b878daa49d46734cd6cf6513f90f22395"

  url "https://github.com/jessolmstead/greycard/releases/download/v#{version}/greycard-#{version}-#{arch}-macos.dmg"
  name "greycard"
  desc "Color-accurate RAW photo editor"
  homepage "https://greycard.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  # Bundled libraries need 13.4; Homebrew constraints use major versions.
  depends_on macos: :ventura

  app "greycard.app"
  binary "#{appdir}/greycard.app/Contents/MacOS/greycard"
  binary "#{appdir}/greycard.app/Contents/MacOS/greycard-ui"

  uninstall quit: "org.greycard.greycard"

  zap trash: [
    "~/Library/Application Support/greycard",
    "~/Library/Caches/greycard",
    "~/Library/Logs/greycard",
  ]
end
