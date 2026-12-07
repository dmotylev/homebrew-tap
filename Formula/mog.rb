class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.0/mog-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "0034ec9e8eb79e66bd2a72b95be90d95854bd822e8cc6a85d2bea4dd7b5b39dd"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.0/mog-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "16c1d406e69603d89e6ef077f0e0b93c8f9a7fcf892ee74de42ff28eeb28bbcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.0/mog-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61446d01c437e762bf6a3be33cf5b1ed0595d0f96b2d6c5343b0fbe82640aea0"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.0/mog-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70ef78c49c0b201c546b0a00ad4c15759d3f3359cf48ab400ad8294265c8fbaa"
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
