cask "bento" do
  version "0.2.4"
  sha256 "bcce6e79fb7de6fdd9a7a2889af2774efeb43f3165dc35b0540bddb7fdd5ff86"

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
