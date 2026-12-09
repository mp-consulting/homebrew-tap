cask "whatsapp-mcp" do
  version "0.1.0"
  sha256 "83fadb6b8cc51bd37c2cd19aa2726258869e07797f5feb6685e0a5a5754d5777"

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
