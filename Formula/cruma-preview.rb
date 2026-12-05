class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.27"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.27/aarch64-unknown-linux-gnu/cruma"
      sha256 "34b284926688e1f582182182ee61eae44602a5f63c3e431cda9eae1af085308d"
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
