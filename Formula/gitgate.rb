class Gitgate < Formula
  desc "Git smart-HTTP gateway that adds one GitHub credential, with an agent-safe mode"
  homepage "https://gitgate.ailio.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ailio-technologies-inc/gitgate/releases/download/v0.1.0/gitgate-aarch64-apple-darwin.tar.gz"
      sha256 "3bb6aff64cbe810cbf3c08f0b4f83a2dd74b2fb675c00882dd03eae2ac4e4b9d"
    end

    on_intel do
      url "https://github.com/ailio-technologies-inc/gitgate/releases/download/v0.1.0/gitgate-x86_64-apple-darwin.tar.gz"
      sha256 "a9d41c331119ef4b04468136179425f6cb3dfed58daa7905b9e76cc317728391"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ailio-technologies-inc/gitgate/releases/download/v0.1.0/gitgate-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00193937d18c97c40239c8fd53ce8ab385d6cdc843681a00a78deb48bf6c1b60"
    end

    on_intel do
      url "https://github.com/ailio-technologies-inc/gitgate/releases/download/v0.1.0/gitgate-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2350cbe09e24e2809dab3b75d625329c447ea8e5c40d3d183b0470b01f5419eb"
    end
  end

  def install
    bin.install "gitgate"
    pkgshare.install ".env.example"
  end

  def caveats
    <<~EOS
      gitgate reads its settings from environment variables or a .env file in its working directory.
      For `brew services`, put the .env in #{etc}/gitgate (start from #{opt_pkgshare}/.env.example).
      With no access variables set, nobody is admitted. Docs: https://gitgate.ailio.dev/llms.txt
    EOS
  end

  service do
    run [opt_bin/"gitgate"]
    keep_alive true
    working_dir etc/"gitgate"
    log_path var/"log/gitgate.log"
    error_log_path var/"log/gitgate.log"
  end

  test do
    assert_match "gitgate #{version}", shell_output("#{bin}/gitgate --version")
  end
end
