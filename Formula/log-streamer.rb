class LogStreamer < Formula
  desc "Synthetic ECS log generator and Elastic Security detection rule seeder"
  homepage "https://github.com/SiphAI-SOC/log-streamer"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v#{version}/log-streamer-v#{version}-macos-arm64.tar.gz"
      sha256 "7155bf4b9913d59998622bd1852848cdd31e517421f8c72d754c607d734b8e84"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v#{version}/log-streamer-v#{version}-linux-x86_64.tar.gz"
      sha256 "831242189a9d6e406b74a302985821343c0432e8b8eb19b71c94ef3881835cb6"
    end

    on_arm do
      url "https://github.com/SiphAI-SOC/log-streamer/releases/download/v#{version}/log-streamer-v#{version}-linux-arm64.tar.gz"
      sha256 "13c175c6f65f11c047e01a37b036af68a3cf74dc9399ad8e6d858b30c0ea8354"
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
