class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.11.1/mog-v0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "1041d939f9b507d2cd691d02d70c5c1ac37570066049ad0226f5e43854488267"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.11.1/mog-v0.11.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2043e105630f3cf5a7f3b9ee328668ef25f4b842caedc76e3d41d8270ac252c"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.11.1/mog-v0.11.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8b8951e2be51c34f3c597863fcff8faa6c3197b793bd4f69a2508446b9c49a0"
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
