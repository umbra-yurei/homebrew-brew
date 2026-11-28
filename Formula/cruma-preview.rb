class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.23"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.23/aarch64-unknown-linux-gnu/cruma"
      sha256 "8df42fa786cf5b378464289f22cab96e889f0117f6237646973deeabe8bc48ec"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.23/x86_64-unknown-linux-gnu/cruma"
      sha256 "6744474c75e6be7a696d07e0fa2cf4b09d6493cafbeeb22ed3c061146a61cbbc"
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
