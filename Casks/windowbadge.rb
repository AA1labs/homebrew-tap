cask "windowbadge" do
  version "1.3.0"
  sha256 "80051ef8622cdae0b591b236988f393bd2b7692804d353feb28b044a604ae8d1"

  url "https://github.com/AA1labs/WindowBadge/releases/download/v#{version}/WindowBadge-#{version}.dmg"
  name "WindowBadge"
  desc "Colours, logos and floating badges for VS Code and Cursor windows"
  homepage "https://github.com/AA1labs/WindowBadge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "WindowBadge.app"

  # The app's own data is left out on purpose: it is needed to restore branded projects.
  zap trash: "~/Library/Preferences/com.aa1labs.WindowBadge.plist"

  caveats <<~EOS
    WindowBadge needs Accessibility access: System Settings > Privacy & Security > Accessibility.

    Before uninstalling, use "Remove branding" on your projects to restore their settings.
    The app's data stays in ~/Library/Application Support/WindowBadge.
  EOS
end
