cask "neonfocus" do
  version "0.1.0"
  sha256 "1c6e2620327efb06d6a6f94cefcef71c37ee0555c04586d83d28ef1414300f07"

  url "https://github.com/pulikkalgokul/NeonFocus/releases/download/v#{version}/NeonFocus-#{version}.zip"
  name "NeonFocus"
  desc "Neon halo overlay around the focused terminal window"
  homepage "https://github.com/pulikkalgokul/NeonFocus"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "NeonFocus.app"

  zap trash: [
    "~/Library/Preferences/com.gokul.NeonFocus.plist",
  ]

  caveats <<~EOS
    NeonFocus needs Accessibility permission to detect the focused
    terminal window. On first launch, grant it in:

      System Settings → Privacy & Security → Accessibility

    Then re-launch NeonFocus from /Applications.
  EOS
end
