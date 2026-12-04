cask "cuepacer-overlay" do
  version "0.2.0"
  sha256 "6754db3fccc772ca9b10a9194dd399cbb064bcddeb2b1ec7486c3150e836130f"

  url "https://github.com/610media/cuepacer-releases/releases/download/v0.2.0/CuePacer-Overlay_0.2.0_universal.dmg",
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
