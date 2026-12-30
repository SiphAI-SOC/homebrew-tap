class AtomicInstaller < Formula
  desc "Single-binary CLI for user-local PowerShell and Atomic Red Team setup"
  homepage "https://github.com/SiphAI-SOC/atomic-installer"
  version "0.1.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v#{version}/atomic-installer-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "efd6d4099c031096f847ccf05836f303cea65b946907dc8e2b3c598829fbb1cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v#{version}/atomic-installer-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c52937347aa1267d6acc2d7cc287c368beb7ab761d5a55bb8cd701f33d0c64fb"
    end

    on_arm do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v#{version}/atomic-installer-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98b35426cf9a71f82b8adda888f83463a060a396de59bf837441ea77e4dadea0"
    end
  end

  def install
    bin.install "atomic-installer"
    generate_completions_from_executable(bin/"atomic-installer", "--completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atomic-installer --version")
    assert_match "Usage", shell_output("#{bin}/atomic-installer --help")
  end
end
