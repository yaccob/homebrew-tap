cask "danywhere" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.1"
  sha256 arm:   "0f5f5072fbe012d6f5b55ff92cf6ccdc4f472c5f5cb7346d11a407b832ca9111",
         intel: "6313ad1bc5c5cb3f2c570ff170dc2d5f80d7e00cdbd35891e1d91f22c37756f9"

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
