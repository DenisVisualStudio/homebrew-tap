cask "finder-grouping-assistant" do
  version "1.2.8"
  sha256 "4d51cbde18681f098c4746e9cc0ac22ccd90d009d6a16a02881ae346a9f85691"

  url "https://github.com/DenisVisualStudio/Finder-Grouping-Assistant/releases/download/v#{version}/FinderGroupingAssistant.dmg"
  name "Finder Grouping Assistant"
  name "Finder 分组助手"
  desc "Menu bar app that applies your grouping and sorting to every Finder window"
  homepage "https://github.com/DenisVisualStudio/Finder-Grouping-Assistant"

  depends_on macos: :ventura

  app "Finder分组助手.app"

  zap trash: [
    "~/Library/Application Support/FinderGroupingAssistant",
    "~/Library/Application Support/FinderKindGrouping",
    "~/Library/Preferences/com.findergrouping.assistant.plist",
  ]
end
