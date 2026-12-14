class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.32"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.32/aarch64-unknown-linux-gnu/cruma"
      sha256 "8fda6bfe8c332928d0e6012ce58d22acc3ef8378d9d2c45b9a6fb7bb4bcc54d3"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.32/x86_64-unknown-linux-gnu/cruma"
      sha256 "2a281e27833702f2b9b96e8cb615a3afd7b95bdd0a65ab69bd36daf9f560c2b7"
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
