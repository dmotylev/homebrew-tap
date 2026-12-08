class Mog < Formula
  desc "Markdown pager with picture headings and diagrams; review AI agents' docs in Rex"
  homepage "https://github.com/dmotylev/mog"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.6.0/mog-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "3160dab80994942e7d8b78a78066decdd5fda44fd30ad1feafb3c2091d62977c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.6.0/mog-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bbaaedda6045eb9c433547168518da454be146c861123f22a32047a905ef5516"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.6.0/mog-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07b57389d73c2f6a2944e31ee1e2371158978b72c3c0312328f997c234bb3c15"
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
