cask "rapidraw" do
  arch arm: "macos-15_aarch64", intel: "macos-15-intel_x64"

  version "1.7.2"
  sha256 arm:   "80b0c4a026e3193c48a6a78cd8a43b72a2e94c5e1da068f798b15f925344cc02",
         intel: "9a633a0d7db6afdadea531cd1918ab03ee68c75185cf9a9b4cf247f5de9e3e60"

  url "https://github.com/CyberTimon/RapidRAW/releases/download/v#{version}/02_RapidRAW_v#{version}_#{arch}.dmg"
  name "RapidRAW"
  desc "GPU-accelerated, non-destructive RAW image editor"
  homepage "https://getrapidraw.com/"

  # Bundled ONNX Runtime needs 13.3; Homebrew constraints use major versions.
  depends_on macos: :ventura

  app "RapidRAW.app"

  uninstall quit: "io.github.CyberTimon.RapidRAW"
end
