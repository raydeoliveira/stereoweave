class Stereoweave < Formula
  desc "Convert MV-HEVC spatial video to side-by-side 3D and inspect EDID"
  homepage "https://github.com/raydeoliveira/stereoweave"
  version "0.2.2"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.2/stereoweave-0.2.2-macos-arm64.tar.gz"
    sha256 "be173cf2d16f5c8666456db798bb0162837d16d89ecb86b268f610a81338f42e"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.2/stereoweave-0.2.2-linux-x86_64.tar.gz"
    sha256 "97fa39c032153296773cfc6ffb2c72ef5d554eea1dbb09cc2f51f1abdbaa9d2d"
  end

  def install
    bin.install "stereoweave"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "stereoweave 0.2.2", shell_output("#{bin}/stereoweave --version")
    describe_json = shell_output("#{bin}/stereoweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "XREAL Air/One", shell_output("#{bin}/stereoweave edid inspect --fixture xreal-ar-glasses")
  end
end
