cask "promsole" do
  version "0.1.1"
  sha256 "5b53748925894884ebf5541b579c51ab022c233b2816aa89ab0c49025cfed27c"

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
