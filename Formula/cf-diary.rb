class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.7"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.7/cf-diary-v0.1.7-macos-arm64.tar.gz"
      sha256 "047b0d25fe3ce732d95140289338e7290343f418af20d372c6ba0c16d7e8f512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.7/cf-diary-v0.1.7-linux-arm64.tar.gz"
      sha256 "ddacec1c0399f8ec62ca83034f66d4e2d4e9fefdb041a5392f9af9b51ac69f17"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.7/cf-diary-v0.1.7-linux-x64.tar.gz"
      sha256 "e5239e0006cd4a1ff669fc17f021fc1b0b6cbd8aeb9fe0d7c0c8e1e68f49845f"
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
