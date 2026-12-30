class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.48"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.48/aarch64-unknown-linux-gnu/cruma"
      sha256 "1e11d18ef0525a2db15a173091f75898f9161adc5b5d128f2d83594a12aa0168"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.48/x86_64-unknown-linux-gnu/cruma"
      sha256 "24846ffa7bfc4e19b8200c59e18ef76e22f039f3608cfdc91b58766f0a6eebd4"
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
