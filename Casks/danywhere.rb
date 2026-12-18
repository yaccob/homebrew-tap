cask "danywhere" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "1ce4954ef3a1fe60a8752bb360bc10937de71d6c64fc9188cad30bb38907057d",
         intel: "8d1664cdd9076390676f19e29f40e49c50e9185f30f768f18a7fb76018344321"

  url "https://github.com/yaccob/DanyWhere/releases/download/danywhere-v#{version}/DanyWhere_#{version}_#{arch}.dmg"
  name "DanyWhere"
  desc "Speech to text with dictation shortcuts, on your computer or on a server"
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
