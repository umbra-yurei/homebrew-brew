class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.28"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.28/aarch64-unknown-linux-gnu/cruma"
      sha256 "ef78482ee0acae83bdeec819d87a0c44eff76b3bb20225f3019673b376dc840c"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.28/x86_64-unknown-linux-gnu/cruma"
      sha256 "141022a33ef6fd02288773d49e55db1e365e1a68e806a3f12ae22aae7fb853ea"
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
