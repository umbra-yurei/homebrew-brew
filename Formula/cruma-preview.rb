class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.31"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.31/aarch64-unknown-linux-gnu/cruma"
      sha256 "29c666b255212e7e74beefb6c97acd2de4de48d292cda39226fe2615e30095f4"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.31/x86_64-unknown-linux-gnu/cruma"
      sha256 "40766ccc25e7bc5f1e20d302f4972a8f0de65bc53a0c45606b97495f784e4ae9"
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
