class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.3/mog-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "cb641f551629f07f4b9bb8b8c8bfeec19b7f931a0c7003101496527bf0c1909b"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.3/mog-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "f03d75037ce71c12c3b49c406eab6a4bcc0dca3909cd4cc108849961d7438400"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.3/mog-v0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f702f5192ba9de50c844519360707b7d8eb0a18144c5007db038f524e6b6e9c9"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.2.3/mog-v0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc5da35ad6f802fe6c520ee50a4a4c099178dd950bb2dd2471dd28580a9e9673"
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
