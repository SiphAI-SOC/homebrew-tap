class AtomicInstaller < Formula
  desc "Single-binary CLI for user-local PowerShell and Atomic Red Team setup"
  homepage "https://github.com/SiphAI-SOC/atomic-installer"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v0.1.1/atomic-installer-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "efd6d4099c031096f847ccf05836f303cea65b946907dc8e2b3c598829fbb1cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v0.1.1/atomic-installer-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c52937347aa1267d6acc2d7cc287c368beb7ab761d5a55bb8cd701f33d0c64fb"
    end

    on_arm do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v0.1.1/atomic-installer-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98b35426cf9a71f82b8adda888f83463a060a396de59bf837441ea77e4dadea0"
    end
  end

  def install
    bin.install "atomic-installer"
    generate_completions_from_executable(bin/"atomic-installer", "--completions")
  end

  test do
    help_output = shell_output("#{bin}/atomic-installer --help")
    assert_match "atomic-installer #{version}", help_output
    assert_match "USAGE:", help_output
    assert_match "compdef", shell_output("#{bin}/atomic-installer --completions zsh")
  end
end
