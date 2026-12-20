class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.22/podlight-v0.1.0-alpha.22-aarch64-apple-darwin.tar.gz"
      sha256 "576eb94ac43da0f7b23109ae9b7a24b81b00d8bba454a6b76f6eac2c8026edf8"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.22/podlight-v0.1.0-alpha.22-x86_64-apple-darwin.tar.gz"
      sha256 "6a62ced2955fe7cb3e4c816250c2ef6dd252901cd7631ec4385198db2503d550"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.22/podlight-v0.1.0-alpha.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a32dcd1b682eb803adb233bf06402830956076bd1c53c37e2af88b2f920c614"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.22/podlight-v0.1.0-alpha.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8e17cc9ec588483889ed817444460c6c9cb73af36df4e8779179b5b44c672b6"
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
