class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.11/podlight-v0.1.0-alpha.11-aarch64-apple-darwin.tar.gz"
      sha256 "e41c15193e027e5333afccc6640f464582dcfe8dff9ce34d77f17104648226dd"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.11/podlight-v0.1.0-alpha.11-x86_64-apple-darwin.tar.gz"
      sha256 "350f9e1e2cf7bb0af8e3462a3354136997d3c6791a4697d6d8b02f5f7528a93a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.11/podlight-v0.1.0-alpha.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4d924b5e9a1ab8dac4a95f7f375137c96531cb8c40588148c810a88a34f0e35"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.11/podlight-v0.1.0-alpha.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a97ac8fc8350deb8352525861b3f51b7f0559c1d1f20011250fd975fcdde27dc"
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
