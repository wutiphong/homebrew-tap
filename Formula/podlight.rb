class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.6/podlight-v0.1.0-alpha.6-aarch64-apple-darwin.tar.gz"
      sha256 "3d5b7d1558adf6021937dbe433305a7c9a43c546486f3207469204101c213d3c"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.6/podlight-v0.1.0-alpha.6-x86_64-apple-darwin.tar.gz"
      sha256 "0cacda3218df3b87d2d057bf18af65298fca590f095ce2ae51fabe1fbad7ac04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.6/podlight-v0.1.0-alpha.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c1cb832deb4e15349bf070005609b5a3910abbbaa71355b46be6c0af88f9a63"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.6/podlight-v0.1.0-alpha.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3269c3d42b55a9f5435538e722dfbebfce7d5731b6b001c2682557853fb163b"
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
