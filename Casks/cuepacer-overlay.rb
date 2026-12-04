cask "cuepacer-overlay" do
  version "0.2.0"
  sha256 "843f579f78e5916de0c64e2250b6364d1cef5e4a00e18a04cc763c55052f6fe9"

  url "https://github.com/610media/cuepacer-releases/releases/download/v0.2.0/CuePacer.Overlay_0.2.0_universal.dmg",
      verified: "github.com/610media/cuepacer-releases/"
  name "CuePacer Overlay"
  desc "Transparent, always-on-top CuePacer stage timer for presentations"
  homepage "https://cuepacer.com/"

  app "CuePacer Overlay.app"

  # The app isn't notarized: clear the quarantine flag so Gatekeeper
  # doesn't block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/CuePacer Overlay.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.cuepacer.overlay",
    "~/Library/Caches/com.cuepacer.overlay",
    "~/Library/WebKit/com.cuepacer.overlay",
  ]
end
