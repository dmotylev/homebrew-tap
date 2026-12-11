class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.12.0/mog-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "5cb06179abacd979eb0e49dbc465cd70aa71459f2ddfbed8bdb43c2fae00493e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.12.0/mog-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55e1c7bb4969f79e08bcea05f504f634885f85c78e238e6634894d868f9fca47"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.12.0/mog-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6576dce1a86f46eadbae06449493d36405fdf7cd87b289d90ea38dcfaa906bd8"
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
