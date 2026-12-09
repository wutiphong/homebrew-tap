class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.13/podlight-v0.1.0-alpha.13-aarch64-apple-darwin.tar.gz"
      sha256 "c15a7615816d32a05d6189fb4cd96bd3399c28e32a8a5f06fe9b530511a8113c"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.13/podlight-v0.1.0-alpha.13-x86_64-apple-darwin.tar.gz"
      sha256 "691da5b939ffff10337e6b8ae7829d416f7e5b0e2fb1522f65eef8d0486fe5a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.13/podlight-v0.1.0-alpha.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "270047f211ff656a6cf82d52627968cac75ea7142d5a0289ac19d038528d9fdd"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.13/podlight-v0.1.0-alpha.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c179b76225a8a463d2f24c85bf99a7762f35c81cd5cd0818d515ca507f49b889"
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
