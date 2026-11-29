class Agentferry < Formula
  desc "Account sync for coding agents on every machine"
  homepage "https://agentferry.ailio.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ailio-technologies-inc/agentferry/releases/download/v0.4.1/agentferry-aarch64-apple-darwin.tar.gz"
      sha256 "160a80ad03ab497e28fbecd629c51c5aa7aa78e92449dce422fd1e2c0687a110"
    end

    on_intel do
      url "https://github.com/ailio-technologies-inc/agentferry/releases/download/v0.4.1/agentferry-x86_64-apple-darwin.tar.gz"
      sha256 "20f20b2b30c05c231543da04b3fa8b514f9ad073b5ea954e3479e640032a4b96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ailio-technologies-inc/agentferry/releases/download/v0.4.1/agentferry-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c4c51f22fcfec5944d5d55285982f776f99385221967a7dce7de49f8b83300d0"
    end

    on_intel do
      url "https://github.com/ailio-technologies-inc/agentferry/releases/download/v0.4.1/agentferry-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae9a81a20bb0725c81c57ae1947c438d3f6973f64cd6a7e557a3188499822a2c"
    end
  end

  def install
    bin.install "agentferry"
  end

  service do
    run [opt_bin/"agentferry", "daemon"]
    keep_alive true
    environment_variables AGENTFERRY_AUTO_UPDATE: "0"
    log_path var/"log/agentferry.log"
    error_log_path var/"log/agentferry.log"
  end

  test do
    assert_match "agentferry #{version}", shell_output("#{bin}/agentferry --version")
  end
end
