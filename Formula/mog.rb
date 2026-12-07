class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.3/mog-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "35db6b7fb4d3068047b8bc334cf80942564fd68a622f0199214678ff026205f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.3/mog-v0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ae23f90ac5a7e7d22d9daec41a50768be6b418afb3b658e010b38e819d00c7c"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.3/mog-v0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c30462ed331d2c4965f93c18fc41f21616bb70f3c7eaf265ff416fddaf3e8a3"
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
