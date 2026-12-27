class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.4.0"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.4.0/cf-diary-v0.4.0-macos-arm64.tar.gz"
      sha256 "f0f223d699336e4cd5132d0ee8442d5b4ba0257f6e525afb7787e237ca462b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.4.0/cf-diary-v0.4.0-linux-arm64.tar.gz"
      sha256 "832dae38f59f1078c4cb89d23e981df18b3b634a1c7111cb308d66f05dffb763"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.4.0/cf-diary-v0.4.0-linux-x64.tar.gz"
      sha256 "5a32d10101b80884fb30923a02ca6390e1bc27ad42af5ee262b201f8327f998f"
    end
  end

  def install
    pkgshare.install Dir["share/cf-diary/*"]
    libexec.install "bin/cf-diary"
    (bin/"cf-diary").write_env_script libexec/"cf-diary", CF_DIARY_APP_ROOT: pkgshare
  end

  test do
    assert_match "cf-diary", shell_output("#{bin}/cf-diary --help")
  end
end
