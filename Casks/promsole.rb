cask "promsole" do
  version "0.1.6"
  sha256 "c7f733a4695d00d9d9e94675f4f2aa5ddad46ad542c907126d7fac93f5faaa39"

  url "https://github.com/roydev-dw/Promsole/releases/download/v#{version}/Promsole-#{version}-macos.zip"
  name "Promsole"
  desc "Terminal moderna inspirada en Warp con estilo Neovim"
  homepage "https://github.com/roydev-dw/Promsole"

  depends_on macos: :big_sur

  app "Promsole.app"

  # La app se firma de forma ad-hoc: no hay certificado de Apple, así que
  # quitamos la cuarentena para que macOS no bloquee el primer arranque.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Promsole.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Promsole",
    "~/Library/Application Support/Terminal Studio",
  ]
end
