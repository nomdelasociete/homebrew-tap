cask "emile" do
  version "0.1.2,4"
  sha256 "58081916aa8a2cfa66dc872cb9937f96b2afc5ca159fa973ad007d9e97222fb1"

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
