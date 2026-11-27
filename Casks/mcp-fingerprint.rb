cask "mcp-fingerprint" do
  version "0.1.0"
  sha256 "9f2c5840a370c1549a64b7089ad96333d13a2c8f66b1e1f5f1929e85aa6aa1a3"

  url "https://github.com/brendenehlers/homebrew-tap/releases/download/mcp-fingerprint-v#{version}/MCP-Fingerprint-#{version}.zip"
  name "MCP Fingerprint"
  desc "Touch ID approval for the MCP tool calls of AI agents"
  homepage "https://fingerprint.brendenehlers.com/"

  livecheck do
    url :url
    regex(/^mcp-fingerprint-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sequoia

  app "MCP Fingerprint.app"
  binary "#{appdir}/MCP Fingerprint.app/Contents/Helpers/mcp-fingerprint"

  uninstall quit: "com.brendenehlers.MCPFingerprint"

  zap trash: [
    "~/Library/Application Support/com.brendenehlers.MCPFingerprint",
    "~/Library/Caches/com.brendenehlers.MCPFingerprint",
    "~/Library/HTTPStorages/com.brendenehlers.MCPFingerprint",
    "~/Library/Preferences/com.brendenehlers.MCPFingerprint.plist",
    "~/Library/Saved Application State/com.brendenehlers.MCPFingerprint.savedState",
  ]
end
