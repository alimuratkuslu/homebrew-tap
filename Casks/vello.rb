cask "vello" do
  version "0.2.1"
  sha256 "e12994663ef4a914c21bf339b96c5ad0cf5c68682668a94e81f9790ee9e0c1fd"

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
