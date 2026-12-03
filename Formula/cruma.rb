class Cruma < Formula
  desc "Cruma tunnel agent"
  homepage "https://cruma.io"
  version "1.0.26"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.26/aarch64-unknown-linux-gnu/cruma"
      sha256 "96dec8048c7af208dca9087c8fff0eed502f33cce7744be5b2e566780a526cab"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.26/x86_64-unknown-linux-gnu/cruma"
      sha256 "bbec5bd511610a7adb65956ec7fac0f3676d3165cc40fd126952b286b289131d"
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
