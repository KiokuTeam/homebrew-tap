cask "paco" do
  version "1.1.4,21"
  sha256 "5a7b24f4180403f7573e6f428c593b7fff7509321b2b65c78457c64c834c031e"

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
