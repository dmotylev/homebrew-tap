class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.1.0/mog-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "0966b28ca6ac7f6e4bee1b255a51fb1d0459ce831ce08faeb3bdce23d47e91e6"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.1.0/mog-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f217c70fc345ccf80673385601edef0f6ff64a72fe6b2393cbc59036332308c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.1.0/mog-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b155df21d3ca824eff1496a3040705316ca90c3c773c9c9bb2d1796cead67c7"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.1.0/mog-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cce4eb3cf586c12fb0f5b14f94ac026cb6945d3aaa899e1509ab2d841a2194f0"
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
