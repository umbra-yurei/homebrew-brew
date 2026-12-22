cask "cruma" do
  version "1.0.36"
  sha256 "64fe7eb9196c2868f8067ccc01a339448ef8b2023ef6133f180b13cd280e010a"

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
