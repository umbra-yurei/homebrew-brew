class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.27"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.27/aarch64-unknown-linux-gnu/cruma"
      sha256 "f0f616ab72285823e882a3e1d267e9bf12a758e729b934ddf0eeaac2cebc7cff"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.27/x86_64-unknown-linux-gnu/cruma"
      sha256 "22731e6656896b66841a203447fa29d152258cb708a0ef71b2241ba714f9bf09"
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
