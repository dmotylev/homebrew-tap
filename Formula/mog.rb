class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.4.0/mog-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c3271cbb0e0dbe0de0a58b7bc3b32be9f7fbfc82287cab2b7b89146e118b28a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.4.0/mog-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec7aa2c453b562bdafaa36e0c7e9fc94df0bbeadee10bc98242f3e491fc12036"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.4.0/mog-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f238ae6fb043a52228ad3c79e03c8e6a376c36756b788551a46f7ba965d4fb7"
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
