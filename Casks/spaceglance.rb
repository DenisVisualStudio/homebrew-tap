cask "spaceglance" do
  version "1.0.0"
  sha256 "8377938f5c678f54887365cb26a30c15ac0532aacbf3c74dd6253b07c9f29123"

  url "https://github.com/DenisVisualStudio/SpaceGlance/releases/download/v#{version}/SpaceGlance.dmg"
  name "SpaceGlance"
  name "存储一览"
  desc "Menu bar and desktop widgets showing used and free space of every disk"
  homepage "https://github.com/DenisVisualStudio/SpaceGlance"

  depends_on macos: :sonoma

  app "SpaceGlance.app"

  zap trash: [
    "~/Library/Group Containers/D53PZCN22U.com.denis.spaceglance",
    "~/Library/Preferences/com.denis.spaceglance.plist",
  ]
end
