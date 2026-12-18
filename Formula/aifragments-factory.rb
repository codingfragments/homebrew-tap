class AifragmentsFactory < Formula
  desc "Sovereign, harness-agnostic agentic coding factory"
  homepage "https://github.com/codingfragments/aifragments-factory"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/aifragments-factory/releases/download/v0.1.0/aifragments-factory-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "4e1fe0187b065600410ba873320838845ffbf81feb37155e214873c56cb777fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/aifragments-factory/releases/download/v0.1.0/aifragments-factory-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92f7716743b8274c2127353d0e683b41e4a01017a16e057bafab1eea40c51a14"
    end
    on_intel do
      url "https://github.com/codingfragments/aifragments-factory/releases/download/v0.1.0/aifragments-factory-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95e6ccb2baf3c79ed4a28f43125631e89effab2a2d509e033231a86fa8a5b580"
    end
  end

  def install
    bin.install "bin/factory"
    pkgshare.install Dir["share/aifragments-factory/*"]
    fish_completion.install "completions/factory.fish"
    zsh_completion.install "completions/_factory"
    bash_completion.install "completions/factory.bash"
  end

  service do
    run [opt_bin/"factory", "daemon", "run", "--bind", "127.0.0.1:4170"]
    keep_alive true
    log_path var/"log/aifragments-factory.log"
    error_log_path var/"log/aifragments-factory.log"
  end

  test do
    assert_match "factory #{version}", shell_output("#{bin}/factory version")
  end
end
