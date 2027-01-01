class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.50"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.50/aarch64-unknown-linux-gnu/cruma"
      sha256 "53fedf1573041198dc7c8866eece093e978e73e051f8cf18bece875a1601fdb8"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.50/x86_64-unknown-linux-gnu/cruma"
      sha256 "4e9685f7bb4cd61c9fc2ea86e1dc066860185f1f5895320d97e365246a7e5da6"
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
