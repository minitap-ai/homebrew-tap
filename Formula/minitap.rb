class Minitap < Formula
  desc "Minitap CLI: run code in EU microVM sandboxes with minitap machines"
  homepage "https://machines.minitap.ai"
  version "0.2.23"
  license "Apache-2.0"
  conflicts_with "ons", because: "minitap installs ons too"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.23-aarch64-apple-darwin.tar.gz"
      sha256 "b569390dc9ea68946f0ef6f0d17527a706489fc6a2a1bcb5e35a9329fdb4cff2"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.23-x86_64-apple-darwin.tar.gz"
      sha256 "e02185cfdf17cbb374869751ed36529e9ec138d1514ce1ff111e0013c551ccb6"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.23-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85d9b441ac28489b75f9ee814d1a50c50525ec7e980f68403d1f66c6a89696ce"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.23-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52415c08e159036d4473d38805b0607a8b0df7872f5623af4215f4f0799eb19f"
    end
  end

  def install
    bin.install "minitap", "ons"
  end

  test do
    assert_equal "minitap #{version}", shell_output("#{bin}/minitap --version").strip
  end
end
