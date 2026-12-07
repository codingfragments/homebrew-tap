cask "yarvis" do
  version "0.13.0"
  sha256 "aa6e0f1f524105b7cb624f836d67779fe7b59c04e8f5177e86bc6ae4da67404e"

  url "https://github.com/codingfragments/yarvis/releases/download/v#{version}/Yarvis_#{version}_aarch64.dmg"
  name "Yarvis"
  desc "Personal Knowledge Assistant"
  homepage "https://github.com/codingfragments/yarvis"

  depends_on arch: :arm64

  app "Yarvis.app"
  binary "#{appdir}/Yarvis.app/Contents/MacOS/yarvis-cli", target: "yarvis"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Yarvis.app"],
                   sudo: false
  end

  caveats <<~EOS
    The headless Yarvis CLI & MCP server is linked at:
      #{HOMEBREW_PREFIX}/bin/yarvis

    To connect Claude Desktop or Claude Code, configure your MCP server with:
      command: "#{HOMEBREW_PREFIX}/bin/yarvis"
      args:    ["mcp"]
  EOS

  zap trash: [
    "~/.yarvis",
  ]
end
