class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.5"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.5/cf-diary-v0.1.5-macos-arm64.tar.gz"
      sha256 "beac03c5f2548e5121975382bac8e244dd9748bb13597852d76b456c19661a1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.5/cf-diary-v0.1.5-linux-arm64.tar.gz"
      sha256 "ddd330bbf344cac687bf0c69f3aaa2e9d8c183d6d9e7a6f9d8114e4bab90d56e"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.5/cf-diary-v0.1.5-linux-x64.tar.gz"
      sha256 "64c01052835beff977690e1807578883138b3f8b70e057198c03cb64df111d23"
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
