class Cruma < Formula
  desc "Cruma tunnel agent"
  homepage "https://cruma.io"
  version "1.0.36"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.36/aarch64-unknown-linux-gnu/cruma"
      sha256 "25ba9ddda259516f3d14c000345298767cb6afbe2d154637ebeb46917d7defad"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.36/x86_64-unknown-linux-gnu/cruma"
      sha256 "226a4fba143048bb1a2c0fd45448f8215956f0687b2cb9ee7e61da86cb94245c"
    end
  end

  def install
    bin.install "cruma"
  end

  def post_install
    system "/bin/chmod", "755", bin/"cruma"
  end

  test do
    assert_match "cruma", shell_output("#{bin}/cruma --version")
  end
end
