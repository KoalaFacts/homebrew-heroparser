class Heroparser < Formula
  desc "High-performance, AI-native CLI tool for tabular data processing"
  homepage "https://github.com/KoalaFacts/HeroParser"
  version "2.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.10.0/heroparser-v2.10.0-osx-x64.tar.gz"
      sha256 "f8a1f1f652ac7e19baad1357633723091b3d7c8b0f44ab7e8b45a9f8bedacd90"
    elsif Hardware::CPU.arm?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.10.0/heroparser-v2.10.0-osx-arm64.tar.gz"
      sha256 "47631c34b7f3ae234c8e925df544b0d2c512037aff084cde193ac4a8215b85b4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.10.0/heroparser-v2.10.0-linux-x64.tar.gz"
      sha256 "3df55664669a27c9e89e984e30a763c303c74785d5a10b4d308285a5e947b1d3"
    end
  end

  def install
    bin.install "heroparser"
  end

  test do
    system "#{bin}/heroparser", "--help"
  end
end
