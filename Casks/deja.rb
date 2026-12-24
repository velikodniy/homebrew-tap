cask "deja" do
  version "0.2.0"
  sha256 "03ea4c9c948d1e7bbbd7c53cc7365315e936c5063a8894afb7cf5e03e05ce8c3"

  url "https://github.com/velikodniy/deja/releases/download/v#{version}/Deja_#{version}_universal.dmg"
  name "Deja"
  desc "DjVu document viewer"
  homepage "https://github.com/velikodniy/deja"

  depends_on :macos

  app "Deja.app"
end
