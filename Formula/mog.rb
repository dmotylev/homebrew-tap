class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.9.0/mog-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "4f65d5d16fe61fee8bf29e525cb3b90d8e440f41937697781b25054ce7d04db0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.9.0/mog-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eae966cfb4b96224cb6a7235de01d37190eeb61a430a5fc6ea6677e600a35466"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.9.0/mog-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c001fe46de29e9613137f5eeb65ac7d9cca1cb482a8bbc8b2d980cc356766777"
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
