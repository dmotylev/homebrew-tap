class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.4/mog-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "4f1e7aac99673ab15eda1789b94e58a7eb7cd9af44ae1b57ee334a5f2ea89437"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.4/mog-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "9b82316383d9af5f6061464357181138643ef2091a271c2bab97b12cfa23f4ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.4/mog-v0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f068b2a8496d6b862561d585b5476efba3ca7657383485afddd6bdf2d05c9b4d"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.4/mog-v0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abd1750f4c55298cbd9e917a895d47e26b954ee0c4a4bd346413dc82665ccfc0"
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
