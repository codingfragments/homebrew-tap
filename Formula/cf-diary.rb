class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.2"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.2/cf-diary-v0.1.2-macos-arm64.tar.gz"
      sha256 "dfa57c84891f59b8df854cc93f5c25fb8bb571d8aa07e72e885c4551ccbf770e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.2/cf-diary-v0.1.2-linux-arm64.tar.gz"
      sha256 "ee5738aa80663488c945bab443ee936d22d6ba569391dcd62dcb3dcb28f05c0a"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.2/cf-diary-v0.1.2-linux-x64.tar.gz"
      sha256 "fa3b1eaaee4f192338964766ce389a562ff60104a9576cf81469bdb2cac88a20"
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
