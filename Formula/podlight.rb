class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.18/podlight-v0.1.0-alpha.18-aarch64-apple-darwin.tar.gz"
      sha256 "cce005463620a40e9416380703efc35a91e5b293fa981df47b693cd2bad4f4af"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.18/podlight-v0.1.0-alpha.18-x86_64-apple-darwin.tar.gz"
      sha256 "bf6ba4067d98b635517b18c22e5ede4ec74d1ee81f7cee85daeaad7d54a12c48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.18/podlight-v0.1.0-alpha.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7522f295fa0a6cdc185f9d169f8746c36a3719c6927afc56ac9f23d9e673a327"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.18/podlight-v0.1.0-alpha.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92af62b0bb58c87c0e6deeaff47611055a49465460bb0ae5a239f2c181496958"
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
