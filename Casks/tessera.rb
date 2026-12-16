cask "tessera" do
  version "0.1.0"
  sha256 "673f33bcc7372e3cd93773d7ca1be437c93c2bd655fc56eb07b75c24352eb9a8"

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
