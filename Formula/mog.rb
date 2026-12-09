class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.8.0/mog-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "df0c963b0e228ef83dc889c5b7c1bbbef734162c88dbc07368f6eba8c2d5670b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.8.0/mog-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5686e0b7153b3a7123bd94bc60c2f6956a75e09fe8feca0ec7e06af85936ed9"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.8.0/mog-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "995c9b81bd18398b5a21b9c44d48eb99b9829f0a1a7a4eca3e4c37e06589991c"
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
