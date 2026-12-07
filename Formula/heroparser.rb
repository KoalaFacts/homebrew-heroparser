class Heroparser < Formula
  desc "High-performance, AI-native CLI tool for tabular data processing"
  homepage "https://github.com/KoalaFacts/HeroParser"
  version "3.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v3.0.0/heroparser-v3.0.0-osx-x64.tar.gz"
      sha256 "599376831539305a4e3902167667323d28f13266d43c01ffd94f1fe1dd2da8ab"
    elsif Hardware::CPU.arm?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v3.0.0/heroparser-v3.0.0-osx-arm64.tar.gz"
      sha256 "f7968292859dce0114dce8737a15aa29908721b1aa6a3060d89dce113109c96d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v3.0.0/heroparser-v3.0.0-linux-x64.tar.gz"
      sha256 "3d0bf67088c210113f3bf420b497331995d57e2204a4c7cd12a3b58a133e7e3e"
    end
  end

  def install
    bin.install "heroparser"
  end

  test do
    system "#{bin}/heroparser", "--help"
  end
end
