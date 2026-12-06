class Stereoweave < Formula
  desc "Convert MV-HEVC spatial video to side-by-side 3D and inspect EDID"
  homepage "https://github.com/raydeoliveira/stereoweave"
  version "0.2.0"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sonoma

  url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.0/stereoweave-0.2.0-macos-arm64.tar.gz"
  sha256 "cd7ac94925ad6a5d59b5933031d1916c3615719f5780384426378c6d05225a91"

  def install
    bin.install "stereoweave"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "stereoweave 0.2.0", shell_output("#{bin}/stereoweave --version")
    describe_json = shell_output("#{bin}/stereoweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "XREAL Air/One", shell_output("#{bin}/stereoweave edid inspect --fixture xreal-ar-glasses")
  end
end
