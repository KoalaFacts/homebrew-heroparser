class Heroparser < Formula
  desc "High-performance, AI-native CLI tool for tabular data processing"
  homepage "https://github.com/KoalaFacts/HeroParser"
  version "2.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.9.1/heroparser-v2.9.1-osx-x64.tar.gz"
      sha256 "13b6109c2dbdada8efcbab00e8e767452d4a6b67bce2939de3636d44e05666c9"
    elsif Hardware::CPU.arm?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.9.1/heroparser-v2.9.1-osx-arm64.tar.gz"
      sha256 "f177c50255c1097ec887d5782920c606528d092523e1499bb23bcc49e9820ab4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/KoalaFacts/HeroParser/releases/download/v2.9.1/heroparser-v2.9.1-linux-x64.tar.gz"
      sha256 "611340dfa7703cc76f0019ee9d2cf4eb96b5b93632386f402463bb1df0d90e20"
    end
  end

  def install
    bin.install "heroparser"
  end

  test do
    system "#{bin}/heroparser", "--help"
  end
end
