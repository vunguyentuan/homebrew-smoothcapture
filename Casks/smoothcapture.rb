cask "smoothcapture" do
  version "1.2.38"
  sha256 "bc55fcc3eea0b2593ff3181f926b06e6a8660254282ec266b488fe8febf6f633"

  url "https://download.smoothcapture.app/SmoothCapture-1.2.38.dmg"
  name "SmoothCapture"
  desc "Professional screen recording and video editing"
  homepage "https://smoothcapture.app/"

  livecheck do
    url "https://download.smoothcapture.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "SmoothCapture.app"

  uninstall quit: "com.vu.SmoothCapture"
end
