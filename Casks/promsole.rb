cask "promsole" do
  version "0.1.9"
  sha256 "722b1be575888d22443f1ff49043ab2ad8c62a9c1525a74545930d4f016601b0"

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
