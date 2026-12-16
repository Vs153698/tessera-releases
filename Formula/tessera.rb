class Tessera < Formula
  desc "Fast local Python and AI notebook workspace (browser CLI)"
  homepage "https://github.com/Vs153698/tessera-releases"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-aarch64-apple-darwin.tar.gz"
      sha256 "f1e48df6353b2425fd25285d705f34fe3fe120987b2af62c5466986753c48dda"
    else
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-apple-darwin.tar.gz"
      sha256 "4c498cd9e9d240e2b39921b85bf8fcbbc1d0f17b84d224d6760422644aae1576"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4819e53cc253b68f214112c995d1a0427dc985b087c918596d7c7deab017635c"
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
