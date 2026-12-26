class Ons < Formula
  desc "ons, the former name of minitap (Minitap Machines): run code in EU microVM sandboxes"
  homepage "https://machines.minitap.ai"
  version "0.2.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/ons-0.2.22-aarch64-apple-darwin.tar.gz"
      sha256 "f666bb3e91f4727340b24f8efdd180b9409a918ab9194c7a26ca6cb43a090479"
    end
    on_intel do
      url "https://get.minitap.ai/cli/ons-0.2.22-x86_64-apple-darwin.tar.gz"
      sha256 "c78f8b88aff4ee1676b8c62371c99bfa562944fa2463f54fda25598591a93d5c"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/ons-0.2.22-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c92f7fccd42e69e4b8b7a67cfc39b2e4228e06abc5af03740abfc96a4bfbd15b"
    end
    on_intel do
      url "https://get.minitap.ai/cli/ons-0.2.22-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1e71576add6642f6efe528b6837e00b859bb60f816b5359c42daa9026b87343b"
    end
  end

  def install
    bin.install "ons"
  end

  test do
    assert_equal "ons #{version}", shell_output("#{bin}/ons --version").strip
  end
end
