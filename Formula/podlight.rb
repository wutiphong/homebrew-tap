class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.14/podlight-v0.1.0-alpha.14-aarch64-apple-darwin.tar.gz"
      sha256 "8786b1e1c352c51d67cacf34ae9a6ede1ce4ed213f22207e719f96baff22bd56"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.14/podlight-v0.1.0-alpha.14-x86_64-apple-darwin.tar.gz"
      sha256 "c5b3ea4717ba24746a4b89f48f3141d5a36fa44b051a3790206b5f1414c59b1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.14/podlight-v0.1.0-alpha.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0487d1dfeb0c576eab2b2d0ba316d9d636bcf6b3d2eca8a81d3c1b93b5fe5e3"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.14/podlight-v0.1.0-alpha.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7d0def3d467a1edc4ce0e5ca3e40f2e825ee74429b9226a3e8c4e8b079511e3"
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
