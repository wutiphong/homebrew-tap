class Macdoctor < Formula
  desc "Terminal system doctor for macOS: cleanup, processes, startup items, health"
  homepage "https://github.com/wutiphong/macdoctor"
  license "MIT"

  depends_on :macos

  # brew audit allows url / sha256 under on_arm / on_intel only inside on_macos
  on_macos do
    on_arm do
      url "https://github.com/wutiphong/macdoctor/releases/download/v0.1.0-alpha.1/macdoctor-v0.1.0-alpha.1-aarch64-apple-darwin.tar.gz"
      sha256 "852091e9654b24294225927d3c65df85053fd5561097868156225c90c93d1fe8"
    end
    on_intel do
      url "https://github.com/wutiphong/macdoctor/releases/download/v0.1.0-alpha.1/macdoctor-v0.1.0-alpha.1-x86_64-apple-darwin.tar.gz"
      sha256 "40d1f9a0ff430bc6411ce61b1b40bc7ed020fa6ad61c7e5fbcc63f6bcb521856"
    end
  end

  def install
    bin.install "macdoctor"
  end

  test do
    assert_match "macdoctor #{version}", shell_output("#{bin}/macdoctor --version")
  end
end
