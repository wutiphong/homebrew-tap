class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.15/podlight-v0.1.0-alpha.15-aarch64-apple-darwin.tar.gz"
      sha256 "210b7906833668e56227c8eb498227ce3c7654409726023d610445a9d8879eed"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.15/podlight-v0.1.0-alpha.15-x86_64-apple-darwin.tar.gz"
      sha256 "ef6745450f0d89dab0dcd6a40216884431cc0c94393ed21f1b27987ed84e76ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.15/podlight-v0.1.0-alpha.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c0f338709adaf07f97b84463a6ae7509439f53956a2e80403c543ab29bda88a"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.15/podlight-v0.1.0-alpha.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad702deebcf3ff356ad25c835bc3f33549ae7061eee666ae23eb53e584b13914"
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
