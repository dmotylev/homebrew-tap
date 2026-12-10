class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.10.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.3/mog-v0.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "22cd2a6603f61a2b91254d39b49dda9ddf9e244b1b28da731a66bb111f6e7bc1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.3/mog-v0.10.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "001715cd90b5aaa58d12ce10ae6d7ba78c921569aa4e6fcef2f5476fdc84acd0"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.3/mog-v0.10.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0f413cdafd23382312755c5288e608f590a6fbb3a03e799daf76b74d5432eaf"
    end
  end

  def install
    bin.install "mog"
    # Its release signature, which mog checks before restarting
    # as a new version on its own.
    pkgshare.install "mog.minisig2"
  end

  test do
    (testpath/"t.md").write "# Hello\n\nfrom mog\n"
    assert_match "from mog", shell_output("#{bin}/mog --dump 40 t.md")
  end
end
