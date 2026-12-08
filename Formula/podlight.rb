class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.7/podlight-v0.1.0-alpha.7-aarch64-apple-darwin.tar.gz"
      sha256 "0416d49974a780aa699c044082ffb6028aea3fdcceef784e257c5e377bc7c62d"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.7/podlight-v0.1.0-alpha.7-x86_64-apple-darwin.tar.gz"
      sha256 "d9ecd178b6d02de3af5517549b07f0c4658e626ced946b43911536b594250d2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.7/podlight-v0.1.0-alpha.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab8b5cbc395ccdc72f548176c7831170ff464076c98dbc1e16ae0c2b2126feeb"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.7/podlight-v0.1.0-alpha.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfe664e2ae542da919f091ffd45b3b537a53add508d7ad40b1b2563636ee0157"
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
