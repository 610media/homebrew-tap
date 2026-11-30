cask "cuepacer-overlay" do
  version "0.1.0"
  sha256 "14f6d95f4b238ca488add2973f5b5f38c75f42d9ee6110948a17286eb1356f05"

  url "https://github.com/610media/cuepacer-releases/releases/download/v0.1.0/CuePacer.Overlay_0.1.0_universal.dmg",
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
