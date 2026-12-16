class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.0"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.0/cf-diary-v0.1.0-macos-arm64.tar.gz"
      sha256 "70751ba7dc48c9274bd9be9561bad0ed0b0e8f000cc99af5128cfe298ddcb47a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.0/cf-diary-v0.1.0-linux-arm64.tar.gz"
      sha256 "cae4c77ef2a95c3b05987837eba206e207e27df86bdc4ee1610c55e59226a9a4"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.0/cf-diary-v0.1.0-linux-x64.tar.gz"
      sha256 "355d9e59caa4f456c1a8d7026f2df8d25463abfb654302e0985820632d0bbff7"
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
