class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.44"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.44/aarch64-unknown-linux-gnu/cruma"
      sha256 "1fc9b725be46b67f933ead8bcb95b1413187cc36f0e9ea67923e31ededd0e686"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.44/x86_64-unknown-linux-gnu/cruma"
      sha256 "9ad508f7aaa7c8c907f0f370e97b7088d1c76f3d3fc982f02b2f32e67478121c"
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
