cask "cuepacer-overlay" do
  version "0.3.0"
  sha256 "796c644b32c3c8fe2dab7077328aeeef1258e96fcb7ac783f2413777fa933174"

  url "https://github.com/610media/cuepacer-releases/releases/download/v0.3.0/CuePacer-Overlay_0.3.0_universal.dmg",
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
