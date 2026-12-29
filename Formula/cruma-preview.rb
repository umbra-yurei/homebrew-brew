class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.45"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.45/aarch64-unknown-linux-gnu/cruma"
      sha256 "f54e6717fe9ad3a644ed330252d16c460f7609601841786355f851d24125582c"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.45/x86_64-unknown-linux-gnu/cruma"
      sha256 "81c49d0668adc288bd6e10ef82d0975a73d6931ddde4a6d50e21719affd35891"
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
