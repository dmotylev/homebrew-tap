class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.7.1/mog-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "6b81ca8193987bc1133ab7b8acd5f0ce2a0c822ff879cddf33cb13caa3233fde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.7.1/mog-v0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab12e0c8092b4b89a9ba21e4c81a65688ef2738c91895d0b69fbfdd1a1917cc4"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.7.1/mog-v0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9bb466e57e7873bca2d965fa71d3f0f8d003b7e96a48024c55e7d2a5582133e"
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
