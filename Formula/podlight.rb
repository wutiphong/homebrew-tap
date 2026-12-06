class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.5/podlight-v0.1.0-alpha.5-aarch64-apple-darwin.tar.gz"
      sha256 "fc3ecad03ed0e35c6bf9b95264391ea59c73a61c05f26adc19beb84a99c1d74b"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.5/podlight-v0.1.0-alpha.5-x86_64-apple-darwin.tar.gz"
      sha256 "6da59e038966c127760a23e578cd7108fdc153a6e3e0b86bdcc238003dd48d69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.5/podlight-v0.1.0-alpha.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a05d1eb0e8ab627fedddce5571dab9839ecd490b5a4d985e721c7731792b6fb5"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.5/podlight-v0.1.0-alpha.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31441b38382ff2649cfc26938389a9af1f735d8c87a17860b99db6d7c180e2d1"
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
