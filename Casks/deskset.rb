# Updated automatically by Tools/release-website.sh (via Tools/homebrew/update-casks.sh)
# with the real SHA-256 of the signed & notarized Deskset-<version>.dmg on stable releases.
# Never use `:no_check` in published releases.
cask "deskset" do
  version "1.4.0"
  sha256 "c5bd8f998731e4c54fb9585845a7bee6573e83893f2a3e3c59ec5f3807c727f0"

  url "https://download.ideskset.com/Deskset-#{version}.dmg",
      verified: "download.ideskset.com/"
  name "Deskset"
  desc "Native macOS desktop widgets, Rainmeter skins, React extensions, and Dynamic Island"
  homepage "https://ideskset.com/"

  livecheck do
    url "https://ideskset.com/pro/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Deskset.app"

  zap trash: [
    "~/Library/Containers/com.deskset.pro",
    "~/Library/Preferences/com.deskset.pro.plist",
    "~/Library/Caches/com.deskset.pro",
  ]
end
