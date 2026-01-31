cask "portkiller" do
  version "1.0.0"
  sha256 "ca6f5fa5e8804e7390debdf6d02c3c30e392c7aaf59e1ba91748bb1674996f61"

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
