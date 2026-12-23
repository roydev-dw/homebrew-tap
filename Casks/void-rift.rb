cask "void-rift" do
  version "0.2.14"
  sha256 "fa9a35ea3959db1b428e6a55fef7379c64d8f6668e6af9162b3c8fd20c8172f9"

  url "https://github.com/roydev-dw/void-rift-releases/releases/download/v#{version}/Void-#{version}-macos.zip"
  name "Void"
  desc "Terminal de bloques simple para el día a día, inspirada en Warp"
  homepage "https://github.com/roydev-dw/void-rift-releases"

  depends_on macos: :big_sur

  app "Void.app"

  # La app se firma de forma ad-hoc: no hay certificado de Apple, así que
  # quitamos la cuarentena para que macOS no bloquee el primer arranque.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Void.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Void",
    "~/Library/Application Support/Promsole",
    "~/Library/Application Support/Terminal Studio",
  ]
end
