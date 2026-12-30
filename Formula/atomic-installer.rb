class AtomicInstaller < Formula
  desc "Single-binary CLI for user-local PowerShell and Atomic Red Team setup"
  homepage "https://github.com/SiphAI-SOC/atomic-installer"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v0.1.2/atomic-installer-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "91eee8335e3df53380b6693cb1ef63430699fd24f53e02bb955a7ddd9e61047f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v0.1.2/atomic-installer-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e16add34aaaf7e39eababc67125f520932e588734eb14ae8a8b0d24c5222d509"
    end

    on_arm do
      url "https://github.com/SiphAI-SOC/atomic-installer/releases/download/v0.1.2/atomic-installer-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1c828402827968b201a7c4a114fdff622659e1f781f499c701dbcbf53206ebc"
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
