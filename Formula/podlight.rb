class Podlight < Formula
  desc "Terminal UI for Kubernetes"
  homepage "https://github.com/wutiphong/podlight"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.4/podlight-v0.1.0-alpha.4-aarch64-apple-darwin.tar.gz"
      sha256 "0837b82b009e52981eca5f4ec85166f8e87a2475a197f99830a1140d0f02eda3"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.4/podlight-v0.1.0-alpha.4-x86_64-apple-darwin.tar.gz"
      sha256 "40c11ce3f70141883603ab38d6238085ce2e1aa9a4138443ca56dca4266f9a1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.4/podlight-v0.1.0-alpha.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ca35c2f365c3e0f08fa2ee96f6c4c4c90894943b145ca20b224ffb9c046553f"
    end
    on_intel do
      url "https://github.com/wutiphong/podlight/releases/download/v0.1.0-alpha.4/podlight-v0.1.0-alpha.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30f4a771ff54e9d8c9b93fe5ccb2cc11c86754cb16f300900521a395ef83deb6"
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
