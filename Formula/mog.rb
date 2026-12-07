class Mog < Formula
  desc "Markdown pager that draws headings and Mermaid diagrams as pictures"
  homepage "https://github.com/dmotylev/mog"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.5/mog-v0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "589c8b040b20b1cf422e0dc35b470ba333f9d21df1adaff558381e842977e232"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.5/mog-v0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d10212e02c0f3bbc1b24ea762078793cabc7c2901311f20c28c4ea31973e276"
    end
    on_intel do
      url "https://github.com/dmotylev/mog/releases/download/v0.3.5/mog-v0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f44fecc63391de28ff2276fdce15a828ee9cbc7fc50f2d30871465715f3e1cd"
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
