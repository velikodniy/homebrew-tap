cask "greycard" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.15.0"
  sha256 arm:   "3bddc84b9795d4acf4b213122b21c014acc96235efc3391ec2ed1824ab89cc46",
         intel: "f599ef6270d935f94e9fae119ff0a7be07fd06602848d63ba69c7a27858e65d8"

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
