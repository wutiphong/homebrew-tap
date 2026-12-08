class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.9/podlight-v0.1.0-alpha.9-aarch64-apple-darwin.tar.gz"
      sha256 "e3a0aa18048555451fa615427024a2ef2e63e774ccb2e82999877d16b4428714"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.9/podlight-v0.1.0-alpha.9-x86_64-apple-darwin.tar.gz"
      sha256 "bc0b72b9240f333ed56d839a201f5b51d54dc294ab482497377022b8765596b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.9/podlight-v0.1.0-alpha.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ef2d97a9ec15b89c2b580b6e86211e3c03ba3faef1650bc8d9e8bfb3683d992"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.9/podlight-v0.1.0-alpha.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6efc7575f08d4fa1473c35a543523848a051e33f809d344d01d350c78a9200d1"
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
