class Rextop < Formula
  desc "See what your coding agents left behind in memory, and what you can let go"
  homepage "https://github.com/DiversioTeam/rextop"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.4.0/rextop-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "62989e51bbd116b247e6a512b0d7c940cb15d4e669044c072ec09e5710f64ede"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.4.0/rextop-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "65660eb07a1e6b40f6587e99b05db2799dcef70fe12ab7573150c91000fd7e15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.4.0/rextop-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f4e4c72144a450cd7ae38b72fa8d1b79bab73fc1c29e444fd0ae8699a62e5269"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.4.0/rextop-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "167b78e88cd049afee752b7dc10a7bf7bb7c3a1615f5f5d2969868dfdc12f54a"
    end
  end

  def install
    bin.install "rextop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rextop --version")
  end
end
