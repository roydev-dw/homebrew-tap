cask "promsole" do
  version "0.1.15"
  sha256 "3da32c7dc20dd45f92b531e5ac2a24a5fea9bd23b147354d7386b3e1535cc6fe"

  url "https://github.com/roydev-dw/promsole-releases/releases/download/v#{version}/Promsole-#{version}-macos.zip"
  name "Promsole"
  desc "Terminal moderna inspirada en Warp con estilo Neovim"
  homepage "https://github.com/roydev-dw/promsole-releases"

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
