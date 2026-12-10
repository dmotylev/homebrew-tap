class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.2/mog-v0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "f777f3c499799bb94911504559465f492554a72f6e8d1bd373adcde1e6069f82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.2/mog-v0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3cdf77777f600eae9bb21a238c3ca8f1b3f612d975732dcb434525c9589144d5"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.10.2/mog-v0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5deb598115ce39c30bc84679e5528015a6e5fbffcf374160a236f55f0f188293"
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
