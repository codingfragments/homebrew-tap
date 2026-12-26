class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.3.1"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.3.1/cf-diary-v0.3.1-macos-arm64.tar.gz"
      sha256 "c1d13adbbcf61bfcb2bd4682086d969f19db9e01c74f42c6361d77b4b570e36d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.3.1/cf-diary-v0.3.1-linux-arm64.tar.gz"
      sha256 "553597a53c552b247e4e16b38461d246e143494aadeadea22b118df1e9bb8132"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.3.1/cf-diary-v0.3.1-linux-x64.tar.gz"
      sha256 "7596bddc06283448777a38fc6818d8c7649ef71e37703306bcb1c4296b2d62d4"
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
