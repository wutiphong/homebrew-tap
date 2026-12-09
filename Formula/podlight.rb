class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.12/podlight-v0.1.0-alpha.12-aarch64-apple-darwin.tar.gz"
      sha256 "574314963757da98f8db5672614e4dbc76c208a1328995be6b1ec518f2ae6488"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.12/podlight-v0.1.0-alpha.12-x86_64-apple-darwin.tar.gz"
      sha256 "631b4b328c8168a820f3d30fe9b24ff9cd00fe6cb09e9e40653cb5768a3f93ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.12/podlight-v0.1.0-alpha.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84b1b63b40be1e6f6bf951308818f643bac0161b456ddfb73b4878b0ecf205d5"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.12/podlight-v0.1.0-alpha.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "344e678c953582ad2718afab2e0a70f2606b4a77a8eda11b372fa1ede791ab74"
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
