cask "emile" do
  version "0.1.7,9"
  sha256 "7de60c60ff5aaff7c34c184f3b9b0e6e463a33ece94a0249edd9a7714c66acc9"

  url "https://emile.email/downloads/emile-#{version.csv.first}-#{version.csv.second}.dmg"
  name "emile"
  desc "Email client that turns inbox threads into dossiers and clear decisions"
  homepage "https://emile.email/"

  livecheck do
    url "https://emile.email/downloads/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "emile.app"

  zap trash: [
    "~/Library/Application Support/emile",
    "~/Library/Caches/email.emile.macos",
    "~/Library/Containers/email.emile.macos",
    "~/Library/HTTPStorages/email.emile.macos",
    "~/Library/Preferences/email.emile.macos.plist",
    "~/Library/Saved Application State/email.emile.macos.savedState",
    "~/Library/WebKit/email.emile.macos",
  ]
end
