class Mog < Formula
  desc "Markdown pager with picture headings and diagrams, for Rex panes and AI agents"
  homepage "https://github.com/dmotylev/mog"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.7/mog-v0.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "0fe83b080a66d09140f6ee58be0e35f05571d63e83e2918871e50567c8314ef9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.7/mog-v0.3.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25098dabab719b6e7e550fd92d0f097f43f5cea66bde26b3598a660ec37a6d87"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.7/mog-v0.3.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cecdf741de3cc2266d508d6a4fa788f9cd618199f2c6024c97fb342c997524cc"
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
