cask "istatebar" do
  version "1.57,103"
  sha256 "96779e1f6ea1b1d96cd9d1ebd3ce80b6db2a7b485ac81ca25fcb6417be3203c9"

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
