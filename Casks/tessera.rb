cask "tessera" do
  version "0.1.4"
  sha256 "e467d474680b7324df07ca1f7caa08c30625a059bdb1e2f2807effd34b88a8ac"

  url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/Tessera_#{version}_aarch64.dmg"
  name "Tessera"
  desc "Fast local Python and AI notebook desktop app"
  homepage "https://github.com/Vs153698/tessera-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Tessera.app"

  caveats <<~EOS
    Tessera is not yet notarized by Apple. If macOS Gatekeeper blocks the first launch,
    install with `--no-quarantine` or run:
      xattr -cr /Applications/Tessera.app
  EOS

  zap trash: [
    "~/Library/Application Support/dev.tessera.desktop",
    "~/Library/Caches/dev.tessera.desktop",
    "~/Library/Preferences/dev.tessera.desktop.plist",
  ]
end
