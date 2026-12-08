class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.30"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.30/aarch64-unknown-linux-gnu/cruma"
      sha256 "81320cc50f8cf9c77e4831d174315db800d8947b40aba1c749d636288ce0a0e5"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.30/x86_64-unknown-linux-gnu/cruma"
      sha256 "c8e138b4c282ace9abd1196469d56faa6cb7c53b1cb7d5ea01c3fd3922cbf0a5"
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
