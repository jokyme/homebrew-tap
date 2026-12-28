# Updated automatically by Tools/release-website.sh (via Tools/homebrew/update-casks.sh)
# with the real SHA-256 of the signed & notarized Deskset-<version>.dmg on stable releases.
# Never use `:no_check` in published releases.
cask "deskset" do
  version "1.8.0"
  sha256 "638a08219dd694f259cc616ae0b5a9b597fa47fe6e42c5112f82a39aadf56831"

  url "https://download.ideskset.com/Deskset-#{version}.dmg",
      verified: "download.ideskset.com/"
  name "Deskset"
  desc "Desktop widgets, Dynamic Island, Widget Studio, and Rainmeter skins"
  homepage "https://ideskset.com/"

  livecheck do
    url "https://ideskset.com/pro/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Deskset.app"

  zap trash: [
    "~/Library/Caches/com.deskset.pro",
    "~/Library/Containers/com.deskset.pro",
    "~/Library/Preferences/com.deskset.pro.plist",
  ]
end
