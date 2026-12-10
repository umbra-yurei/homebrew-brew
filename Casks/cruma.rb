cask "cruma" do
  version "1.0.31"
  sha256 "43a02cd289d08bd7ce149f99f3e9bfcf816cf2835ac663bd8d01ee9d165a3914"

  url "https://files.cruma.io/files/tunnel-agent/v#{version}/aarch64-apple-darwin/cruma.dmg"
  name "Cruma"
  desc "Tunnel agent"
  homepage "https://cruma.io/"

  livecheck do
    url "https://files.cruma.io/files/tunnel-agent/stable.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64

  app "Cruma.app"
  # Symlinks the binary into $(brew --prefix)/bin so `cruma` works in the terminal
  binary "#{appdir}/Cruma.app/Contents/MacOS/cruma"
end
