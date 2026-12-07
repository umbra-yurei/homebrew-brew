class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.29"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.29/aarch64-unknown-linux-gnu/cruma"
      sha256 "fad5099176f2c678aa1d617258083590f4e9d8fa82688976912095a6c0881ae8"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.29/x86_64-unknown-linux-gnu/cruma"
      sha256 "ac7db687ad4214e04db83a614bfc9ead67478de515610c7fed4f3db5a4fa5a93"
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
