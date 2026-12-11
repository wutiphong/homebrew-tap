class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.17/podlight-v0.1.0-alpha.17-aarch64-apple-darwin.tar.gz"
      sha256 "62c733543d7e82f00aee617cf50383715d81f88666b244bc21eae1c093cf9863"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.17/podlight-v0.1.0-alpha.17-x86_64-apple-darwin.tar.gz"
      sha256 "7535976fc40ea6da77c839f3b7a8d246ef70afb1c91c7f6c1a4cf030716c20d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.17/podlight-v0.1.0-alpha.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f9c5112099625d50c81ed81429481b3468785182fbda295169c071f18b16ce0"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.17/podlight-v0.1.0-alpha.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81bb07fe36d635eb3afb277619569b27012fe647708d359d774fb85901d9ce6a"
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
