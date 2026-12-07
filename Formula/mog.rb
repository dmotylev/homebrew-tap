class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.2/mog-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "57ca48816a793e16ea872139d4454f73b21485b8309d036c38b478f6390242ff"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.2/mog-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "c89cb32a8832af91f033d60d74ed452df59d18c4064814698ca1baf668d15a8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.2/mog-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8e2f80930ed8ff513637dd82368ef3d3bab97350b1f2ca856d1eb3f399c34e7"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.2/mog-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85dcba414f56febbb4600997ee960ea332e64187170532cf7ef992b311ce0711"
    end
  end

  def install
    bin.install "mog"
  end

  test do
    (testpath/"t.md").write "# Hello\n\nfrom mog\n"
    assert_match "from mog", shell_output("#{bin}/mog --dump 40 t.md")
  end
end
