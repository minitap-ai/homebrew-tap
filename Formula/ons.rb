class Ons < Formula
  desc "ons, the former name of minitap (Minitap Machines): run code in EU microVM sandboxes"
  homepage "https://machines.minitap.ai"
  version "0.2.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/ons-0.2.20-aarch64-apple-darwin.tar.gz"
      sha256 "671be23a1b2484ab38ca53ad1e33a9849b7df00eae8a9ff8ed2b05ca96b19cf5"
    end
    on_intel do
      url "https://get.minitap.ai/cli/ons-0.2.20-x86_64-apple-darwin.tar.gz"
      sha256 "9eb132fd42965dd8ca04d15a49dabae84b771407512f7634a5d5f07dfe1c9692"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/ons-0.2.20-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ee86f1bb4be69cbb74e554e643ffca164de1bb3b0e322b6d85f1de78483368b"
    end
    on_intel do
      url "https://get.minitap.ai/cli/ons-0.2.20-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b04fa4f245c84bd633702ee68097609aef6fa6fcc905192528a13a01176026f"
    end
  end

  def install
    bin.install "ons"
  end

  test do
    assert_equal "ons #{version}", shell_output("#{bin}/ons --version").strip
  end
end
