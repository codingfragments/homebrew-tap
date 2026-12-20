class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.2.2"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.2/cf-diary-v0.2.2-macos-arm64.tar.gz"
      sha256 "0c265ea74d4248d0772b574e71e6a137b7ed78b3d05e3a64c82e1b1ed1d2bf9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.2/cf-diary-v0.2.2-linux-arm64.tar.gz"
      sha256 "f68081324ed373b9d0a1f0e4f1f9333a876cb7ba3856a82d35cdad65aaaa078a"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.2/cf-diary-v0.2.2-linux-x64.tar.gz"
      sha256 "e91e2c5768e3184647cdac3cddb8454b9ee38357b0a04a8202836ec5e39f172f"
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
