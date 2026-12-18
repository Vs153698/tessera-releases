cask "tessera" do
  version "0.1.3"
  sha256 "de80a07f94425560d8fa9040591df903f9387842e193ca47a1d989e64c742914"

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
