class Tessera < Formula
  desc "Fast local Python and AI notebook workspace (browser CLI)"
  homepage "https://github.com/Vs153698/tessera-releases"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-aarch64-apple-darwin.tar.gz"
      sha256 "a10c509bf44c44a73f34d187d7d49c15c143c7f25ccf9c7f430cc2ab8c533ce9"
    else
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-apple-darwin.tar.gz"
      sha256 "468cfec3f4bf7066353e09833693185dc172c4ed48e92d3393a0703c9b588e5b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49230ec7c6a053012f4914672d76c1393aaa576a0dbc0a5036ea59321bd54e1d"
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
