cask "barveil" do
  version "0.1.0"
  sha256 "b6d576a3365b46ec547bb3ce3cb1bf1198dd3ace2cb5390b457296eb1db7a3b1"

  url "https://github.com/eeachen4/Barveil/releases/download/v#{version}/Barveil-#{version}-universal.dmg"
  name "Barveil"
  desc "Native macOS menu bar icon manager with floating bar preview and proxy icons"
  homepage "https://github.com/eeachen4/Barveil"

  depends_on macos: ">= :sonoma"

  app "Barveil.app"

  caveats <<~EOS
    Barveil is currently self-signed for open-source distribution.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/Barveil.app
  EOS

  zap trash: [
    "~/Library/Application Support/Barveil",
    "~/Library/Preferences/com.barveil.app.plist",
  ]
end
