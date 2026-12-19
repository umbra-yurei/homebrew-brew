class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.33"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.33/aarch64-unknown-linux-gnu/cruma"
      sha256 "868e9444ccf2b0f81d7de0231fc821b483aaab63cad8b6cf7fd6d868a5d94de7"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.33/x86_64-unknown-linux-gnu/cruma"
      sha256 "041b1e6e3fe69706820c46a1b46e9d8e927b3bc1c82e6b1b767d67126f647489"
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
