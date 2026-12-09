cask "rapidraw" do
  arch arm: "macos-15_aarch64", intel: "macos-15-intel_x64"

  version "1.7.3"
  sha256 arm:   "f813ebfdc9f2d7d28b86d0742303a5db0b9b23245711516dd1a684be44fca5a1",
         intel: "2cbd54f3139239e303ace3069fffca0a010fb4c041c9b6d574fc77d19e2df4d3"

  url "https://github.com/CyberTimon/RapidRAW/releases/download/v#{version}/02_RapidRAW_v#{version}_#{arch}.dmg"
  name "RapidRAW"
  desc "GPU-accelerated, non-destructive RAW image editor"
  homepage "https://getrapidraw.com/"

  # Bundled ONNX Runtime needs 13.3; Homebrew constraints use major versions.
  depends_on macos: :ventura

  app "RapidRAW.app"

  uninstall quit: "io.github.CyberTimon.RapidRAW"
end
