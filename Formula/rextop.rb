class Rextop < Formula
  desc "See what your coding agents left behind in memory, and what you can let go"
  homepage "https://github.com/DiversioTeam/rextop"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.1.0/rextop-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "390850456b32355aa2f31a69e19c2f5699de3706e6d8da895cd44b1ce24052f9"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.1.0/rextop-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ab107cf0de7a325857b8a1bf5c6949056972a9ef3ccd462529b4222a67eacb76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.1.0/rextop-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3cf2e8190d2b5f6c6327b592c2af53c6a7a5ad56f30d38d6842c69b41d65d44d"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.1.0/rextop-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e4fcb865a8eed7586788efada266ad1e258d0a5278318437936aecc006b94b70"
    end
  end

  def install
    bin.install "rextop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rextop --version")
  end
end
