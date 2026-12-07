cask "cruma" do
  version "1.0.29"
  sha256 "4ace1a26aacf038bca346ca3b3ab151eb0d4330717e9127f3dfb47384b60f61d"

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
