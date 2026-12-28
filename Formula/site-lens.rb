class SiteLens < Formula
  desc "Local-first SEO, accessibility, technical hygiene, and AI/GEO site intelligence CLI"
  homepage "https://github.com/DiversioTeam/site-lens"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.5.0/site-lens_0.5.0_darwin_arm64.tar.gz"
      sha256 "754208cd4499b4d9f3e6e43f7d5491b9cbad2434b173bfb486bdbc2263687713"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.5.0/site-lens_0.5.0_darwin_amd64.tar.gz"
      sha256 "6313ae584532e285126c515f3341e7ef0cea82fec96eb2758980ab0194339280"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.5.0/site-lens_0.5.0_linux_arm64.tar.gz"
      sha256 "474d32cba41da14846bafd539a6f3dc6d30f1028b839a49bd18a6cd5d0a13c6f"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.5.0/site-lens_0.5.0_linux_amd64.tar.gz"
      sha256 "e198df247c4d354bd3c7335af21f9b2389154047779a12ede5fa78a9a40c79bf"
    end
  end

  def install
    bin.install "site-lens"
  end

  test do
    assert_equal "site-lens #{version}", shell_output("#{bin}/site-lens version").strip
  end
end
