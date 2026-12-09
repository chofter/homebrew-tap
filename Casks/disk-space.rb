cask "disk-space" do
  version "1.2.1"
  sha256 "e6b48df95285fecd221941e1e9f58d42369dbf8a9d4ef49018bdd228e96eefbd"

  url "https://firebasestorage.googleapis.com/v0/b/myelevation-1.firebasestorage.app/o/diskspace%2Freleases%2F1.2.0%2FDiskSpace-1.2.1.dmg?alt=media&token=dec959c3-8da9-44af-b3b1-19b08d8a2456"
  name "Disk Space"
  desc "Disk usage analyser that shows where the space went while it scans"
  homepage "https://www.diskspace.io/"

  # The same endpoint the app itself asks when its About window opens, so brew
  # and the app agree about what the current version is.
  livecheck do
    url "https://www.diskspace.io/api/latest-version?platform=macos"
    strategy :json do |json|
      json.dig("latest", "version")
    end
  end

  # macOS 15, which is what the app requires. The bare symbol is the spelling
  # Homebrew's own linter asks for, and it means that version or later.
  depends_on macos: :sequoia

  app "Disk Space.app"

  # Everything the app writes outside itself: the per-folder scan dates that
  # "added since last scan" is measured against, the debug logs, and the
  # settings.
  zap trash: [
    "~/Library/Application Support/DiskSpace",
    "~/Library/Logs/DiskSpace",
    "~/Library/Preferences/com.chofter.diskspace.plist",
  ]
end
