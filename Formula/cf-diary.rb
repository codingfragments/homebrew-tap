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
      sha256 "98a04680193d6b9141cdf870448a861572772f3ea1f49bf39d46fb8f515a063e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.1/cf-diary-v0.2.1-linux-arm64.tar.gz"
      sha256 "a7adb99fe94249665c954a0ea9982e140e121a31445014065d7814cd4d3e6d28"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.2.1/cf-diary-v0.2.1-linux-x64.tar.gz"
      sha256 "71f86db748b87538f9730b587f802f782b2a96bb0f388b230ebd35eb2ce59a89"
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
