# frozen_string_literal: true

cask "dashyear" do
  version "1.6.0"
  sha256 "0067160c9aace70e423cf4f730a17ff9edbc7ff6b4e9aba544e5c228d347f9c0"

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
