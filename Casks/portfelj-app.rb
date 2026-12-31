cask "portfelj-app" do
  arch arm: "arm64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "73a71089109fb3ace6a4aae659b83642977d4ab1cb9452f041ee8925cd6f7ef7",
         intel: "1f4e9a254dee94a9d94b1524c81bd2fedd5d5061496247cb4e646867e7f0471f"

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
