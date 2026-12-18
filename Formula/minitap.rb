class Minitap < Formula
  desc "Minitap CLI: run code in EU microVM sandboxes with minitap machines"
  homepage "https://machines.minitap.ai"
  version "0.2.15"
  license "Apache-2.0"
  conflicts_with "ons", because: "minitap installs ons too"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.15-aarch64-apple-darwin.tar.gz"
      sha256 "679449f226826a5ec93c4c2fff18a1c91ced656a20195f77c7ab0c103358050e"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.15-x86_64-apple-darwin.tar.gz"
      sha256 "429eebd0449ef08db58781237420c265536fecd8688b9f2b234b65548566b1ba"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56f93e1b5c148292412ca5b7cfb7d0be08367e4387c57c52256af74108927b9c"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18670f6a15e66233a95bb1aadb7725d2336e17ce728ddc162247ca66006b39b7"
    end
  end

  def install
    bin.install "minitap", "ons"
  end

  test do
    assert_equal "minitap #{version}", shell_output("#{bin}/minitap --version").strip
  end
end
