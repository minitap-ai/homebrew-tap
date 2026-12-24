class Minitap < Formula
  desc "Minitap CLI: run code in EU microVM sandboxes with minitap machines"
  homepage "https://machines.minitap.ai"
  version "0.2.21"
  license "Apache-2.0"
  conflicts_with "ons", because: "minitap installs ons too"

  on_macos do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.21-aarch64-apple-darwin.tar.gz"
      sha256 "2ae9258f0f0ff06512bb6b00d8830d3d1e17d9613e311139631733b1957c9a10"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.21-x86_64-apple-darwin.tar.gz"
      sha256 "2aeb2a477d0e10a11ace9ac919c8b0cb5bbf9cd0317d594565827f0677491882"
    end
  end

  on_linux do
    on_arm do
      url "https://get.minitap.ai/cli/minitap-0.2.21-aarch64-unknown-linux-musl.tar.gz"
      sha256 "60b93e7fcce22ffb988c4f77d1111090f58d9f419db719d548d78e3a357418da"
    end
    on_intel do
      url "https://get.minitap.ai/cli/minitap-0.2.21-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c1e734c7ed79eed62a60de5d4d8e9edb0d9545875d55a0d42b7cc5bdf2f1c05"
    end
  end

  def install
    bin.install "minitap", "ons"
  end

  test do
    assert_equal "minitap #{version}", shell_output("#{bin}/minitap --version").strip
  end
end
