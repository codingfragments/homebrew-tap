class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.3"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.3/cf-diary-v0.1.3-macos-arm64.tar.gz"
      sha256 "54f6a407e176842f62b7c75bdf09810e40f45da6bcc8f20bcf42a677dce4fddc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.3/cf-diary-v0.1.3-linux-arm64.tar.gz"
      sha256 "77998221f919bade00dda9c39a12a0535fd22c2c445ed728416da6c676e78158"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.3/cf-diary-v0.1.3-linux-x64.tar.gz"
      sha256 "9ad5f3207f6afe422ffd54ba8cdaf0f85ed6f23493ca75aeab288e2ebc3eaa33"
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
