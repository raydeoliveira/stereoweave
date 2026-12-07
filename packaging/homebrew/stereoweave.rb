class Stereoweave < Formula
  desc "Convert MV-HEVC spatial video to side-by-side 3D and inspect EDID"
  homepage "https://github.com/raydeoliveira/stereoweave"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.1/stereoweave-0.2.1-macos-arm64.tar.gz"
    sha256 "aa55baa68c32cf49832a0b3511f8ff6c13a881aa71fcee1012c15fa7a94de08f"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.1/stereoweave-0.2.1-linux-x86_64.tar.gz"
    sha256 "46a3fb6ebeb02743adcb66b783940ef68338d7671d438053535b06a090350b6d"
  end

  def install
    bin.install "stereoweave"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "stereoweave 0.2.1", shell_output("#{bin}/stereoweave --version")
    describe_json = shell_output("#{bin}/stereoweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "XREAL Air/One", shell_output("#{bin}/stereoweave edid inspect --fixture xreal-ar-glasses")
  end
end
