class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.38"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.38/aarch64-unknown-linux-gnu/cruma"
      sha256 "db586927d1a1f2257f3e89725a631e863930be2299887a3466aa3ee3048e7f66"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.38/x86_64-unknown-linux-gnu/cruma"
      sha256 "21c7d823c83176f865455fe4c2458fcbe8eb7df3200461c1f2a19f906ffbeed3"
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
