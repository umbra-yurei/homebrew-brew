class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.40"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.40/aarch64-unknown-linux-gnu/cruma"
      sha256 "06f626caf6524ca7730e39ec0385a46b69c624c3c95c801deb760a0d1c8f011d"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.40/x86_64-unknown-linux-gnu/cruma"
      sha256 "af1e44fa1d3356a82d5e5a3f6e6858c90a20b92df2e716c13fa38f3754744840"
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
