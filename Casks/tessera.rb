cask "tessera" do
  version "0.1.1"
  sha256 "926d2673a4bbed47d5ea8fa29e056f4d04382201244b0aaacc15485b415064ee"

  url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/Tessera_#{version}_aarch64.dmg"
  name "Tessera"
  desc "Fast local Python and AI notebook desktop app"
  homepage "https://github.com/Vs153698/tessera-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Tessera.app"

  zap trash: [
    "~/Library/Application Support/dev.tessera.desktop",
    "~/Library/Caches/dev.tessera.desktop",
    "~/Library/Preferences/dev.tessera.desktop.plist",
  ]
end
