cask "saywind" do
  version "1.3.5"
  sha256 "9e9fbc4e933d148a16a3b7461d4a52b481053c7a2306c1366188fd5836fde3a4"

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
