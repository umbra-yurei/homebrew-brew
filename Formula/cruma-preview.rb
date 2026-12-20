class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.34"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.34/aarch64-unknown-linux-gnu/cruma"
      sha256 "cbe0c3cb23fa92481782f1f3a37f7965dc15aca88516f797d59bc8cb8fde445d"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.34/x86_64-unknown-linux-gnu/cruma"
      sha256 "04de5fbaf8a7fea88e3e31a83b63fa3a71500abc679faece3f5b48ef7594dc1e"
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
