cask "saywind" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://saywind.com/download/updates/Saywind-#{version}.dmg"
  name "Saywind"
  desc "Private, on-device speech-to-text dictation"
  homepage "https://saywind.com/"

  livecheck do
    url "https://peiserapcar.com/saywind/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Saywind.app"

  uninstall quit: "com.peiserapcar.saywind"

  zap trash: [
    "~/Library/Application Support/Saywind",
    "~/Library/Caches/com.peiserapcar.saywind",
    "~/Library/HTTPStorages/com.peiserapcar.saywind",
    "~/Library/Preferences/com.peiserapcar.saywind.plist",
  ]
end
