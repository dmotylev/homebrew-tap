class Mog < Formula
  desc "Markdown pager with picture headings and diagrams, for Rex panes and AI agents"
  homepage "https://github.com/dmotylev/mog"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.6/mog-v0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "9fb3c23406ee33f25ef1d563c6524eec36fbfa3c3cd9397a150742945d1ba04f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.6/mog-v0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef5fefc1ed6058ffdfcc7903051c3dee571e8a7817c2c45fa215f3471d825a5b"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.6/mog-v0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b16960d6294789ff855fbb5bedba6836030aab84ee55488ad277577c7722746"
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
