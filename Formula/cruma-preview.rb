class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.39"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.39/aarch64-unknown-linux-gnu/cruma"
      sha256 "b53c5e002c2cfd9bb4b23df25ef123c39b71678d20de3d3ed80c4939e3687cc8"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.39/x86_64-unknown-linux-gnu/cruma"
      sha256 "95d0758120f1bb6ed246915ea67d2db7fd44fb77fab0660bbe095c72553b294b"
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
