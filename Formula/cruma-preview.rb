class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.49"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.49/aarch64-unknown-linux-gnu/cruma"
      sha256 "2aae7f45feb98f5ec870b043f0dad9cfb8b781240ddcbd24c7177a3894800351"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.49/x86_64-unknown-linux-gnu/cruma"
      sha256 "f0b0676aa892b0a5beeb34a233ef063e14f7fe35a6dcdb81db88232eb1a59d4b"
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
