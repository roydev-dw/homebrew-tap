cask "promsole" do
  version "0.1.23"
  sha256 "76c12930e1146327933857fa1a45179de97a9887455fff29165c55fea10210c3"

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
