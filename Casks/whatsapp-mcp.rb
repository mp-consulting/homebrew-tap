cask "whatsapp-mcp" do
  version "0.3.0"
  sha256 "5963f19fc696a2be41411fabb160b9228ab6c617178ece85cac47a132b06cd28"

  url "https://github.com/mp-consulting/whatsapp-mcp/releases/download/v#{version}/WhatsAppMCP-#{version}.dmg"
  name "WhatsApp MCP"
  desc "MCP server and menu bar app that lets Claude read and answer WhatsApp chats"
  homepage "https://github.com/mp-consulting/whatsapp-mcp"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "WhatsApp MCP.app"
  binary "#{appdir}/WhatsApp MCP.app/Contents/Helpers/WhatsApp MCP Server.app/Contents/MacOS/whatsapp-mcp"

  uninstall quit: "com.mpconsulting.WhatsAppMCP"

  zap trash: [
    "~/Library/Application Support/whatsapp-mcp",
    "~/Library/Caches/whatsapp-mcp",
    "~/Library/Caches/WhatsAppMCP",
    "~/Library/Preferences/com.mpconsulting.WhatsAppMCP.plist",
  ]

  caveats <<~EOS
    Open WhatsApp MCP from Applications, link your phone with the QR code,
    then click Connect in its Claude tab.
    This is an unofficial WhatsApp client: WhatsApp can restrict accounts that use one.
  EOS
end
