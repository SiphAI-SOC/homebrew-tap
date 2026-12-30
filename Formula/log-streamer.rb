class LogStreamer < Formula
  desc "Synthetic ECS log generator and Elastic Security detection rule seeder"
  homepage "https://github.com/SiphAI-SOC/log-streamer"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v0.3.0/log-streamer-v0.3.0-macos-arm64.tar.gz"
      sha256 "c7c04b4f796eedbf7def48af59a12ddac2ce6e2c6a5de4da734e802ec1ffef1c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v0.3.0/log-streamer-v0.3.0-linux-x86_64.tar.gz"
      sha256 "5dc733600f011e7b52d3a6e9001c629178b16691815fe75400ae7e381beef581"
    end

    on_arm do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v0.3.0/log-streamer-v0.3.0-linux-arm64.tar.gz"
      sha256 "242028a119a8830a0810067e8bde7afe43130c063edb6c900055ee9eeae5eba2"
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
