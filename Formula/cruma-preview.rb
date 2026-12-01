class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.24"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.24/aarch64-unknown-linux-gnu/cruma"
      sha256 "db971708a36233fd2bbacd1c186e8c4dad2c4f552aca39ceb0e3c10ab4b10386"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.24/x86_64-unknown-linux-gnu/cruma"
      sha256 "072345032c2ce24955a32f0d8d7dc1550e2800b72e62b0cd3cc15334623c1b0e"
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
