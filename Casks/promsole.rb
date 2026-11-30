cask "promsole" do
  version "0.1.0"
  sha256 "464287085ee19230ec99bbf8da93df7676bfe636e20e7d2c371420ee267f40e9"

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
