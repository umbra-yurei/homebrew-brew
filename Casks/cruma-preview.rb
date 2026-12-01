cask "cruma-preview" do
  version "1.0.24"
  sha256 "9905a8a3f1b96a635e40f6d776f8d353be853773bc31d6e39d8430ea8b46b8ca"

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
