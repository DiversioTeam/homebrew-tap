class SiteLens < Formula
  desc "Local-first SEO, accessibility, technical hygiene, and AI/GEO site intelligence CLI"
  homepage "https://github.com/DiversioTeam/site-lens"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.0/site-lens_0.4.0_darwin_arm64.tar.gz"
      sha256 "d610fe8f72c0d45da0e0ce6be9c4a0193f1db2b847cb2db5b6c5a9ed7051b905"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.0/site-lens_0.4.0_darwin_amd64.tar.gz"
      sha256 "9e143e64b34bf2483f0b921b4c87c1bb4846f96ffc2ef909924357b8fbbe9432"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.0/site-lens_0.4.0_linux_arm64.tar.gz"
      sha256 "eec0fcfe3b240cd0dffc75d0fb1c5c200cf7a68409fe29409c174964b8948fb7"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.0/site-lens_0.4.0_linux_amd64.tar.gz"
      sha256 "31f55978d0b33e870bad81c8b4493c85236c6cdefb5bc7df45cf0dd59b1feeec"
    end
  end

  def install
    bin.install "site-lens"
  end

  test do
    assert_equal "site-lens #{version}", shell_output("#{bin}/site-lens version").strip
  end
end
