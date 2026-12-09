cask "disk-space" do
  version "1.2.0"
  sha256 "873e8146b0c073716b6b9320b040e206fdc2c2d7bc4066f52044ea58f37090ce"

  url "https://firebasestorage.googleapis.com/v0/b/myelevation-1.firebasestorage.app/o/diskspace%2Freleases%2F1.2.0%2FDiskSpace-1.2.0.dmg?alt=media&token=634dd766-6249-4a09-9ad3-d6f83bc0284a"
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
