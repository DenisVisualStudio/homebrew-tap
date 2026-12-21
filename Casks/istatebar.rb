cask "istatebar" do
  version "1.58,104"
  sha256 "e9567239574d1b903592a26e97728080633e0c2406032adca645bf0a1a785ff9"

  url "https://github.com/DenisVisualStudio/iStateBar/releases/download/v#{version.csv.first}/iStateBar-#{version.csv.first}-#{version.csv.second}.dmg"
  name "iStateBar"
  desc "Menu bar monitor for memory pressure, CPU/GPU, temperature, fans and drives"
  homepage "https://istatebar.com/"

  livecheck do
    url "https://istatebar.com/latest.json"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  depends_on macos: :ventura

  app "iStateBar.app"

  uninstall quit: "com.yuanchengma.istatebar"

  zap trash: [
    "~/Library/Application Support/iStateBar",
    "~/Library/Caches/com.yuanchengma.istatebar",
    "~/Library/Preferences/com.yuanchengma.istatebar.plist",
  ]
end
