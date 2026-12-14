cask "kazumi" do
  version "2.5.0"
  sha256 "c06432810558585bdaadd0c3e3c3cad4d290d3982a2870746a06f9caa5617a1c"

  url "https://github.com/Predidit/Kazumi/releases/download/#{version}/Kazumi_macos_#{version}.dmg"
  name "Kazumi"
  desc "基于自定义规则的番剧采集APP"
  homepage "https://github.com/Predidit/Kazumi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Kazumi.app"
end
