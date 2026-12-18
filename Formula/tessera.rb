class Tessera < Formula
  desc "Fast local Python and AI notebook workspace (browser CLI)"
  homepage "https://github.com/Vs153698/tessera-releases"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-aarch64-apple-darwin.tar.gz"
      sha256 "a02737aec547090359b9d5c82ec5474a30e88ae891b2d5b3da3ea558ec60afdc"
    else
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-apple-darwin.tar.gz"
      sha256 "4daeb8f041185d4b8c76ac91eec4a585eb4607c2eac284200e74ee70a0a8c49e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d574c5578dd52a221edb006b85cefe3da816392237ad3a91d45a3fdccb600459"
    end
  end

  def install
    bin.install "tessera"
    (share/"tessera").install "dist" if Dir.exist?("dist")
    (share/"tessera").install "backend" if Dir.exist?("backend")
    (share/"tessera").install "scripts" if Dir.exist?("scripts")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tessera --version")
  end
end
