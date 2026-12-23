class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.37"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.37/aarch64-unknown-linux-gnu/cruma"
      sha256 "b0ab6e13b4c56f0b92684ba8fb2b3c2c62345d78cbd20d551d8f40e52ac737d1"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.37/x86_64-unknown-linux-gnu/cruma"
      sha256 "1cb94f7f54f231bc16f9c44c81c7f1a263e66460b3f9bf5b38068e1fce6dc0cb"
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
