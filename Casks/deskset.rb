# Updated automatically by Tools/release-website.sh (via Tools/homebrew/update-casks.sh)
# with the real SHA-256 of the signed & notarized Deskset-<version>.dmg on stable releases.
# Never use `:no_check` in published releases.
cask "deskset" do
  version "1.5.0"
  sha256 "8c7fac1400baab1252cea2d281ef41eed79a5713539ea4af762213abb2ca7913"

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
