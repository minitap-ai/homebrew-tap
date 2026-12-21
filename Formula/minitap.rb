class Minitap < Formula
  desc "Minitap CLI: run code in EU microVM sandboxes with minitap machines"
  homepage "https://machines.minitap.ai"
  version "0.2.17"
  license "Apache-2.0"
  conflicts_with "ons", because: "minitap installs ons too"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.17-aarch64-apple-darwin.tar.gz"
      sha256 "03f681965f3812f8e5868c793a6a630a0819b891e9c5d78c56f045782bb3c4bf"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.17-x86_64-apple-darwin.tar.gz"
      sha256 "7b82fe2605a4d789903b54392d59e60fa5cccf02605c663ccf08b07faceb2ecf"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7af5a1f3d50cef14eb7fc0344559d49ba14d81e2ef370d605822fdbc715795f9"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d256a2acbd871ad8c1a4ecf0b3bd74408176ec9b9f707ba93a69c590f0304204"
    end
  end

  def install
    bin.install "minitap", "ons"
  end

  test do
    assert_equal "minitap #{version}", shell_output("#{bin}/minitap --version").strip
  end
end
