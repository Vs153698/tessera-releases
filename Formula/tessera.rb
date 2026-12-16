class Tessera < Formula
  desc "Fast local Python and AI notebook workspace (browser CLI)"
  homepage "https://github.com/Vs153698/tessera-releases"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_SHA256_AARCH64_APPLE_DARWIN"
    else
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_SHA256_X86_64_APPLE_DARWIN"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Vs153698/tessera-releases/releases/download/v#{version}/tessera-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_SHA256_X86_64_UNKNOWN_LINUX_GNU"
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
