# frozen_string_literal: true

cask "dashyear" do
  version "1.4.0"
  sha256 "4ac9f938d8d42e36a201f70b3c1e7b09e67570e24185fb7f2c08ff469cb610fc"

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
    "~/Library/Application Support/ai.powerbeat.dashyear",
    "~/Library/Caches/ai.powerbeat.dashyear",
    "~/Library/HTTPStorages/ai.powerbeat.dashyear",
    "~/Library/Preferences/ai.powerbeat.dashyear.plist",
    "~/Library/Saved Application State/ai.powerbeat.dashyear.savedState",
    "~/Library/WebKit/ai.powerbeat.dashyear",
  ]
end
