class AifragmentsFactory < Formula
  desc "Sovereign, harness-agnostic agentic coding factory"
  homepage "https://github.com/codingfragments/aifragments-factory"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/aifragments-factory/releases/download/v0.2.0/aifragments-factory-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "717edb7c4f36961117f0f50e2342096b173037ab13dc311cd18e203502485b31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/aifragments-factory/releases/download/v0.2.0/aifragments-factory-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b582bd9882e1cda9b650cda0d3a9039e0ab25473207835188be5408cc9160b4"
    end
    on_intel do
      url "https://github.com/codingfragments/aifragments-factory/releases/download/v0.2.0/aifragments-factory-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64954a2e868abd71562883cd0533dc2200dc5a4bc0364f45949eada323221203"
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
