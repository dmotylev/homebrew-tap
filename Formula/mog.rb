class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.9.1/mog-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "e7d4927feebe082aa47b5c7f14c295230eefe60a7e602dcffc1f048d06f22f20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.9.1/mog-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2c120c3ecec4fc224e77fef7e18d309257b41f828fcbc8fb4352e5eca197312"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.9.1/mog-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf13c5c505e0d7c060ff6445760979004685877a4bdabd188f8de024cd5ee52e"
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
