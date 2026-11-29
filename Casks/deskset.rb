cask "deskset" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.0"
  sha256 arm:   "5c33bb18bb1096b28b94cfa4dee4b58aec8f5384b0dd9fbff4dea768cefd0425",
         intel: "df211ae2a1d2b0d12c6779c76f0dec1fc3b7875dfa3761c60c646f07eb8e7a8d"

  url "https://github.com/jokyme/Deskset/releases/download/v#{version}/Deskset-#{version}-#{arch}.dmg"
  name "Deskset"
  desc "Desktop widgets that also run Rainmeter skins"
  homepage "https://www.ideskset.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Deskset.app"

  uninstall quit: "app.deskset.Deskset"

  zap trash: [
    "~/Library/Application Support/Deskset",
    "~/Library/Caches/app.deskset.Deskset",
    "~/Library/Caches/Deskset",
    "~/Library/Logs/Deskset",
    "~/Library/Preferences/app.deskset.Deskset.plist",
  ]
end
