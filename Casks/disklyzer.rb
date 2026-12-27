cask "disklyzer" do
  version "0.9.7"
  sha256 "1ba58c2a83d209e8fa67f538123a3df810ef722264e4963c22a38a2409a8571e"

  url "https://github.com/AA1labs/DiskLyzer/releases/download/v#{version}/DiskLyzer-#{version}.dmg"
  name "DiskLyzer"
  desc "Disk space explorer that shows what is safe to remove"
  homepage "https://aa1labs.com/disklyzer"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "DiskLyzer.app"

  zap trash: [
    "~/Library/Application Support/com.aa1labs.disklyzer",
    "~/Library/Caches/com.aa1labs.disklyzer",
    "~/Library/HTTPStorages/com.aa1labs.disklyzer",
    "~/Library/Preferences/com.aa1labs.disklyzer.plist",
    "~/Library/Saved Application State/com.aa1labs.disklyzer.savedState",
  ]
end
