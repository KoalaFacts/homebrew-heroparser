class Heroparser < Formula
  desc "High-performance, AI-native CLI tool for tabular data processing"
  homepage "https://github.com/KoalaFacts/HeroParser"
  version "2.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.8.2/heroparser-v2.8.2-osx-x64.tar.gz"
      sha256 "6d543f4a7028655bab4969e0689954bbc5d085e46fcabbee836c8c4fe2568ead"
    elsif Hardware::CPU.arm?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.8.2/heroparser-v2.8.2-osx-arm64.tar.gz"
      sha256 "e44ad6be1f8bd7df7d273b31ac382984b7d4b0b8f1aa66ded34b80b957a49954"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.8.2/heroparser-v2.8.2-linux-x64.tar.gz"
      sha256 "95a5fe679526874a7eb1538855f81903a5e32a7bbad047fe4617c7a49c7a931a"
    end
  end

  def install
    bin.install "heroparser"
  end

  test do
    system "#{bin}/heroparser", "--help"
  end
end
