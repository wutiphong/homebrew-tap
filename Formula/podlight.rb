class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.20/podlight-v0.1.0-alpha.20-aarch64-apple-darwin.tar.gz"
      sha256 "0c9ee88a5a89acdf8e4e6d8f40c8a63393d19a0008c24dd796336c1e7792cc81"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.20/podlight-v0.1.0-alpha.20-x86_64-apple-darwin.tar.gz"
      sha256 "c8c094e61c21b82eea523434f00bae4d79b06b5d786d26d7fefb11661954946a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.20/podlight-v0.1.0-alpha.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85293315e6f1df26a1dd774cd3eeb7b1ad74310958da662b79f7934b63ad94e0"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.20/podlight-v0.1.0-alpha.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3cc379151b706baea9d0b90ae0e0d12e3c1808b3e68d7efb09583909ab47e566"
    end
  end

  def install
    bin.install "podlight"
    prefix.install "THIRD_PARTY_THEMES.md"
  end

  test do
    assert_match "podlight #{version}", shell_output("#{bin}/podlight --version")
  end
end
