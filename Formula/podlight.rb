class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.19/podlight-v0.1.0-alpha.19-aarch64-apple-darwin.tar.gz"
      sha256 "444b55ad251ee63fc9b0897b4a337911d0858e22af46ca94090ea1afe04d78de"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.19/podlight-v0.1.0-alpha.19-x86_64-apple-darwin.tar.gz"
      sha256 "80bcb7241a7a6792349b68b018728f4a223581af90ddb4e94a41b0cc6f892bc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.19/podlight-v0.1.0-alpha.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "653c1ea788fc814cd0d694483f322c7912465c034123fa2fe8870ae1dd90d51f"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.19/podlight-v0.1.0-alpha.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dfad39b00e7d3249fc06a1e65ad94a3024a44bdfd08271b19cab0c3febce936"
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
