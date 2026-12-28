class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.41"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.41/aarch64-unknown-linux-gnu/cruma"
      sha256 "25728f0343e79bd9615cfb4b997c1cd109e27e01a4babe150a12548ebf642240"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.41/x86_64-unknown-linux-gnu/cruma"
      sha256 "5b9b6313765184069fe53998622c0908d55240e588cf471775a040a51dd04564"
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
