class SiteLens < Formula
  desc "Local-first SEO, accessibility, technical hygiene, and AI/GEO site intelligence CLI"
  homepage "https://github.com/DiversioTeam/site-lens"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.1/site-lens_0.4.1_darwin_arm64.tar.gz"
      sha256 "f15cf15a439f4d9a015408feead3584906e74b83235d1bb957f78aee3f3b84d7"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.1/site-lens_0.4.1_darwin_amd64.tar.gz"
      sha256 "6da32f93bcf59dfc930fe59968954093141be9208220eb79e5d07e93386c69f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.1/site-lens_0.4.1_linux_arm64.tar.gz"
      sha256 "fbcf7258e6f9648d0b785c2f4dd9a3f5b19610216cfe8ec5ec765c56de62ed73"
    else
      url "https://github.com/DiversioTeam/site-lens/releases/download/v0.4.1/site-lens_0.4.1_linux_amd64.tar.gz"
      sha256 "c582abef6c8781d84007420a9927a1cb7b5c621bc45d5325d28c40ec381b3284"
    end
  end

  def install
    bin.install "site-lens"
  end

  test do
    assert_equal "site-lens #{version}", shell_output("#{bin}/site-lens version").strip
  end
end
