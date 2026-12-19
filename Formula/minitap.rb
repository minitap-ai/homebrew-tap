class Minitap < Formula
  desc "Minitap CLI: run code in EU microVM sandboxes with minitap machines"
  homepage "https://machines.minitap.ai"
  version "0.2.16"
  license "Apache-2.0"
  conflicts_with "ons", because: "minitap installs ons too"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.16-aarch64-apple-darwin.tar.gz"
      sha256 "a0276839c3daf390d73af0a9123406e3754c15ddc98c7a344f3be513b7460c1e"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.16-x86_64-apple-darwin.tar.gz"
      sha256 "5a86771ca181ea2b6438dbe1b37d200b8f926a38ba3c776359496425808c9506"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4354c57b297877e9c0d8b426714b98eec5153daef7d8806705c2f5f9d03fb2ae"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "528d554b46b844ad340f456ea86d24794c77241d12c4543e7b285a09e837c18b"
    end
  end

  def install
    bin.install "minitap", "ons"
  end

  test do
    assert_equal "minitap #{version}", shell_output("#{bin}/minitap --version").strip
  end
end
