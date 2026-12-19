cask "void-rift" do
  version "0.2.12"
  sha256 "a89de5eb5afdbb393ac9cb67ad5d6cb1faf02807e7379601534e6bce6c41ad87"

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
