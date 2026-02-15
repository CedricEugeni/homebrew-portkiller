cask "portkiller" do
  version "1.1.1"
  sha256 "f7da0043eee7cdfb38cdc015231fbfa3fdf906cc5785fce3f3f98de61b46cb22"

  url "https://github.com/CedricEugeni/portkiller/releases/download/v#{version}/PortKiller-v#{version}.zip"
  name "PortKiller"
  desc "Menu bar app to view and kill processes occupying ports"
  homepage "https://github.com/CedricEugeni/portkiller"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "PortKiller.app"

  zap trash: [
    "~/Library/Preferences/com.cedric.portkiller.plist",
    "~/Library/Saved Application State/com.cedric.portkiller.savedState",
  ]
end
