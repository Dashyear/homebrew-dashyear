# frozen_string_literal: true

cask "dashyear" do
  version "1.5.0"
  sha256 "1ce1ddf436ce3ed7600c22798b0d1ecc30fbe60a76aeae72f452d5d34c450de1"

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
