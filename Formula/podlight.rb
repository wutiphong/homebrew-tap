class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.2/podlight-v0.1.0-alpha.2-aarch64-apple-darwin.tar.gz"
      sha256 "62f33e935a3fcf637a0e0a8cf220562518a25c92a0f8b004716e5135599e9fb2"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.2/podlight-v0.1.0-alpha.2-x86_64-apple-darwin.tar.gz"
      sha256 "dcba3a3a2cdd468f36f794aaefce5b69c8d9822ee7dd9bf23add2593ba7bc582"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.2/podlight-v0.1.0-alpha.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c740300c01fad3b612338c1d94a5e0e211645845ee4396301a254bc1e507340c"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.2/podlight-v0.1.0-alpha.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8da4ecfb6f1e60d4cff3594ea2a79eb58c2220789372b0ecef0138ad2259799c"
    end
  end

  def install
    bin.install "podlight"
  end

  test do
    assert_match "podlight #{version}", shell_output("#{bin}/podlight --version")
  end
end
