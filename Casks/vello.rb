cask "vello" do
  version "0.2.0"
  sha256 "6492473c92b2dc994385fbdb097dd67f2d0938eaabe1fb5a9fcc7a6cbf9d9161"

  url "https://github.com/alimuratkuslu/vello/releases/download/v#{version}/Vello-#{version}.dmg"
  name "Vello"
  desc "Free, private, on-device dictation"
  homepage "https://github.com/alimuratkuslu/vello"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Vello.app"

  zap trash: [
    "~/Library/Application Support/Vello",
    "~/Library/Caches/com.alimuratkuslu.vello",
    "~/Library/HTTPStorages/com.alimuratkuslu.vello",
    "~/Library/Preferences/com.alimuratkuslu.vello.plist",
  ]
end
