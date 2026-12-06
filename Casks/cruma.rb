cask "cruma" do
  version "1.0.28"
  sha256 "8bc825e8d4a4d77493cb8d08bc76d62174abab184783bdc6eb5f94eb5206b556"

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
