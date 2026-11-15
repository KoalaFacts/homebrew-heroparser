class Heroparser < Formula
  desc "High-performance, AI-native CLI tool for tabular data processing"
  homepage "https://github.com/KoalaFacts/HeroParser"
  version "2.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.9.0/heroparser-v2.9.0-osx-x64.tar.gz"
      sha256 "9bb5c26ebf769425cccf62df56830b5b5414761bb6dfcfc217ea10ca319a728a"
    elsif Hardware::CPU.arm?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.9.0/heroparser-v2.9.0-osx-arm64.tar.gz"
      sha256 "ffa0951f8803390a2d65e8317a1293e1647d77d54a12fbe5e3287b7891e87e2d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.9.0/heroparser-v2.9.0-linux-x64.tar.gz"
      sha256 "d66ffd72f1224bd2b6ea3ccd6a18de87c0f6c1c838e2076ef2c80d4cbfd6d7f2"
    end
  end

  def install
    bin.install "heroparser"
  end

  test do
    system "#{bin}/heroparser", "--help"
  end
end
