cask "webcodex-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.5.2"
  sha256 arm:   "fb5a85579457ece6d029ef0dfb4235d2f00f9ce2251dd2d77cba9a8776438988",
         intel: "985493bccdde3df796897bf75412d9dbab8c59e6ebbab0ad19332e1004b7cc13"

  url "https://github.com/yyjeqhc/webcodex/releases/download/v#{version}/webcodex-desktop-v#{version}-darwin-#{arch}.dmg"
  name "WebCodex Desktop"
  desc "Desktop app that lets AI coding agents work with code on your local machine"
  homepage "https://github.com/yyjeqhc/webcodex"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "WebCodex Desktop.app"

  zap trash: [
    "~/Library/Application Support/dev.webcodex.desktop",
    "~/Library/Caches/dev.webcodex.desktop",
    "~/Library/Preferences/dev.webcodex.desktop.plist",
    "~/Library/WebKit/dev.webcodex.desktop",
  ]
end
