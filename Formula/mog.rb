class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.7.2/mog-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "e9533993f4a50b3a6cca3905169e99d41fb4a952728caa137405e86043cd0aae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.7.2/mog-v0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e7883dcabb153b2bf91d0948935ea78ae4a6d5f66284ea68c08604b92f253c7"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.7.2/mog-v0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e5281c9b59c135ca90091f28560958b6899216b51ef78914072c9d2d501d07a"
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
