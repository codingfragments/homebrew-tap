class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.1.1"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.1/cf-diary-v0.1.1-macos-arm64.tar.gz"
      sha256 "aedd282de92a7dba877818a08a59d6ff4021604671cb4d5141fb40ecfaae6fef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.1/cf-diary-v0.1.1-linux-arm64.tar.gz"
      sha256 "7a2fb3434269f00fe16a21cda8e1150d805c4abdcd5a1d38af252fac9b88069f"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.1.1/cf-diary-v0.1.1-linux-x64.tar.gz"
      sha256 "300d7b468de3f4cca0b1fbaafb3f28be146fa8a6cb590c724224bf3dc297c436"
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
