cask "danywhere" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.4"
  sha256 arm:   "d3cd174d395ebd949e0538ad96a2a14a8a03ea11d7f405e8f26508c0dd8f2eaf",
         intel: "9b4ef3b8df7a7148a3497b97e0618d7504486719beca7107e4d9c6bd8ff24ce6"

  url "https://github.com/yaccob/DanyWhere/releases/download/danywhere-v#{version}/DanyWhere_#{version}_#{arch}.dmg"
  name "DanyWhere"
  desc "Offline speech to text, a personal distribution of Handy"
  homepage "https://github.com/yaccob/DanyWhere"

  livecheck do
    url :url
    regex(/^danywhere[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "DanyWhere.app"

  zap trash: [
    "~/Library/Application Support/com.yaccob.danywhere",
    "~/Library/Caches/com.yaccob.danywhere",
    "~/Library/LaunchAgents/DanyWhere.plist",
    "~/Library/Logs/com.yaccob.danywhere",
    "~/Library/WebKit/com.yaccob.danywhere",
  ]
end
