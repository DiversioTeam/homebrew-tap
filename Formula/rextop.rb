class Rextop < Formula
  desc "See what your coding agents left behind in memory, and what you can let go"
  homepage "https://github.com/DiversioTeam/rextop"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.2.0/rextop-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2b17cdc44162c9b90cba4fe0ca7379f591072bef098626789583fdf86be8a16"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.2.0/rextop-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ac601a1687f6988901c40f672312266b8287b405dd8114eb3317762b26981514"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.2.0/rextop-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "45928700c7fda360c8b963061b84bb975593a420f7f2e6d755ad87ccfcea6277"
    else
      url "https://github.com/DiversioTeam/rextop/releases/download/v0.2.0/rextop-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c88441bda327fb97f8fcd7fa6781ead42ac85cf002b4f7396496dc4d87a92fd"
    end
  end

  def install
    bin.install "rextop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rextop --version")
  end
end
