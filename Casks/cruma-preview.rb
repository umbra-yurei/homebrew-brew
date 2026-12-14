cask "cruma-preview" do
  version "1.0.32"
  sha256 "46f7f70d82e69a80fd192ca90cbb3fa2a4498fd49aed312c1af64a5e5c2bb055"

  url "https://files.cruma.io/files/tunnel-agent/v#{version}/aarch64-apple-darwin/cruma-preview.dmg"
  name "Cruma Preview"
  desc "Tunnel agent (preview)"
  homepage "https://cruma.io/"

  livecheck do
    url "https://files.cruma.io/files/tunnel-agent/preview.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64

  app "Cruma Preview.app"
  # Symlinks the binary into $(brew --prefix)/bin so `cruma-preview` works in the terminal
  binary "#{appdir}/Cruma Preview.app/Contents/MacOS/cruma", target: "cruma-preview"
end
