class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.25"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.25/aarch64-unknown-linux-gnu/cruma"
      sha256 "83bbb0358ae3f91fe7cf6587ed90db1659c05a6c72692f1ad31ee575cb3c54a0"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.25/x86_64-unknown-linux-gnu/cruma"
      sha256 "3bd567dec1d45c7212267bc39ce26fcecf023d2cd899ff95a4f7bd33e8e0d414"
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
