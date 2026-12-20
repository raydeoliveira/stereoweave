class Stereoweave < Formula
  desc "Convert MV-HEVC spatial video to side-by-side 3D and inspect EDID"
  homepage "https://github.com/raydeoliveira/stereoweave"
  version "0.2.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.3/stereoweave-0.2.3-macos-arm64.tar.gz"
    sha256 "2ace3d2e2b2f37454596f6df9d983999d9dce998325e1be53af346075b6f11b8"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.3/stereoweave-0.2.3-linux-x86_64.tar.gz"
    sha256 "a59f829cd2eefff588c568734f4cd461a067c0d093ceca2cc6bbd62e43394c42"
  end

  def install
    bin.install "stereoweave"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
    doc.install "examples" if Dir.exist?("examples")
  end

  test do
    assert_match "stereoweave 0.2.3", shell_output("#{bin}/stereoweave --version")
    describe_json = shell_output("#{bin}/stereoweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "XREAL Air/One", shell_output("#{bin}/stereoweave edid inspect --fixture xreal-ar-glasses")
  end
end
