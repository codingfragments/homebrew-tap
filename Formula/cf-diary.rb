class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.2.1"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.1/cf-diary-v0.2.1-macos-arm64.tar.gz"
      sha256 "9de402b37426a4376b666817367db5b8fec9b28087808bc401b55405d208541e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.1/cf-diary-v0.2.1-linux-arm64.tar.gz"
      sha256 "4aab72a753811d7dc0b8b68956e1512328419c974c1c75a7c7d592f24b447418"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.1/cf-diary-v0.2.1-linux-x64.tar.gz"
      sha256 "f784579413f12c4ad6dcc9ff9e9a5649c7c5a57f3a10b26c690e7f0895c180d7"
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
