class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.3/podlight-v0.1.0-alpha.3-aarch64-apple-darwin.tar.gz"
      sha256 "b45b7ae5b301682388d46ebb9ad3af9d5b35606635b65d740268e4023bd24ae4"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.3/podlight-v0.1.0-alpha.3-x86_64-apple-darwin.tar.gz"
      sha256 "b2bf63bbb9eb9d983a88074c231bf29f7d027b660bca50326570b11c5ada53eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.3/podlight-v0.1.0-alpha.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d597cd8a62679fa06149224415f4944b2e3ec48f109d9f9693e8bcf032c51f86"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.3/podlight-v0.1.0-alpha.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00b10a0931c581367530a8e42d865db7c768ad577f793cd9c0f29696ba1e0e48"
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
