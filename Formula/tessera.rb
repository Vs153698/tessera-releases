class Tessera < Formula
  desc "Fast local Python and AI notebook workspace (browser CLI)"
  homepage "https://github.com/Vs153698/tessera-releases"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-aarch64-apple-darwin.tar.gz"
      sha256 "7c1dec445ab623bf0bb91e77f0b7bf6581792353606eaa23a05007d5f1e858e2"
    else
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-apple-darwin.tar.gz"
      sha256 "dcfc1218770978fb902f7c12f3c3ef97fcd59a9acd0fda317a11eb6250d552df"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c21f22eb237c1849f53175d98bae9d944955324d613bb9bfeb7cec9617ce5ba7"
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
