class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.2.0"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.0/cf-diary-v0.2.0-macos-arm64.tar.gz"
      sha256 "968aa1846bf51dbde3395d38ab401623cce4d84706850ce37c056f3e212b506f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.0/cf-diary-v0.2.0-linux-arm64.tar.gz"
      sha256 "bc3fd9d4e06f0477f5b5c1fc5768e5a06dc27b02b8b815630739d1f24d823208"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.0/cf-diary-v0.2.0-linux-x64.tar.gz"
      sha256 "6fc85a9b0d927e05d54b9d50e9280d32ca754a923533607d173ec6a8dd14ce93"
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
