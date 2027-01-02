class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.51"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.51/aarch64-unknown-linux-gnu/cruma"
      sha256 "452dfb3d12a6872a70535abce4f773f6d1ef50a7e0b0aa5488f6b324cc21cedb"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.51/x86_64-unknown-linux-gnu/cruma"
      sha256 "c8390a0496a0fa8d63520029fa045c442a31b2aa9a364d042302998ca67640fc"
    end
  end

  def install
    bin.install "cruma" => "cruma-preview"
  end

  def post_install
    system "/bin/chmod", "755", bin/"cruma-preview"
  end

  test do
    assert_match "cruma", shell_output("#{bin}/cruma-preview --version")
  end
end
