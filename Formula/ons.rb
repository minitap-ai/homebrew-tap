class Ons < Formula
  desc "Onshore CLI: run code in EU microVM sandboxes"
  homepage "https://onshore.sh"
  version "0.2.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.onshore.sh/cli/ons-0.2.14-aarch64-apple-darwin.tar.gz"
      sha256 "5150e022c6799d267e1afb030cc1519201075e0811d8a37c823638a0ff531914"
    end
    on_intel do
      url "https://get.onshore.sh/cli/ons-0.2.14-x86_64-apple-darwin.tar.gz"
      sha256 "c59e05635563d78e1c17b15b2f43d4e8900e57aa15c090fad7ab998a66c98fcd"
    end
  end

  on_linux do
    on_arm do
      url "https://get.onshore.sh/cli/ons-0.2.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5f6c4231610faa61ccbc7947f55f2d33d448a907102629bf30a8459d06199e7"
    end
    on_intel do
      url "https://get.onshore.sh/cli/ons-0.2.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "022df16cac34d785277cc134ef1d51e02c733a691b34c37efdf1947181edbb48"
    end
  end

  def install
    bin.install "ons"
  end

  test do
    assert_equal "ons #{version}", shell_output("#{bin}/ons --version").strip
  end
end
