cask "promsole" do
  version "0.1.2"
  sha256 "e7dbf425bb5cb73181a4c63a77826eb8599ebd85424db2c86d57f50a0b2f1edb"

  url "https://github.com/roydev-dw/Promsole/releases/download/v#{version}/Promsole-#{version}-macos.zip"
  name "Promsole"
  desc "Terminal moderna inspirada en Warp con estilo Neovim"
  homepage "https://github.com/roydev-dw/Promsole"

  depends_on macos: ">= :big_sur"

  app "Promsole.app"

  # La app se firma de forma ad-hoc: no hay certificado de Apple, así que
  # quitamos la cuarentena para que macOS no bloquee el primer arranque.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Promsole.app"]
  end

  zap trash: [
    "~/Library/Application Support/Promsole",
    "~/Library/Application Support/Terminal Studio",
  ]
end
