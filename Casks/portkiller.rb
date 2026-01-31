cask "portkiller" do
  version "1.1.0"
  sha256 "ef93c0098825182501537a558b37c5a77f0e89a0f3b50d860ade98b58aaea067"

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
