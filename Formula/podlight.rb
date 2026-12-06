class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.1/podlight-v0.1.0-alpha.1-aarch64-apple-darwin.tar.gz"
      sha256 "3f37da5d05dfb27a5d148cc6e19c9024229bfe137cfc6808f9eaefd6a1763eff"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.1/podlight-v0.1.0-alpha.1-x86_64-apple-darwin.tar.gz"
      sha256 "312a8c15e48d7cab851c5188d81c4406d05abf65177fc36856a28d38ebd16603"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.1/podlight-v0.1.0-alpha.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59debd26bc90aa97dec7310225ade44de9bf8dba466049d2bffd1940dc08c924"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.1/podlight-v0.1.0-alpha.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed19484dc3f8559bda878f5649ded7365c05636a438867e624f543a5cc4946cd"
    end
  end

  def install
    bin.install "podlight"
  end

  test do
    assert_match "podlight #{version}", shell_output("#{bin}/podlight --version")
  end
end
