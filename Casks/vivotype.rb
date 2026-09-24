cask "vivotype" do
  version "0.3.0"
  sha256 "9745171c2f5f0a5a1683114e4e91c26de0c394ad3a26ae8ec70178798aa27833"

  url "https://github.com/kalpitt/VivoType/releases/download/v#{version}/VivoType-v#{version}.zip"
  name "VivoType"
  desc "Fully local, privacy-first macOS dictation app"
  homepage "https://github.com/kalpitt/VivoType"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "VivoType.app"

  zap trash: [
    "~/Library/Application Support/VivoType",
    "~/Library/Preferences/com.vivotype.app.plist",
  ]
end
