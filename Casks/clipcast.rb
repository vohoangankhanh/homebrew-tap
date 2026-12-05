cask "clipcast" do
  version "1.0.0"
  sha256 "3fa88ffa9a9f504bcc25b391d61d865da08d670d5e25e1d02f2b3e01efbb101b"

  url "https://github.com/vohoangankhanh/ClipCast/releases/download/v#{version}/ClipCast-#{version}-universal.zip"
  name "ClipCast"
  desc "Raycast & macOS 26-27 style clipboard history picker (Cmd+Space -> Cmd+4)"
  homepage "https://github.com/vohoangankhanh/ClipCast"

  depends_on macos: ">= :monterey"

  app "ClipCast.app"

  zap trash: [
    "~/Library/Application Support/ClipCast",
    "~/Library/Preferences/com.local.ClipCast.plist",
    "~/Library/LaunchAgents/com.local.ClipCast.plist",
  ]

  caveats <<~EOS
    If ClipCast is not Apple-notarized, run:
      xattr -cr /Applications/ClipCast.app
    Then grant Accessibility permission in:
      System Settings / System Preferences -> Privacy & Security -> Accessibility
  EOS
end
