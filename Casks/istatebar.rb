cask "istatebar" do
  version "1.53,99"
  sha256 "bf811c7aecfe62fa1a067e437ee44fb1f43b99266279e668c2332a6ebcc4a4c6"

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
