cask "saywind" do
  version "1.3.6"
  sha256 "0946ebbd541eab60e1b4bc8842a481dfabfb0d8d3b5d70f7f29e93f48125dc68"

  url "https://saywind.com/download/updates/Saywind-#{version}.dmg"
  name "Saywind"
  desc "Private, on-device speech-to-text dictation"
  homepage "https://saywind.com/"

  livecheck do
    url "https://peiserapcar.com/saywind/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Saywind.app"

  uninstall quit: "com.peiserapcar.saywind"

  zap trash: [
    "~/Library/Application Support/Saywind",
    "~/Library/Caches/com.peiserapcar.saywind",
    "~/Library/HTTPStorages/com.peiserapcar.saywind",
    "~/Library/Preferences/com.peiserapcar.saywind.plist",
  ]
end
