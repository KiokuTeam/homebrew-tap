cask "paco" do
  version "1.1.2,19"
  sha256 "72088ad86c7fdce5a26396b1235faf935efc1c4a17efbc94f08093d82c822df4"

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
