class CfDiary < Formula
  desc "Hyperlinked e-paper diary generator and local Studio web app"
  homepage "https://github.com/codingfragments/diary"
  version "0.3.0"
  license "MIT"

  depends_on "typst"
  depends_on "poppler"

  on_macos do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.3.0/cf-diary-v0.3.0-macos-arm64.tar.gz"
      sha256 "63431f6ab6f6b92db24ac6e42d5c45dc55504c0749728e3711517f3923cd0e31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingfragments/diary/releases/download/v0.3.0/cf-diary-v0.3.0-linux-arm64.tar.gz"
      sha256 "7a0418e4196b6c621f6430f35455b99acfb8d0f9b92441daf13ca891f57537ce"
    end
    on_intel do
      url "https://github.com/codingfragments/diary/releases/download/v0.3.0/cf-diary-v0.3.0-linux-x64.tar.gz"
      sha256 "846389406a17e6b73b3f5b31add74a23d3d4c491ad8f32af1ebbe4896d05cff4"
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
