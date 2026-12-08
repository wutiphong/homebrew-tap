class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.8/podlight-v0.1.0-alpha.8-aarch64-apple-darwin.tar.gz"
      sha256 "6bf0935d68f6bd0f8b756475d10da4761b400f2bc3f7a26501ff6f3056c32981"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.8/podlight-v0.1.0-alpha.8-x86_64-apple-darwin.tar.gz"
      sha256 "43039b9e470d39af1b76bad371015b00469c3a1b99764866446d5a3f97804b7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.8/podlight-v0.1.0-alpha.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb8881237590bed1d7b871aa5323226029d73c141c371dcf85d988d9f7e68da6"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.8/podlight-v0.1.0-alpha.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7789932266052cb2925a20b199695a0e084474c8b59dd97b84231e4ca869c88"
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
