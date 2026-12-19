class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.6"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.6/cf-diary-v0.1.6-macos-arm64.tar.gz"
      sha256 "32cea560fe8875c75eb5b06990d4928d829c3152140e209b3447987ecfa8aea1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.6/cf-diary-v0.1.6-linux-arm64.tar.gz"
      sha256 "3fec4c0002233e5978ec3aaea1d2e5ee3478b22e28406df541d6baeb937b455d"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.6/cf-diary-v0.1.6-linux-x64.tar.gz"
      sha256 "ff070a96b1cd2be63288218eabb57a04f9158c1cb11777e1e3f7e3eb23c4ca5f"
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
