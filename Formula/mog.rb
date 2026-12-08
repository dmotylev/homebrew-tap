class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.6.1/mog-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "4430ed1d2a76374398c9c39a2c07ea0d92d7e4c6016f0620663db3e68b7b5f06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.6.1/mog-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cfe6af60b201a59f6e6fa874256583ae6c7375c8ffbd91aa6945f93d19c82397"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.6.1/mog-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dca63abad8cf89e36440ed4073bd5f6077428ec1c11d49ab7515e0bf298a92b8"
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
