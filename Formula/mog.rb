class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.1/mog-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "f5cd412046cc382ac7300d5c27ecf560e16441d5cb92733e957f73611e30bd2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.1/mog-v0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff57ea0d15fa3f40b15eb0a1ebbdb7cd71ee9b98055f08577888d1d1d5f7f949"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.1/mog-v0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c11bf56d1bc4b410b66131db2cede34ea845b18e12aa6759a8a26d49567ac131"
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
