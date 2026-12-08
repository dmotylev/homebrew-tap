class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.5.0/mog-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "8318e4a8886037f3497d12487ad6eac69f7bf9c83e366ee8e566e908df4112a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.5.0/mog-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66dbcf55715cd588da33428820c51917efcfdc9416f10919e0c15c5830bb913d"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.5.0/mog-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "67b56ea72f391bfa2ef4feb0df041db07b6daf2d9983f71c544342db2e0de532"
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
