class CrumaPreview < Formula
  desc "Cruma tunnel agent (preview)"
  homepage "https://cruma.io"
  version "1.0.43"

  on_linux do
    on_arm do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.43/aarch64-unknown-linux-gnu/cruma"
      sha256 "263aa4756829af330cb71131494cc9943314ba0b2de2e54918afe2a55c3f8682"
    end
    on_intel do
      url "https://files.cruma.io/files/tunnel-agent/v1.0.43/x86_64-unknown-linux-gnu/cruma"
      sha256 "c652a46ba6ef2fc387b1fea60c0f70818546eb63beb442bf3ccb47192415109f"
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
