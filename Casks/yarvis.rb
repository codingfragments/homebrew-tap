cask "yarvis" do
  version "0.16.0"
  sha256 "44e0ff0db275da0b3ff90982145cd0ba44b09e88d60300ff8327009d09a7ecff"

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
