cask "portfelj-app" do
  arch arm: "arm64", intel: "x64"

  version "0.12.1"
  sha256 arm:   "cc65b2eebfcbcef58c50adc5726001f49e4964767ab5069deddc7b0abce66c0a",
         intel: "f6804b020b7d520ae2dc27c638d0c80c364145e5e5082bca27b1b703964cbb2a"

  url "https://github.com/arnika-us/homebrew-portfelj/releases/download/v#{version}/portfelj_app_#{version}_macos_#{arch}.zip"
  name "Portfelj"
  desc "Desktop app to explore IB flex reports and convert to CSV and eDavki XML"
  homepage "https://portfelj.net/"

  depends_on :macos

  app "Portfelj.app"

  uninstall quit: "net.portfelj.desktop"

  zap trash: [
    "~/Library/Application Support/net.portfelj.cli/ui-state.json",
    "~/Library/Application Support/net.portfelj.cli/window-state.json",
    "~/Library/Caches/net.portfelj.desktop",
    "~/Library/Preferences/net.portfelj.desktop.plist",
    "~/Library/WebKit/net.portfelj.desktop",
  ]
end
