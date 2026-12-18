cask "paco" do
  version "1.0.5,16"
  sha256 "061a8e3ed5f7d0ca57ae472a512de7e4da82722980f8bf1881e5f15aa6fae62d"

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
