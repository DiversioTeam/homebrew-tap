class SiteLens < Formula
  desc "Local-first SEO, accessibility, technical hygiene, and AI/GEO site intelligence CLI"
  homepage "https://github.com/DiversioTeam/site-lens"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.3.0/site-lens_0.3.0_darwin_arm64.tar.gz"
      sha256 "4110c5299253b16740b55bd2753d4ed7e8ee7a717d83bf4af48744082d3359b8"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.3.0/site-lens_0.3.0_darwin_amd64.tar.gz"
      sha256 "6f9e1d2ab85a04f5be476c9afcd17668908ecaefbb7c4e743eda07bc1a225e5a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.3.0/site-lens_0.3.0_linux_arm64.tar.gz"
      sha256 "00ba572d667a47dab9320427ea847a6e70d1b1a304b7b6eafae4d572fe1a4ee9"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.3.0/site-lens_0.3.0_linux_amd64.tar.gz"
      sha256 "a672c4f433b6b7bf26a6b09729775b7f72a39e5d5d518e078d6accb8babeff35"
    end
  end

  def install
    bin.install "site-lens"
  end

  test do
    assert_equal "site-lens #{version}", shell_output("#{bin}/site-lens version").strip
  end
end
