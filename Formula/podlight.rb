class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.23/podlight-v0.1.0-alpha.23-aarch64-apple-darwin.tar.gz"
      sha256 "1d0b5f4d64129620412eea87dcbb85efd1687280649b22e3be20ff4a850eb630"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.23/podlight-v0.1.0-alpha.23-x86_64-apple-darwin.tar.gz"
      sha256 "c61f685c8fbb3cc0c0efd82f4e5d24ca4a3553059b58a959f475712af71a3998"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.23/podlight-v0.1.0-alpha.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0911b418fa351bcb7770b46a4aa70939e8168c1933a8e4c5a22a18a71930b0bd"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.23/podlight-v0.1.0-alpha.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a52244dd3022974d040013f05e2f80618b29777f37eab923b6ed4a5a9c39b513"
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
