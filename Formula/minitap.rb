class Minitap < Formula
  desc "Minitap CLI: run code in EU microVM sandboxes with minitap machines"
  homepage "https://machines.minitap.ai"
  version "0.2.24"
  license "Apache-2.0"
  conflicts_with "ons", because: "minitap installs ons too"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.24-aarch64-apple-darwin.tar.gz"
      sha256 "701da09e44634a77e631c8c522b358cc433bfacf6a2a23fd5a867e3ab7ef4ab8"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.24-x86_64-apple-darwin.tar.gz"
      sha256 "2fffe68800689cc38906204803e8adad5ab76659e9a1fa1069a0dab9d1d90b57"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.24-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fc45110edaca6d5d89cd591f9da457c2bdc898e12bbe4982faad175f11c40bf"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.24-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cd1faae41124c60b203d1d0dd9fc59d3d94c8fb96d87450e711d4e235894ca9b"
    end
  end

  def install
    bin.install "minitap", "ons"
  end

  test do
    assert_equal "minitap #{version}", shell_output("#{bin}/minitap --version").strip
  end
end
