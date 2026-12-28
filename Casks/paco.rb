cask "paco" do
  version "1.1.5,22"
  sha256 "95e30e16cf50913c7fc71e3982ea723dafdc689af835cf2df2ea69c40bbcd126"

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
