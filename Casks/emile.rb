cask "emile" do
  version "0.1.6,8"
  sha256 "12a6759c480b1ec9b06220b4bd6c644da29cd8d7ef9701441e2108c1512d4e80"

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
