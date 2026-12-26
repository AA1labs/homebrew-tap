cask "disklyzer" do
  version "0.9.2"
  sha256 "4fde9e4536911d22c22ec81a151a4ef3a817fb0dc1163fbc8547e9254dac0b46"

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
