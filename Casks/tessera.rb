cask "tessera" do
  version "0.1.2"
  sha256 "8ffe9d8b0f7bf5f4952e146570d08aa1da6f527a56aaf029a608b6639b7d4236"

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
