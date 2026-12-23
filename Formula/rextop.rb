class Rextop < Formula
  desc "See what your coding agents left behind in memory, and what you can let go"
  homepage "https://github.com/DiversioTeam/rextop"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.3.0/rextop-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "3c933ec9c5b4698d2df886ab9e89f736b76584fb07741c9ec11615f0f6448f71"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.3.0/rextop-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c83b4f0e02d66108faed06fc21b5a3dc35f83b38550c6a9724c68740a39af745"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.3.0/rextop-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b42ef97feaba812b02494325dc8c2cf664af2dd3575f511823d7ba6a4a66e70a"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.3.0/rextop-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4aaefc23b80d546de7d982aa07293ea13fbc4dfd21a2ecba34ada1b2d1d2e572"
    end
  end

  def install
    bin.install "rextop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rextop --version")
  end
end
