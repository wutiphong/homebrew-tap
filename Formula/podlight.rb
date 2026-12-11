class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.16/podlight-v0.1.0-alpha.16-aarch64-apple-darwin.tar.gz"
      sha256 "704c571af3075956c078a3a57569c0368d324b475b0330217b8d6212b682668d"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.16/podlight-v0.1.0-alpha.16-x86_64-apple-darwin.tar.gz"
      sha256 "9c1e0c2a81dba6f3b82f1d862f3adf5c70f9ef644c00dc341ae60a636cb1bc8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.16/podlight-v0.1.0-alpha.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "526d6ae431eb43bfb346fc0344e8d5f888aa05323874c3a07272a8a16f89485d"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.16/podlight-v0.1.0-alpha.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da8c48e512150b47623815db61f3983e0275cb8794d9d52cdbdbf06c0fa5d69b"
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
