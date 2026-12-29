cask "cruma-preview" do
  version "1.0.43"
  sha256 "3fd5fb158d8fd4cb6a5b855af5b637a195b90d9d631b6a7075d70abc9df4d89d"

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
