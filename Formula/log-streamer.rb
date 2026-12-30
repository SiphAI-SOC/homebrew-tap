class LogStreamer < Formula
  desc "Synthetic ECS log generator and Elastic Security detection rule seeder"
  homepage "https://github.com/SiphAI-SOC/log-streamer"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v0.3.1/log-streamer-v0.3.1-macos-arm64.tar.gz"
      sha256 "e99e98cd6b385105a4dbd2ee68348c47eff49f21b82b86e2c53a3aa48a9d89c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v0.3.1/log-streamer-v0.3.1-linux-x86_64.tar.gz"
      sha256 "53b34190fd3779d92319355aaada42ee63a3720672e407af6a6168c5dafa5dc0"
    end

    on_arm do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v0.3.1/log-streamer-v0.3.1-linux-arm64.tar.gz"
      sha256 "89b7054aa8182e916f5c2101e6718d012361083de5ff6bfcae4091bc4f3cafe3"
    end
  end

  def install
    bin.install "log-streamer"
    pkgshare.install ".env.example"
  end

  def caveats
    <<~EOS
      A sample configuration file has been installed to:
        #{opt_pkgshare}/.env.example

      Copy it to .env in your working directory and edit as needed:
        cp #{opt_pkgshare}/.env.example .env
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/log-streamer --version")
    assert_match "USAGE", shell_output("#{bin}/log-streamer --help")
  end
end
