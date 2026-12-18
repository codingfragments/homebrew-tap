class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.4"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.4/cf-diary-v0.1.4-macos-arm64.tar.gz"
      sha256 "411b3c2ad2755559f1ddfa5791f4ca9bba7f262d8b5280d9f6e9a90dfb79f162"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.4/cf-diary-v0.1.4-linux-arm64.tar.gz"
      sha256 "60bf5d89e60262ebc9d3294d75d8091fbca08b4cd504ba28c9ab531ff529933d"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.4/cf-diary-v0.1.4-linux-x64.tar.gz"
      sha256 "7eaeb95389ae1e7a2d3bbf421d3d1cd1db2a56d9005adb3688d34c6861bd3eac"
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
