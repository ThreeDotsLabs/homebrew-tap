cask "bento" do
  version "0.2.5"
  sha256 "12e21cb2d37ece8d90ca5f070d840b7292a1226cc58b2bab17dacf188eda6db0"

  url "https://bento.threedots.tech/dl/v#{version}/Bento-#{version}-arm64.zip"
  name "Bento"
  desc "Run coding agents side by side"
  homepage "https://bento.threedots.tech"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Bento.app"
  binary "#{appdir}/Bento.app/Contents/MacOS/bento"

  # No auto_updates: bento's Update button runs brew upgrade, which
  # skips casks that say they update themselves.

  zap trash: "~/Library/Logs/bento"

  caveats <<~EOS
    The Private VM sandbox needs Lima: brew install lima
  EOS
end
