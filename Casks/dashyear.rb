# frozen_string_literal: true

cask "dashyear" do
  version "2.0.0"
  sha256 "173206c7a1f9abc32c4a0ae73317d0a1835907d54196df2c46dac336f38f0bc0"

  url "https://github.com/Dashyear/Dashyear-Releases/releases/download/#{version}/Dashyear_#{version}_universal.dmg"
  name "Dashyear"
  desc "Review Tesla dashcam and Sentry footage on a map"
  homepage "https://github.com/Dashyear/Dashyear-Releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Dashyear.app"

  zap trash: [
    "~/Library/Application Support/com.zaai.dashyear",
    "~/Library/Caches/com.zaai.dashyear",
    "~/Library/HTTPStorages/com.zaai.dashyear",
    "~/Library/Preferences/com.zaai.dashyear.plist",
    "~/Library/Saved Application State/com.zaai.dashyear.savedState",
    "~/Library/WebKit/com.zaai.dashyear",
  ]
end
