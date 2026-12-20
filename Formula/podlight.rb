class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.21/podlight-v0.1.0-alpha.21-aarch64-apple-darwin.tar.gz"
      sha256 "d592d9ff4fc8b61edb0167e36f9b976466c5981285733870e0a87f2352a959f8"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.21/podlight-v0.1.0-alpha.21-x86_64-apple-darwin.tar.gz"
      sha256 "35014f59fd90ff71c45ebf670225eb6d71cf7515f73759802ecee22f42177901"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.21/podlight-v0.1.0-alpha.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7391c51061f197538d63900a9573c202e6ed4ca9bc6135c17ff092b20bbf3dd"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.21/podlight-v0.1.0-alpha.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a954d15ba28b81e47136923f0830bdfadddcd525fed9e004a09ae813cf03b6b2"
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
