cask "paco" do
  version "1.1.3,20"
  sha256 "5662693551004f2de50da420d94d21856d23a18774291d345602105aba21b45f"

  url "https://paco-assets.kiok.jp/releases/Paco-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Paco"
  desc "Clipboard manager with searchable history and snippets"
  homepage "https://paco.tools/"

  livecheck do
    url "https://paco-assets.kiok.jp/appcast.xml"
    strategy :sparkle do |item|
      "#{item.short_version},#{item.version}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Paco.app"

  uninstall quit: "jp.kiok.paco"
end
